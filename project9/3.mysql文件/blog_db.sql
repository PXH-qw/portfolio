/*
 Navicat Premium Data Transfer

 Source Server         : 208
 Source Server Type    : MySQL
 Source Server Version : 80039 (8.0.39)
 Source Host           : localhost:3307
 Source Schema         : blog_db

 Target Server Type    : MySQL
 Target Server Version : 80039 (8.0.39)
 File Encoding         : 65001

 Date: 24/12/2025 09:36:30
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for articles
-- ----------------------------
DROP TABLE IF EXISTS `articles`;
CREATE TABLE `articles`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `author_id` int NOT NULL,
  `category` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `views` int NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uq_title`(`title` ASC) USING BTREE,
  INDEX `fk_article_author`(`author_id` ASC) USING BTREE,
  CONSTRAINT `fk_article_author` FOREIGN KEY (`author_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 66 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of articles
-- ----------------------------
INSERT INTO `articles` VALUES (1, '欢迎使用简易博客', '作者分享了若干实用技巧，包含代码组织与性能优化。 本文讨论了常见的开发实践与注意事项，帮助读者快速上手。 作者分享了若干实用技巧，包含代码组织与性能优化。 此处为占位文本，实际内容可替换为更丰富的技术或心得分享。 此处为占位文本，实际内容可替换为更丰富的技术或心得分享。 这是一段示例文字，用于填充文章正文以便展示页面效果。', 2, '公告', 57, '2025-12-19 22:29:58', '2025-12-22 23:58:22');
INSERT INTO `articles` VALUES (2, 'Node.js 入门', '作者分享了若干实用技巧，包含代码组织与性能优化。 本段落为随机生成，用于测试分页、展示与编辑功能的行为。 本文讨论了常见的开发实践与注意事项，帮助读者快速上手。 本段落为随机生成，用于测试分页、展示与编辑功能的行为。 文章包含若干实例和逐步演示，便于理解关键概念。 作者分享了若干实用技巧，包含代码组织与性能优化。', 2, '技术', 64, '2025-12-19 22:29:58', '2025-12-23 00:01:31');
INSERT INTO `articles` VALUES (3, 'Express 路由详解', '这是一段示例文字，用于填充文章正文以便展示页面效果。 欢迎阅读并在评论区留下你的见解与建议，这有助于改进内容质量。 示例展示了如何在实际项目中组合前后端接口与样式。 欢迎阅读并在评论区留下你的见解与建议，这有助于改进内容质量。 这是一段示例文字，用于填充文章正文以便展示页面效果。 示例展示了如何在实际项目中组合前后端接口与样式。', 3, '技术', 19, '2025-12-19 22:29:58', '2025-12-19 22:29:58');
INSERT INTO `articles` VALUES (4, '前端与后端交互', '文章包含若干实例和逐步演示，便于理解关键概念。 本文讨论了常见的开发实践与注意事项，帮助读者快速上手。 示例展示了如何在实际项目中组合前后端接口与样式。 本段落为随机生成，用于测试分页、展示与编辑功能的行为。 示例展示了如何在实际项目中组合前后端接口与样式。 示例展示了如何在实际项目中组合前后端接口与样式。', 3, '教程', 24, '2025-12-19 22:29:58', '2025-12-20 09:13:05');
INSERT INTO `articles` VALUES (5, '如何写好文章', '这是一段示例文字，用于填充文章正文以便展示页面效果。 欢迎阅读并在评论区留下你的见解与建议，这有助于改进内容质量。 欢迎阅读并在评论区留下你的见解与建议，这有助于改进内容质量。 欢迎阅读并在评论区留下你的见解与建议，这有助于改进内容质量。 欢迎阅读并在评论区留下你的见解与建议，这有助于改进内容质量。 这是一段示例文字，用于填充文章正文以便展示页面效果。', 2, '随笔', 33, '2025-12-19 22:29:58', '2025-12-22 22:50:39');
INSERT INTO `articles` VALUES (6, '示例文章 6', '文章包含若干实例和逐步演示，便于理解关键概念。 此处为占位文本，实际内容可替换为更丰富的技术或心得分享。 此处为占位文本，实际内容可替换为更丰富的技术或心得分享。 这是一段示例文字，用于填充文章正文以便展示页面效果。 本段落为随机生成，用于测试分页、展示与编辑功能的行为。 作者分享了若干实用技巧，包含代码组织与性能优化。 本段落为随机生成，用于测试分页、展示与编辑功能的行为。 文章包含若干实例和逐步演示，便于理解关键概念。', 2, '示例', 160, '2025-12-19 22:29:58', '2025-12-22 22:57:04');
INSERT INTO `articles` VALUES (7, '示例文章 7', '这是一段示例文字，用于填充文章正文以便展示页面效果。 这是一段示例文字，用于填充文章正文以便展示页面效果。 本文讨论了常见的开发实践与注意事项，帮助读者快速上手。 示例展示了如何在实际项目中组合前后端接口与样式。 示例展示了如何在实际项目中组合前后端接口与样式。 本段落为随机生成，用于测试分页、展示与编辑功能的行为。', 3, '示例', 111, '2025-12-19 22:29:58', '2025-12-19 22:29:58');
INSERT INTO `articles` VALUES (8, '示例文章 8', '欢迎阅读并在评论区留下你的见解与建议，这有助于改进内容质量。 本文讨论了常见的开发实践与注意事项，帮助读者快速上手。 文章包含若干实例和逐步演示，便于理解关键概念。 本段落为随机生成，用于测试分页、展示与编辑功能的行为。 本段落为随机生成，用于测试分页、展示与编辑功能的行为。 本文讨论了常见的开发实践与注意事项，帮助读者快速上手。 本文讨论了常见的开发实践与注意事项，帮助读者快速上手。 这是一段示例文字，用于填充文章正文以便展示页面效果。', 2, '示例', 196, '2025-12-19 22:29:58', '2025-12-19 22:29:58');
INSERT INTO `articles` VALUES (9, '示例文章 9', '此处为占位文本，实际内容可替换为更丰富的技术或心得分享。 文章包含若干实例和逐步演示，便于理解关键概念。 示例展示了如何在实际项目中组合前后端接口与样式。', 3, '示例', 21, '2025-12-19 22:29:58', '2025-12-19 22:29:58');
INSERT INTO `articles` VALUES (10, '示例文章 10', '文章包含若干实例和逐步演示，便于理解关键概念。 这是一段示例文字，用于填充文章正文以便展示页面效果。 本文讨论了常见的开发实践与注意事项，帮助读者快速上手。', 2, '示例', 166, '2025-12-19 22:29:58', '2025-12-19 22:29:58');
INSERT INTO `articles` VALUES (11, '示例文章 11', '文章包含若干实例和逐步演示，便于理解关键概念。 文章包含若干实例和逐步演示，便于理解关键概念。 作者分享了若干实用技巧，包含代码组织与性能优化。 这是一段示例文字，用于填充文章正文以便展示页面效果。 文章包含若干实例和逐步演示，便于理解关键概念。 这是一段示例文字，用于填充文章正文以便展示页面效果。 作者分享了若干实用技巧，包含代码组织与性能优化。', 3, '示例', 28, '2025-12-19 22:29:58', '2025-12-19 22:29:58');
INSERT INTO `articles` VALUES (12, '示例文章 12', '本段落为随机生成，用于测试分页、展示与编辑功能的行为。 文章包含若干实例和逐步演示，便于理解关键概念。 示例展示了如何在实际项目中组合前后端接口与样式。 本段落为随机生成，用于测试分页、展示与编辑功能的行为。', 2, '示例', 33, '2025-12-19 22:29:58', '2025-12-19 22:29:58');
INSERT INTO `articles` VALUES (13, '示例文章 13', '作者分享了若干实用技巧，包含代码组织与性能优化。 这是一段示例文字，用于填充文章正文以便展示页面效果。 本段落为随机生成，用于测试分页、展示与编辑功能的行为。 文章包含若干实例和逐步演示，便于理解关键概念。 本文讨论了常见的开发实践与注意事项，帮助读者快速上手。 本段落为随机生成，用于测试分页、展示与编辑功能的行为。 示例展示了如何在实际项目中组合前后端接口与样式。 本文讨论了常见的开发实践与注意事项，帮助读者快速上手。', 3, '示例', 79, '2025-12-19 22:29:58', '2025-12-19 22:29:58');
INSERT INTO `articles` VALUES (14, '示例文章 14', '文章包含若干实例和逐步演示，便于理解关键概念。 本段落为随机生成，用于测试分页、展示与编辑功能的行为。 本文讨论了常见的开发实践与注意事项，帮助读者快速上手。 这是一段示例文字，用于填充文章正文以便展示页面效果。', 2, '示例', 198, '2025-12-19 22:29:58', '2025-12-19 22:29:58');
INSERT INTO `articles` VALUES (15, '示例文章 15', '本段落为随机生成，用于测试分页、展示与编辑功能的行为。 作者分享了若干实用技巧，包含代码组织与性能优化。 这是一段示例文字，用于填充文章正文以便展示页面效果。 本文讨论了常见的开发实践与注意事项，帮助读者快速上手。 作者分享了若干实用技巧，包含代码组织与性能优化。', 3, '示例', 193, '2025-12-19 22:29:58', '2025-12-19 22:29:58');
INSERT INTO `articles` VALUES (16, '为何这么快看清楚', '回复客户法兰克福回家了会计分录看见分厘回复客户法兰克福回家了会计分录看见分厘卡在JFK来自福建快点发货记录看附件资料匮乏看见分厘卡积分回复客户法兰克福回家了会计分录看见分厘卡在JFK来自福建快点发货记录看附件资料匮乏看见分厘卡积分回复客户法兰克福回家了会计分录看见分厘卡在JFK来自福建快点发货记录看附件资料匮乏看见分厘卡积分回复客户法兰克福回家了会计分录看见分厘卡在JFK来自福建快点发货记录看附件资料匮乏看见分厘卡积分回复客户法兰克福回家了会计分录看见分厘卡在JFK来自福建快点发货记录看附件资料匮乏看见分厘卡积分回复客户法兰克福回家了会计分录看见分厘卡在JFK来自福建快点发货记录看附件资料匮乏看见分厘卡积分回复客户法兰克福回家了会计分录看见分厘卡在JFK来自福建快点发货记录看附件资料匮乏看见分厘卡积分回复客户法兰克福回家了会计分录看见分厘卡在JFK来自福建快点发货记录看附件资料匮乏看见分厘卡积分回复客户法兰克福回家了会计分录看见分厘卡在JFK来自福建快点发货记录看附件资料匮乏看见分厘卡积分回复客户法兰克福回家了会计分录看见分厘卡在JFK来自福建快点发货记录看附件资料匮乏看见分厘卡积分回复客户法兰克福回家了会计分录看见分厘卡在JFK来自福建快点发货记录看附件资料匮乏看见分厘卡积分卡在JFK来自福建快点发货记录看附件资料匮乏看见分厘卡积分', 2, '生活常识类', 1, '2025-12-19 23:23:37', '2025-12-22 22:41:09');
INSERT INTO `articles` VALUES (17, '123', '很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字很多字', 2, '555', 4, '2025-12-20 09:12:36', '2025-12-22 22:41:12');
INSERT INTO `articles` VALUES (64, '105度的你', '因为很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫很烫', 2, '测试', 0, '2025-12-22 23:29:33', '2025-12-22 23:29:33');

-- ----------------------------
-- Table structure for comments
-- ----------------------------
DROP TABLE IF EXISTS `comments`;
CREATE TABLE `comments`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `article_id` int NOT NULL,
  `user_id` int NOT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `commented_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `parent_id` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `fk_comment_article`(`article_id` ASC) USING BTREE,
  INDEX `fk_comment_user`(`user_id` ASC) USING BTREE,
  INDEX `fk_comment_parent`(`parent_id` ASC) USING BTREE,
  CONSTRAINT `fk_comment_article` FOREIGN KEY (`article_id`) REFERENCES `articles` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_comment_parent` FOREIGN KEY (`parent_id`) REFERENCES `comments` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_comment_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 27 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of comments
-- ----------------------------
INSERT INTO `comments` VALUES (1, 1, 1, '这是第 1 条评论', '2025-12-19 22:29:58', NULL);
INSERT INTO `comments` VALUES (2, 2, 2, '这是第 2 条评论', '2025-12-19 22:29:58', NULL);
INSERT INTO `comments` VALUES (3, 5, 3, '这是第 3 条评论', '2025-12-19 22:29:58', NULL);
INSERT INTO `comments` VALUES (4, 6, 4, '这是第 4 条评论', '2025-12-19 22:29:58', NULL);
INSERT INTO `comments` VALUES (5, 8, 1, '这是第 5 条评论', '2025-12-19 22:29:58', NULL);
INSERT INTO `comments` VALUES (6, 10, 2, '这是第 6 条评论', '2025-12-19 22:29:58', NULL);
INSERT INTO `comments` VALUES (7, 12, 3, '这是第 7 条评论', '2025-12-19 22:29:58', NULL);
INSERT INTO `comments` VALUES (8, 14, 4, '这是第 8 条评论', '2025-12-19 22:29:58', NULL);
INSERT INTO `comments` VALUES (14, 1, 2, '111', '2025-12-19 23:35:30', NULL);
INSERT INTO `comments` VALUES (15, 1, 4, '111', '2025-12-19 23:37:55', NULL);
INSERT INTO `comments` VALUES (16, 1, 2, '123', '2025-12-19 23:43:27', 1);
INSERT INTO `comments` VALUES (17, 1, 2, '123', '2025-12-19 23:43:31', 16);
INSERT INTO `comments` VALUES (18, 1, 2, '154', '2025-12-19 23:43:37', 1);
INSERT INTO `comments` VALUES (20, 1, 2, '太棒了', '2025-12-22 10:10:29', NULL);
INSERT INTO `comments` VALUES (21, 2, 2, '文章精炼', '2025-12-22 11:07:46', NULL);
INSERT INTO `comments` VALUES (22, 1, 2, '一般般啦', '2025-12-22 23:35:40', NULL);
INSERT INTO `comments` VALUES (23, 1, 2, '我就不登陆', '2025-12-22 23:39:44', NULL);
INSERT INTO `comments` VALUES (24, 1, 2, '我就不登陆', '2025-12-22 23:41:15', NULL);
INSERT INTO `comments` VALUES (25, 2, 2, '好文章', '2025-12-22 23:53:27', NULL);
INSERT INTO `comments` VALUES (26, 2, 2, '谢谢你的夸奖', '2025-12-23 00:01:41', 2);

-- ----------------------------
-- Table structure for notifications
-- ----------------------------
DROP TABLE IF EXISTS `notifications`;
CREATE TABLE `notifications`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `sender_id` int NULL DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `fk_notification_user`(`user_id` ASC) USING BTREE,
  INDEX `fk_notification_sender`(`sender_id` ASC) USING BTREE,
  CONSTRAINT `fk_notification_sender` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `fk_notification_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of notifications
-- ----------------------------
INSERT INTO `notifications` VALUES (1, 2, NULL, '欢迎使用博客系统', '感谢您注册使用我们的博客系统，祝您使用愉快！', 0, '2025-12-19 22:29:58');
INSERT INTO `notifications` VALUES (2, 2, NULL, '新评论提醒', '您的文章《Node.js 入门》收到了一条新评论。', 0, '2025-12-19 22:29:58');
INSERT INTO `notifications` VALUES (3, 3, NULL, '角色申请被拒绝', '您申请将角色变更为\"作者\"的请求已被拒绝。', 0, '2025-12-20 09:36:17');
INSERT INTO `notifications` VALUES (4, 4, NULL, '角色申请已批准', '您申请将角色变更为\"作者\"的请求已被批准。', 0, '2025-12-20 09:36:20');
INSERT INTO `notifications` VALUES (5, 1, 4, '角色变更申请：reader1', '用户\"reader1\"申请将角色变更为\"读者\"。申请理由：无\"', 0, '2025-12-20 09:45:31');
INSERT INTO `notifications` VALUES (6, 4, 1, '角色申请已批准', '您申请将角色变更为\"读者\"的请求已被批准。', 0, '2025-12-20 09:45:50');

-- ----------------------------
-- Table structure for role_requests
-- ----------------------------
DROP TABLE IF EXISTS `role_requests`;
CREATE TABLE `role_requests`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `request_role` enum('作者','读者') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `reason` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `status` enum('待处理','已批准','已拒绝') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '待处理',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `processed_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `fk_role_request_user`(`user_id` ASC) USING BTREE,
  CONSTRAINT `fk_role_request_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of role_requests
-- ----------------------------
INSERT INTO `role_requests` VALUES (1, 4, '作者', '获得很多文章创作大奖，对文学工作有很大的兴趣', '已批准', '2025-12-20 09:20:22', '2025-12-20 09:36:20');
INSERT INTO `role_requests` VALUES (2, 3, '作者', '', '已拒绝', '2025-12-20 09:25:49', '2025-12-20 09:36:17');
INSERT INTO `role_requests` VALUES (3, 4, '读者', '', '已批准', '2025-12-20 09:45:31', '2025-12-20 09:45:50');

-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `role` enum('作者','读者','管理员') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '读者',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uq_username`(`username` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 17 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of users
-- ----------------------------
INSERT INTO `users` VALUES (1, 'admin', '$2a$10$IdB8B0CCrxKdbiIdiCAJUuBmyedNICt7R2fLot4KfcVNsp1Brt0lS', '管理员', '2025-12-19 22:29:58');
INSERT INTO `users` VALUES (2, 'author1', '$2a$10$Wmt5wvVYRNYiexJULAmqiuutdm10a3cFIPFl.JXs761JVtSjWr7bK', '作者', '2025-12-19 22:29:58');
INSERT INTO `users` VALUES (3, 'author2', '$2a$10$NlC2fj6ZIq56ExHfPHw3TeMTBR1CmVM/MY7xVvAzYVd53pxTQRmi.', '作者', '2025-12-19 22:29:58');
INSERT INTO `users` VALUES (4, 'reader1', '$2a$10$nR7.TBBxu6cjR7QltdcMQ.LCCh9UbQRychD/11I8ZPO1VaA/I6uM.', '读者', '2025-12-19 22:29:58');
INSERT INTO `users` VALUES (5, 'reader2', '$2a$10$vJ6vrDTbP5fHZ1ls8a/WLeir7rrIYwCmCNKOXHLc7PB6bVduS.upi', '读者', '2025-12-20 09:25:03');
INSERT INTO `users` VALUES (6, 'reader3', '$2a$10$r5cJfKJrWvtAPpZ.MirihexXKCy8xQKgPLRNjTcv3J6H1xFGgDoMW', '读者', '2025-12-20 09:25:22');
INSERT INTO `users` VALUES (7, '可爱p', '$2a$10$i7vL/mVU6qgn8Jy1C8vSFeE/sTqJGUq8kQ9BXwNLguocdGetS4TKK', '读者', '2025-12-20 20:46:18');
INSERT INTO `users` VALUES (8, 'pxh', '$2a$10$hv1vtqThViTklQ/4TZjld.kAzES/7dsFvQziYkmYtDbMsgRhXqv9G', '读者', '2025-12-20 21:02:34');
INSERT INTO `users` VALUES (15, '潘晓慧', '$2a$10$P2qrYigfNnkCqUCTnTMvKu7kcO6RStcE0PDxQHwxdaIw8d.04zUXe', '作者', '2025-12-22 22:27:39');

SET FOREIGN_KEY_CHECKS = 1;
