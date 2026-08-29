# 简易博客系统

## 项目概述

这是一个简易博客系统，包含用户注册登录、文章发布浏览、评论等功能。

## 快速开始

### 1. 环境准备

- Node.js (v14 以上)
- MySQL 数据库
- npm 包管理器

### 2. 安装依赖

```bash
npm install
```

### 3. 配置数据库

1. 启动 MySQL 服务
2. 创建数据库 `blog_db`
   ```sql
   CREATE DATABASE blog_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
   ```
3. 复制 `.env.example` 为 `.env`
4. 修改 `.env` 文件中的数据库连接参数

> **注意**: 如果 MySQL 使用非默认端口(3306)，请在`.env`中设置`DB_PORT`

### 4. 初始化数据库

```bash
# 创建数据表
npm run init-db

# 插入测试数据
npm run seed
```

### 5. 启动应用

```bash
# 开发模式
npm run dev

# 生产模式
npm start
```

应用将在 http://localhost:5000 启动

## API 端口配置

默认使用 3000 端口。如需修改，请在`.env`文件中设置`PORT`变量。

## 常见问题

### 端口被占用

如果遇到 `EADDRINUSE` 错误，请修改`.env`文件中的`PORT`值为其他可用端口。

### 数据库连接失败

如果遇到 `ECONNREFUSED` 错误，请检查：

1. MySQL 服务是否已启动
2. `.env`文件中的`DB_HOST`和`DB_PORT`是否正确
3. 数据库用户名和密码是否正确
4. 防火墙是否阻止了数据库连接

---

## 项目包含

- 后端：Express + MySQL
- 数据库脚本：`db/init.sql` 和 `db/seed.js`（种子脚本会用 bcrypt 加密密码并插入测试数据）
- 前端：`public` 静态页面（`login.html`, `index.html`, `article.html`）

## 测试用户

- author1 / pass123 （作者）
- author2 / pass123 （作者）
- reader1 / pass123 （读者）
