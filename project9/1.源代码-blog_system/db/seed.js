const mysql = require("mysql2/promise");
const bcrypt = require("bcryptjs");
require("dotenv").config();

const host = process.env.DB_HOST || "127.0.0.1";
const port = process.env.DB_PORT || 3307;
const user = process.env.DB_USER || "root";
const password = process.env.DB_PASSWORD || "root";
const database = process.env.DB_NAME || "blog_db";

async function main() {
  const conn = await mysql.createConnection({
    host,
    port,
    user,
    password,
    multipleStatements: true,
  });

  // run init.sql to create database and tables
  const fs = require("fs");
  const path = require("path");
  const initSql = fs.readFileSync(path.join(__dirname, "init.sql"), "utf8");
  await conn.query(initSql);

  // ensure comments.parent_id exists (for reply support)
  const [colRows] = await conn.query(
    "SELECT COUNT(*) AS cnt FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = ? AND TABLE_NAME = 'comments' AND COLUMN_NAME = 'parent_id'",
    [database]
  );
  if (!colRows[0].cnt) {
    await conn.query(
      "ALTER TABLE comments ADD COLUMN parent_id INT DEFAULT NULL;"
    );
  }
  try {
    await conn.query(
      "ALTER TABLE comments ADD CONSTRAINT fk_comment_parent FOREIGN KEY (parent_id) REFERENCES comments(id) ON DELETE CASCADE;"
    );
  } catch (e) {
    // ignore if constraint already exists or cannot be added
  }

  // ensure notifications.sender_id exists (for sent notifications support)
  const [senderColRows] = await conn.query(
    "SELECT COUNT(*) AS cnt FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = ? AND TABLE_NAME = 'notifications' AND COLUMN_NAME = 'sender_id'",
    [database]
  );
  if (!senderColRows[0].cnt) {
    await conn.query(
      "ALTER TABLE notifications ADD COLUMN sender_id INT NULL;"
    );
    await conn.query(
      "ALTER TABLE notifications ADD CONSTRAINT fk_notification_sender FOREIGN KEY (sender_id) REFERENCES users(id) ON DELETE SET NULL;"
    );
  }

  // connect to the database
  await conn.changeUser({ database });

  // clear existing data (safe for dev)
  await conn.query(
    "SET FOREIGN_KEY_CHECKS=0; TRUNCATE TABLE notifications; TRUNCATE TABLE role_requests; TRUNCATE TABLE comments; TRUNCATE TABLE articles; TRUNCATE TABLE users; SET FOREIGN_KEY_CHECKS=1;"
  );

  // Check the enum values for role column
  const [roleEnumResult] = await conn.query(
    "SELECT COLUMN_TYPE FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = ? AND TABLE_NAME = 'users' AND COLUMN_NAME = 'role'",
    [database]
  );
  console.log("Role enum values:", roleEnumResult[0]?.COLUMN_TYPE);

  // Ensure the role column has '管理员' option
  if (roleEnumResult[0]?.COLUMN_TYPE !== "enum('作者','读者','管理员')") {
    console.log("Updating role column to include '管理员' option");
    await conn.query(
      "ALTER TABLE users MODIFY COLUMN role ENUM('作者','读者','管理员') NOT NULL DEFAULT '读者'"
    );
  }

  // create users
  const users = [
    { username: "admin", password: "pass123", role: "管理员" },
    { username: "author1", password: "pass123", role: "作者" },
    { username: "author2", password: "pass123", role: "作者" },
    { username: "reader1", password: "pass123", role: "读者" },
  ];

  for (const u of users) {
    const hashed = await bcrypt.hash(u.password, 10);
    await conn.query(
      "INSERT INTO users (username, password, role) VALUES (?, ?, ?)",
      [u.username, hashed, u.role]
    );
  }

  // helper: 生成随机正文（若干句）
  const sampleSentences = [
    "这是一段示例文字，用于填充文章正文以便展示页面效果。",
    "本文讨论了常见的开发实践与注意事项，帮助读者快速上手。",
    "作者分享了若干实用技巧，包含代码组织与性能优化。",
    "示例展示了如何在实际项目中组合前后端接口与样式。",
    "本段落为随机生成，用于测试分页、展示与编辑功能的行为。",
    "欢迎阅读并在评论区留下你的见解与建议，这有助于改进内容质量。",
    "文章包含若干实例和逐步演示，便于理解关键概念。",
    "此处为占位文本，实际内容可替换为更丰富的技术或心得分享。",
  ];

  function genParagraph(sentCount = 3) {
    const parts = [];
    for (let i = 0; i < sentCount; i++) {
      parts.push(
        sampleSentences[Math.floor(Math.random() * sampleSentences.length)]
      );
    }
    return parts.join(" ");
  }

  // fetch user ids
  const [rows] = await conn.query("SELECT id, username FROM users");
  const idMap = {};
  rows.forEach((r) => (idMap[r.username] = r.id));

  // create articles (5)
  const articles = [
    {
      title: "欢迎使用简易博客",
      content: genParagraph(6),
      author: "author1",
      category: "公告",
    },
    {
      title: "Node.js 入门",
      content: genParagraph(6),
      author: "author1",
      category: "技术",
    },
    {
      title: "Express 路由详解",
      content: genParagraph(6),
      author: "author2",
      category: "技术",
    },
    {
      title: "前端与后端交互",
      content: genParagraph(6),
      author: "author2",
      category: "教程",
    },
    {
      title: "如何写好文章",
      content: genParagraph(6),
      author: "author1",
      category: "随笔",
    },
  ];

  for (const a of articles) {
    await conn.query(
      "INSERT INTO articles (title, content, author_id, category, views) VALUES (?, ?, ?, ?, ?)",
      [
        a.title,
        a.content,
        idMap[a.author],
        a.category || null,
        Math.floor(Math.random() * 100),
      ]
    );
  }

  // 增加更多文章以测试分页（额外 15 条），正文更长以便测试阅读页面
  const moreCount = 15;
  for (let i = 0; i < moreCount; i++) {
    const idx = i + 6; // avoid title collision
    const title = `示例文章 ${idx}`;
    const content = genParagraph(3 + Math.floor(Math.random() * 6)); // 3-8 句
    const author = i % 2 === 0 ? "author1" : "author2";
    await conn.query(
      "INSERT INTO articles (title, content, author_id, category, views) VALUES (?, ?, ?, ?, ?)",
      [title, content, idMap[author], "示例", Math.floor(Math.random() * 200)]
    );
  }

  // fetch article ids
  const [artRows] = await conn.query("SELECT id FROM articles");
  const articleIds = artRows.map((r) => r.id);

  // create comments (至少 10 条)
  const sampleComments = [];
  for (let i = 0; i < 10; i++) {
    const article_id = articleIds[i % articleIds.length];
    const user_id = rows[i % rows.length].id;
    sampleComments.push([article_id, user_id, `这是第 ${i + 1} 条评论`]);
  }

  for (const c of sampleComments) {
    await conn.query(
      "INSERT INTO comments (article_id, user_id, content) VALUES (?, ?, ?)",
      c
    );
  }

  // 创建一些示例通知
  const notifications = [
    {
      user_id: idMap["author1"],
      title: "欢迎使用博客系统",
      content: "感谢您注册使用我们的博客系统，祝您使用愉快！",
    },
    {
      user_id: idMap["author1"],
      title: "新评论提醒",
      content: "您的文章《Node.js 入门》收到了一条新评论。",
    },
  ];

  for (const n of notifications) {
    await conn.query(
      "INSERT INTO notifications (user_id, title, content) VALUES (?, ?, ?)",
      [n.user_id, n.title, n.content]
    );
  }

  console.log("Database initialized and seeded.");
  await conn.end();
}

main().catch((err) => {
  console.error(err);
  process.exit(1);
});
