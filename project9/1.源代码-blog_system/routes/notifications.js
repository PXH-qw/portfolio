const express = require("express");
const router = express.Router();
const pool = require("../db/db");
const auth = require("../middleware/auth");

// GET /api/notifications
router.get("/", auth, async (req, res, next) => {
  try {
    // 获取系统通知
    const [notifications] = await pool.query(
      `SELECT n.id, n.title, n.content, n.is_read, n.created_at, u.username as sender_name
       FROM notifications n
       LEFT JOIN users u ON n.sender_id = u.id
       WHERE n.user_id = ? 
       ORDER BY n.created_at DESC`,
      [req.user.id]
    );
    
    let comments = [];
    // 根据用户角色获取不同类型的评论
    if (req.user.role === "作者") {
      // 作者看到自己文章收到的评论
      [comments] = await pool.query(
        `SELECT c.id, c.content, c.commented_at as created_at, u.username as sender_name,
                a.title as article_title, a.id as article_id
         FROM comments c 
         JOIN users u ON c.user_id = u.id 
         JOIN articles a ON c.article_id = a.id
         WHERE a.author_id = ? AND c.user_id != ?
         ORDER BY c.commented_at DESC`,
        [req.user.id, req.user.id]
      );
    } else {
      // 读者看到自己发表的评论
      [comments] = await pool.query(
        `SELECT c.id, c.content, c.commented_at as created_at, u.username as sender_name,
                a.title as article_title, a.id as article_id
         FROM comments c 
         JOIN users u ON c.user_id = u.id 
         JOIN articles a ON c.article_id = a.id
         WHERE c.user_id = ?
         ORDER BY c.commented_at DESC`,
        [req.user.id]
      );
    }
    
    // 获取角色申请结果通知（针对普通用户）
    let roleRequests = [];
    if (req.user.role !== "管理员") {
      [roleRequests] = await pool.query(
        `SELECT rr.id, rr.request_role, rr.reason, rr.status, rr.created_at, rr.processed_at
         FROM role_requests rr
         WHERE rr.user_id = ?
         ORDER BY rr.created_at DESC`,
        [req.user.id]
      );
    }
    
    // 合并通知、评论和角色申请，统一格式
    const allNotifications = [
      ...notifications.map(n => ({
        ...n,
        type: 'notification'
      })),
      ...comments.map(c => ({
        id: 'comment_' + c.id,
        title: `对文章《${c.article_title}》的评论`,
        content: c.content,
        is_read: 0, // 评论默认未读
        created_at: c.created_at,
        sender_name: c.sender_name,
        article_id: c.article_id, // 添加文章ID用于跳转
        type: 'comment'
      })),
      ...roleRequests.map(rr => ({
        id: 'role_request_' + rr.id,
        title: `角色申请${rr.status === '已批准' ? '已批准' : rr.status === '已拒绝' ? '被拒绝' : '处理中'}`,
        content: `您申请将角色变更为"${rr.request_role}"的请求${rr.status === '已批准' ? '已批准' : rr.status === '已拒绝' ? '被拒绝' : '正在处理中'}。${rr.processor_name ? '处理人: ' + rr.processor_name : ''}`,
        is_read: 0, // 角色申请通知默认未读
        created_at: rr.processed_at || rr.created_at,
        type: 'role_request',
        status: rr.status
      }))
    ];
    
    // 按时间排序
    allNotifications.sort((a, b) => new Date(b.created_at) - new Date(a.created_at));
    
    res.json(allNotifications);
  } catch (err) {
    next(err);
  }
});

// PUT /api/notifications/:id/read
router.put("/:id/read", auth, async (req, res, next) => {
  try {
    const notificationId = req.params.id;
    
    // 处理评论类型的ID (comment_xxx)
    if (notificationId.startsWith('comment_')) {
      // 对于评论，我们不需要在数据库中标记为已读，直接返回成功
      return res.json({ message: "标记成功" });
    }
    
    // 确保用户只能更新自己的通知
    const [result] = await pool.query(
      "UPDATE notifications SET is_read = 1 WHERE id = ? AND user_id = ?",
      [notificationId, req.user.id]
    );
    
    if (result.affectedRows === 0) {
      return res.status(404).json({ message: "通知未找到" });
    }
    
    res.json({ message: "标记成功" });
  } catch (err) {
    next(err);
  }
});

// PUT /api/notifications/read-all
router.put("/read-all", auth, async (req, res, next) => {
  try {
    await pool.query(
      "UPDATE notifications SET is_read = 1 WHERE user_id = ? AND is_read = 0",
      [req.user.id]
    );
    
    res.json({ message: "全部标记为已读" });
  } catch (err) {
    next(err);
  }
});

// GET /api/notifications/sent
router.get("/sent", auth, async (req, res, next) => {
  try {
    const [rows] = await pool.query(
      `SELECT n.id, n.title, n.content, n.created_at, u.username as recipient_name
       FROM notifications n
       LEFT JOIN users u ON n.user_id = u.id
       WHERE n.sender_id = ? 
       ORDER BY n.created_at DESC`,
      [req.user.id]
    );
    
    res.json(rows);
  } catch (err) {
    next(err);
  }
});

module.exports = router;