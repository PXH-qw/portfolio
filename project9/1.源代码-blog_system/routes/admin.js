const express = require("express");
const router = express.Router();
const pool = require("../db/db");
const auth = require("../middleware/auth");
const admin = require("../middleware/admin");

// GET /api/admin/users - 获取所有用户列表
router.get("/users", auth, admin, async (req, res, next) => {
  try {
    const [rows] = await pool.query(
      `SELECT id, username, role, created_at FROM users ORDER BY created_at DESC`
    );
    res.json(rows);
  } catch (err) {
    next(err);
  }
});

// GET /api/admin/role-requests - 获取所有待处理的角色申请
router.get("/role-requests", auth, admin, async (req, res, next) => {
  try {
    const [rows] = await pool.query(
      `SELECT rr.id, rr.request_role, rr.reason, rr.status, rr.created_at, rr.processed_at,
              u.username as requester_name, u.id as requester_id
       FROM role_requests rr
       JOIN users u ON rr.user_id = u.id
       ORDER BY rr.created_at DESC`
    );
    
    res.json(rows);
  } catch (err) {
    next(err);
  }
});

// PUT /api/admin/users/:id/role - 修改用户角色
router.put("/users/:id/role", auth, admin, async (req, res, next) => {
  try {
    const userId = req.params.id;
    const { role } = req.body;
    
    // 验证角色值
    if (!['读者', '作者', '管理员'].includes(role)) {
      return res.status(400).json({ message: "无效的角色值" });
    }
    
    // 检查用户是否存在
    const [[user]] = await pool.query(
      "SELECT id FROM users WHERE id = ?",
      [userId]
    );
    
    if (!user) {
      return res.status(404).json({ message: "用户未找到" });
    }
    
    // 更新用户角色
    await pool.query(
      "UPDATE users SET role = ? WHERE id = ?",
      [role, userId]
    );
    
    res.json({ message: "用户角色更新成功" });
  } catch (err) {
    next(err);
  }
});

// DELETE /api/admin/users/:id - 删除用户
router.delete("/users/:id", auth, admin, async (req, res, next) => {
  try {
    const userId = req.params.id;
    
    // 检查用户是否存在
    const [[user]] = await pool.query(
      "SELECT id FROM users WHERE id = ?",
      [userId]
    );
    
    if (!user) {
      return res.status(404).json({ message: "用户未找到" });
    }
    
    // 不能删除自己
    if (parseInt(userId) === req.user.id) {
      return res.status(400).json({ message: "不能删除自己的账户" });
    }
    
    // 删除用户（会级联删除相关文章和评论）
    await pool.query("DELETE FROM users WHERE id = ?", [userId]);
    
    res.json({ message: "用户删除成功" });
  } catch (err) {
    next(err);
  }
});

// DELETE /api/admin/comments/:id - 删除评论
router.delete("/comments/:id", auth, admin, async (req, res, next) => {
  try {
    const commentId = req.params.id;
    
    // 检查评论是否存在
    const [[comment]] = await pool.query(
      "SELECT id FROM comments WHERE id = ?",
      [commentId]
    );
    
    if (!comment) {
      return res.status(404).json({ message: "评论未找到" });
    }
    
    // 删除评论
    await pool.query("DELETE FROM comments WHERE id = ?", [commentId]);
    
    res.json({ message: "评论删除成功" });
  } catch (err) {
    next(err);
  }
});

// 处理角色申请
router.put("/role-requests/:id/process", auth, admin, async (req, res, next) => {
  try {
    const requestId = req.params.id;
    const { status } = req.body; // 'approved' 或 'rejected'
    
    // 验证状态值
    if (!['approved', 'rejected'].includes(status)) {
      return res.status(400).json({ message: "无效的状态值" });
    }
    
    // 获取申请信息
    const [[request]] = await pool.query(
      `SELECT rr.user_id, rr.request_role, u.username as requester_name 
       FROM role_requests rr
       JOIN users u ON rr.user_id = u.id
       WHERE rr.id = ?`,
      [requestId]
    );
    
    if (!request) {
      return res.status(404).json({ message: "申请未找到" });
    }
    
    // 更新申请状态
    await pool.query(
      "UPDATE role_requests SET status = ?, processed_at = NOW() WHERE id = ?",
      [status === 'approved' ? '已批准' : '已拒绝', requestId]
    );
    
    // 如果申请被批准，更新用户角色
    if (status === 'approved') {
      await pool.query(
        "UPDATE users SET role = ? WHERE id = ?",
        [request.request_role, request.user_id]
      );
    }
    
    // 发送通知给申请人
    await pool.query(
      `INSERT INTO notifications (user_id, sender_id, title, content, is_read) 
       VALUES (?, ?, ?, ?, ?)`,
      [
        request.user_id,
        req.user.id, // 发送者为当前管理员
        `角色申请${status === 'approved' ? '已批准' : '被拒绝'}`,
        `您申请将角色变更为"${request.request_role}"的请求已被${status === 'approved' ? '批准' : '拒绝'}。`,
        0
      ]
    );
    
    res.json({ 
      message: `角色申请已${status === 'approved' ? '批准' : '拒绝'}`,
      userId: request.user_id,
      newRole: status === 'approved' ? request.request_role : null
    });
  } catch (err) {
    next(err);
  }
});

module.exports = router;