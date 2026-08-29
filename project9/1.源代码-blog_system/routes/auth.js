const express = require("express");
const router = express.Router();
const pool = require("../db/db");
const bcrypt = require("bcryptjs");
const jwt = require("jsonwebtoken");
require("dotenv").config();

const secret = process.env.JWT_SECRET || "change_this_secret";

// POST /api/register
router.post("/register", async (req, res, next) => {
  try {
    const { username, password, role } = req.body;
    if (!username || !password)
      return res.status(400).json({ message: "用户名或密码缺失" });
    
    // 验证角色参数，不允许直接注册为管理员
    if (role && !['读者', '作者'].includes(role)) {
      return res.status(400).json({ message: "无效的角色" });
    }
    
    const [exists] = await pool.query(
      "SELECT id FROM users WHERE username = ?",
      [username]
    );
    if (exists.length > 0)
      return res.status(400).json({ message: "用户名已存在" });
    const hashed = await bcrypt.hash(password, 10);
    const [result] = await pool.query(
      "INSERT INTO users (username, password, role) VALUES (?, ?, ?)",
      [username, hashed, role || "读者"]
    );
    res.json({ id: result.insertId, username });
  } catch (err) {
    next(err);
  }
});

// POST /api/login
router.post("/login", async (req, res, next) => {
  try {
    const { username, password } = req.body;
    if (!username || !password)
      return res.status(400).json({ message: "用户名或密码缺失" });
    const [rows] = await pool.query(
      "SELECT id, username, password, role FROM users WHERE username = ?",
      [username]
    );
    if (rows.length === 0)
      return res.status(400).json({ message: "用户不存在或密码错误" });
    const user = rows[0];
    const ok = await bcrypt.compare(password, user.password);
    if (!ok) return res.status(400).json({ message: "用户不存在或密码错误" });
    const token = jwt.sign(
      { id: user.id, username: user.username, role: user.role },
      secret,
      { expiresIn: "24h" }
    );
    res.json({ token });
  } catch (err) {
    next(err);
  }
});

// GET /api/profile
const auth = require("../middleware/auth");
router.get("/profile", auth, async (req, res, next) => {
  try {
    const [rows] = await pool.query(
      "SELECT id, username, role, created_at FROM users WHERE id = ?",
      [req.user.id]
    );
    if (rows.length === 0)
      return res.status(404).json({ message: "用户未找到" });
    res.json(rows[0]);
  } catch (err) {
    next(err);
  }
});

// POST /api/change-password
router.post("/change-password", auth, async (req, res, next) => {
  try {
    const { currentPassword, newPassword } = req.body;
    
    if (!currentPassword || !newPassword) {
      return res.status(400).json({ message: "当前密码和新密码都不能为空" });
    }
    
    // 获取用户当前信息
    const [rows] = await pool.query(
      "SELECT id, password FROM users WHERE id = ?",
      [req.user.id]
    );
    
    if (rows.length === 0) {
      return res.status(404).json({ message: "用户未找到" });
    }
    
    const user = rows[0];
    
    // 验证当前密码
    const ok = await bcrypt.compare(currentPassword, user.password);
    if (!ok) {
      return res.status(400).json({ message: "当前密码错误" });
    }
    
    // 更新密码
    const hashed = await bcrypt.hash(newPassword, 10);
    await pool.query(
      "UPDATE users SET password = ? WHERE id = ?",
      [hashed, req.user.id]
    );
    
    res.json({ message: "密码修改成功" });
  } catch (err) {
    next(err);
  }
});

// POST /api/role-request
router.post("/role-request", auth, async (req, res, next) => {
  try {
    const { requestRole, requestReason } = req.body;
    
    if (!requestRole) {
      return res.status(400).json({ message: "申请角色不能为空" });
    }
    
    // 插入角色申请记录
    await pool.query(
      "INSERT INTO role_requests (user_id, request_role, reason) VALUES (?, ?, ?)",
      [req.user.id, requestRole, requestReason || ""]
    );
    
    // 获取申请人信息
    const [[user]] = await pool.query(
      "SELECT username FROM users WHERE id = ?",
      [req.user.id]
    );
    
    // 给所有管理员发送通知
    const [admins] = await pool.query(
      "SELECT id FROM users WHERE role = '管理员'"
    );
    
    // 创建通知给每个管理员
    for (const admin of admins) {
      await pool.query(
        `INSERT INTO notifications (user_id, sender_id, title, content, is_read) 
         VALUES (?, ?, ?, ?, ?)`,
        [
          admin.id,
          req.user.id,
          `角色变更申请：${user.username}`,
          `用户"${user.username}"申请将角色变更为"${requestRole}"。申请理由：${requestReason || '无'}"`,
          0
        ]
      );
    }
    
    res.json({ message: "角色申请已提交" });
  } catch (err) {
    next(err);
  }
});

module.exports = router;