const express = require("express");
const router = express.Router();
const pool = require("../db/db");
const auth = require("../middleware/auth");
const admin = require("../middleware/admin");

// GET /api/articles/:id/comments
router.get("/articles/:id/comments", async (req, res, next) => {
  try {
    const articleId = req.params.id;
    const [rows] = await pool.query(
      `SELECT c.id, c.content, c.commented_at, c.parent_id, u.username, u.role 
       FROM comments c JOIN users u ON c.user_id = u.id 
       WHERE c.article_id = ? 
       ORDER BY c.commented_at ASC`,
      [articleId]
    );
    res.json(rows);
  } catch (err) {
    next(err);
  }
});

// GET /api/comments/received - 获取当前用户收到的评论（别人对自己文章的评论）
router.get("/received", auth, async (req, res, next) => {
  try {
    const [rows] = await pool.query(
      `SELECT c.id, c.content, c.commented_at, u.username as commenter, 
              a.title as article_title, a.id as article_id
       FROM comments c 
       JOIN users u ON c.user_id = u.id 
       JOIN articles a ON c.article_id = a.id
       WHERE a.author_id = ? AND c.user_id != ?
       ORDER BY c.commented_at DESC`,
      [req.user.id, req.user.id]
    );
    res.json(rows);
  } catch (err) {
    next(err);
  }
});

// DELETE /api/comments/:id - 删除特定评论（仅限管理员）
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

// POST /api/comments
router.post("/comments", auth, async (req, res, next) => {
  try {
    const { article_id, content, parent_id } = req.body;
    if (!article_id || !content)
      return res.status(400).json({ message: "article_id 或 content 缺失" });

    // Check if replying to a comment
    if (parent_id) {
      // Get the parent comment
      const [[parentComment]] = await pool.query(
        "SELECT user_id FROM comments WHERE id = ?",
        [parent_id]
      );
      
      if (!parentComment) {
        return res.status(400).json({ message: "回复的评论不存在" });
      }
      
      // Anyone can reply to comments (no role restriction)
    }

    const [result] = await pool.query(
      "INSERT INTO comments (article_id, user_id, parent_id, content) VALUES (?, ?, ?, ?)",
      [article_id, req.user.id, parent_id || null, content]
    );
    res.json({ id: result.insertId });
  } catch (err) {
    next(err);
  }
});

module.exports = router;