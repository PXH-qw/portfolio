const express = require("express");
const router = express.Router();
const pool = require("../db/db");
const auth = require("../middleware/auth");
const admin = require("../middleware/admin");

// GET /api/articles?page=&limit=
router.get("/", async (req, res, next) => {
  try {
    const page = Math.max(1, parseInt(req.query.page) || 1);
    const limit = Math.max(1, parseInt(req.query.limit) || 10);
    const offset = (page - 1) * limit;
    
    // 获取搜索关键词
    const search = req.query.search || '';
    
    let whereClause = '';
    let queryParams = [];
    
    if (search) {
      whereClause = "WHERE a.title LIKE ? OR u.username LIKE ?";
      const searchTerm = `%${search}%`;
      queryParams = [searchTerm, searchTerm];
    }
    
    // total count for pagination
    const [[countRow]] = await pool.query(
      `SELECT COUNT(*) AS total FROM articles a JOIN users u ON a.author_id = u.id ${whereClause}`,
      queryParams
    );
    const total = countRow ? countRow.total : 0;
    const totalPages = Math.max(1, Math.ceil(total / limit));

    // return basic info + excerpt for listing
    const [rows] = await pool.query(
      `SELECT a.id, a.title, a.category, a.views, a.created_at, LEFT(a.content, 500) AS excerpt, u.username AS author
       FROM articles a JOIN users u ON a.author_id = u.id
       ${whereClause}
       ORDER BY a.id ASC LIMIT ? OFFSET ?`,
      [...queryParams, limit, offset]
    );

    res.json({ page, limit, total, totalPages, articles: rows, search });
  } catch (err) {
    next(err);
  }
});

// GET /api/articles/:id
router.get("/:id", async (req, res, next) => {
  const conn = await pool.getConnection();
  try {
    await conn.beginTransaction();
    const [rows] = await conn.query(
      "SELECT a.*, u.username AS author FROM articles a JOIN users u ON a.author_id = u.id WHERE a.id = ?",
      [req.params.id]
    );
    if (rows.length === 0) {
      await conn.rollback();
      conn.release();
      return res.status(404).json({ message: "文章未找到" });
    }
    const article = rows[0];
    await conn.query("UPDATE articles SET views = views + 1 WHERE id = ?", [
      req.params.id,
    ]);
    await conn.commit();
    conn.release();
    article.views = article.views + 1;
    res.json(article);
  } catch (err) {
    await conn.rollback();
    conn.release();
    next(err);
  }
});

// POST /api/articles
router.post("/", auth, async (req, res, next) => {
  try {
    if (req.user.role !== "作者")
      return res.status(403).json({ message: "只有作者可以创建文章" });
    const { title, content, category } = req.body;
    if (!title || !content)
      return res.status(400).json({ message: "标题或内容缺失" });
    const [result] = await pool.query(
      "INSERT INTO articles (title, content, author_id, category) VALUES (?, ?, ?, ?)",
      [title, content, req.user.id, category || null]
    );
    res.json({ id: result.insertId, title });
  } catch (err) {
    next(err);
  }
});

// PUT /api/articles/:id  (update)
router.put("/:id", auth, async (req, res, next) => {
  try {
    if (req.user.role !== "作者")
      return res.status(403).json({ message: "只有作者可以编辑文章" });
    const { title, content, category } = req.body;
    if (!title || !content)
      return res.status(400).json({ message: "标题或内容缺失" });
    // check ownership
    const [[art]] = await pool.query(
      "SELECT author_id FROM articles WHERE id = ?",
      [req.params.id]
    );
    if (!art) return res.status(404).json({ message: "文章未找到" });
    if (art.author_id !== req.user.id)
      return res.status(403).json({ message: "只能编辑自己的文章" });
    // check title uniqueness (if changed)
    const [[exists]] = await pool.query(
      "SELECT id FROM articles WHERE title = ? AND id <> ?",
      [title, req.params.id]
    );
    if (exists) return res.status(400).json({ message: "标题已存在" });
    await pool.query(
      "UPDATE articles SET title = ?, content = ?, category = ? WHERE id = ?",
      [title, content, category || null, req.params.id]
    );
    res.json({ id: parseInt(req.params.id), title });
  } catch (err) {
    next(err);
  }
});

// DELETE /api/articles/:id
router.delete("/:id", auth, async (req, res, next) => {
  try {
    // 管理员可以直接删除任何文章
    if (req.user.role === "管理员") {
      const [[art]] = await pool.query(
        "SELECT id FROM articles WHERE id = ?",
        [req.params.id]
    );
      if (!art) return res.status(404).json({ message: "文章未找到" });
      await pool.query("DELETE FROM articles WHERE id = ?", [req.params.id]);
      return res.json({ success: true });
    }
    
    // 作者只能删除自己的文章
    if (req.user.role !== "作者")
      return res.status(403).json({ message: "只有作者可以删除文章" });
    const [[art]] = await pool.query(
      "SELECT author_id FROM articles WHERE id = ?",
      [req.params.id]
    );
    if (!art) return res.status(404).json({ message: "文章未找到" });
    if (art.author_id !== req.user.id)
      return res.status(403).json({ message: "只能删除自己的文章" });
    await pool.query("DELETE FROM articles WHERE id = ?", [req.params.id]);
    res.json({ success: true });
  } catch (err) {
    next(err);
  }
});

// GET /api/articles/my-comments - 获取作者文章的评论
router.get("/my-comments", auth, async (req, res, next) => {
  try {
    // 检查用户是否为作者
    if (req.user.role !== "作者") {
      return res.status(403).json({ message: "只有作者可以查看文章评论" });
    }
    
    // 获取该作者所有文章的评论
    const [comments] = await pool.query(
      `SELECT c.content, c.commented_at, u.username as commenter, 
              a.title as article_title, a.id as article_id
       FROM comments c 
       JOIN articles a ON c.article_id = a.id
       JOIN users u ON c.user_id = u.id
       WHERE a.author_id = ? 
       ORDER BY c.commented_at DESC`,
      [req.user.id]
    );
    
    res.json(comments);
  } catch (err) {
    next(err);
  }
});

module.exports = router;
