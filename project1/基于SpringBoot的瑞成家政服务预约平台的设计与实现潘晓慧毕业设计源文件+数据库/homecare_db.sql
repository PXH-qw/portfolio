/*
 Navicat Premium Data Transfer

 Source Server         : 208
 Source Server Type    : MySQL
 Source Server Version : 80039 (8.0.39)
 Source Host           : localhost:3307
 Source Schema         : homecare_db

 Target Server Type    : MySQL
 Target Server Version : 80039 (8.0.39)
 File Encoding         : 65001

 Date: 26/04/2026 11:18:02
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for announcement
-- ----------------------------
DROP TABLE IF EXISTS `announcement`;
CREATE TABLE `announcement`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '公告标题',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '公告内容',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '状态: 0-下架 1-上架',
  `sort` int NOT NULL DEFAULT 0 COMMENT '排序',
  `publisher_id` bigint NOT NULL COMMENT '发布人ID',
  `deleted` tinyint NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '系统公告表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of announcement
-- ----------------------------
INSERT INTO `announcement` VALUES (1, '弃用', '1', 1, 0, 1, 0, '2026-04-11 18:26:30', '2026-04-11 18:26:30');

-- ----------------------------
-- Table structure for chat_message
-- ----------------------------
DROP TABLE IF EXISTS `chat_message`;
CREATE TABLE `chat_message`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `order_id` bigint NULL DEFAULT NULL COMMENT '关联订单ID（在线咨询时为null）',
  `sender_id` bigint NOT NULL COMMENT '发送方用户ID',
  `receiver_id` bigint NULL DEFAULT NULL COMMENT '接收方用户ID',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '消息内容',
  `image_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '图片URL（图片消息时必填）',
  `msg_type` tinyint NOT NULL DEFAULT 1 COMMENT '消息类型: 1-文字 2-图片',
  `is_read` tinyint NOT NULL DEFAULT 0 COMMENT '是否已读: 0-未读 1-已读',
  `deleted` tinyint NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '发送时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_order_id`(`order_id` ASC) USING BTREE,
  INDEX `idx_sender_receiver`(`sender_id` ASC, `receiver_id` ASC) USING BTREE,
  INDEX `idx_created_time`(`created_time` ASC) USING BTREE,
  INDEX `idx_sender_receiver_order`(`sender_id` ASC, `receiver_id` ASC, `order_id` ASC) USING BTREE,
  INDEX `idx_receiver_unread`(`receiver_id` ASC, `is_read` ASC, `deleted` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 59 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '聊天消息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of chat_message
-- ----------------------------
INSERT INTO `chat_message` VALUES (19, 0, 0, 1090, '您的服务已通过审核并上架！', NULL, 1, 0, 0, '2026-04-11 20:19:28');
INSERT INTO `chat_message` VALUES (20, 0, 0, 11, '您的服务已通过审核并上架！', NULL, 1, 0, 0, '2026-04-19 12:15:29');
INSERT INTO `chat_message` VALUES (21, 0, 0, 11, '您的服务已通过审核并上架！', NULL, 1, 0, 0, '2026-04-19 16:58:34');
INSERT INTO `chat_message` VALUES (22, NULL, 101, 1, '11', NULL, 1, 1, 0, '2026-04-21 21:31:52');
INSERT INTO `chat_message` VALUES (23, NULL, 1, 101, '11', NULL, 1, 1, 0, '2026-04-22 11:05:45');
INSERT INTO `chat_message` VALUES (24, NULL, 101, 1, '22', NULL, 1, 1, 0, '2026-04-22 11:09:18');
INSERT INTO `chat_message` VALUES (25, NULL, 1, 101, '343', NULL, 1, 1, 0, '2026-04-22 11:22:46');
INSERT INTO `chat_message` VALUES (26, NULL, 1, 101, '11', NULL, 1, 1, 0, '2026-04-22 11:28:01');
INSERT INTO `chat_message` VALUES (27, NULL, 101, 1, '11', NULL, 1, 1, 0, '2026-04-22 11:29:23');
INSERT INTO `chat_message` VALUES (28, 113, 11, NULL, '11', NULL, 1, 0, 0, '2026-04-22 11:57:02');
INSERT INTO `chat_message` VALUES (29, 113, 11, NULL, '11', NULL, 1, 0, 0, '2026-04-22 12:03:37');
INSERT INTO `chat_message` VALUES (30, NULL, 1, 101, '你好', NULL, 1, 1, 0, '2026-04-22 12:39:29');
INSERT INTO `chat_message` VALUES (31, 113, 101, 11, '221', NULL, 1, 0, 0, '2026-04-22 13:50:22');
INSERT INTO `chat_message` VALUES (32, NULL, 1, 101, '你好你好你好你好你好你好你好你好你好你好你好你好你好你好你好你好你好你好你好你好', NULL, 1, 1, 0, '2026-04-22 15:49:19');
INSERT INTO `chat_message` VALUES (33, NULL, 101, 1, '你好你好你好你好你好你好你好你好你好你好你好你好你好你好你好你好你好你好你好你好', NULL, 1, 1, 0, '2026-04-22 15:54:22');
INSERT INTO `chat_message` VALUES (34, 113, 11, 101, '111', NULL, 1, 0, 0, '2026-04-22 17:36:05');
INSERT INTO `chat_message` VALUES (35, NULL, 1, 101, '11', NULL, 1, 1, 0, '2026-04-22 18:11:29');
INSERT INTO `chat_message` VALUES (36, NULL, 11, 1, '111', NULL, 1, 1, 0, '2026-04-22 18:28:45');
INSERT INTO `chat_message` VALUES (37, NULL, 1, 11, '222', NULL, 1, 1, 0, '2026-04-22 18:52:34');
INSERT INTO `chat_message` VALUES (38, NULL, 11, 1, '你好', NULL, 1, 1, 0, '2026-04-22 18:52:53');
INSERT INTO `chat_message` VALUES (39, NULL, 1, 11, '真棒', NULL, 1, 1, 0, '2026-04-22 18:53:28');
INSERT INTO `chat_message` VALUES (40, NULL, 1, 11, '222', NULL, 1, 1, 0, '2026-04-22 18:57:52');
INSERT INTO `chat_message` VALUES (41, NULL, 11, 1, '.....', NULL, 1, 1, 0, '2026-04-22 18:58:17');
INSERT INTO `chat_message` VALUES (42, NULL, 11, 1, '请问对服务有什么期待，需要具体完成什么细节', NULL, 1, 1, 0, '2026-04-22 18:59:08');
INSERT INTO `chat_message` VALUES (43, NULL, 11, 1, '请问对服务有什么期待，需要具体完成什么细节', NULL, 1, 1, 0, '2026-04-22 18:59:18');
INSERT INTO `chat_message` VALUES (44, NULL, 1, 11, '顾客很满意你的服务', NULL, 1, 1, 0, '2026-04-22 19:00:05');
INSERT INTO `chat_message` VALUES (45, 113, 101, 11, '我需要你准时到达', NULL, 1, 0, 0, '2026-04-22 19:01:05');
INSERT INTO `chat_message` VALUES (46, 0, 0, 11, '您的服务已通过审核并上架！', NULL, 1, 0, 0, '2026-04-23 20:30:51');
INSERT INTO `chat_message` VALUES (47, 0, 0, 11, '您的服务审核未通过，原因：123，请修改后重新提交', NULL, 1, 0, 0, '2026-04-23 20:54:36');
INSERT INTO `chat_message` VALUES (48, NULL, 11, 1, '你好', NULL, 1, 1, 0, '2026-04-23 20:56:11');
INSERT INTO `chat_message` VALUES (49, NULL, 1, 11, '你好', NULL, 1, 1, 0, '2026-04-23 22:49:28');
INSERT INTO `chat_message` VALUES (50, 112, 101, 11, '你好', NULL, 1, 0, 0, '2026-04-24 10:39:00');
INSERT INTO `chat_message` VALUES (51, 0, 0, 11, '您的服务已通过审核并上架！', NULL, 1, 0, 0, '2026-04-24 13:04:55');
INSERT INTO `chat_message` VALUES (52, 0, 0, 11, '您的服务已通过审核并上架！', NULL, 1, 0, 0, '2026-04-24 16:21:29');
INSERT INTO `chat_message` VALUES (53, 0, 0, 12, '您的服务已通过审核并上架！', NULL, 1, 0, 0, '2026-04-24 22:46:31');
INSERT INTO `chat_message` VALUES (54, 0, 0, 12, '您的服务已通过审核并上架！', NULL, 1, 0, 0, '2026-04-24 22:56:30');
INSERT INTO `chat_message` VALUES (55, NULL, 103, 1, '你好你好你好你好你好你好你好你好你好你好你好你好你好你好你好你好你好你好你好你好', NULL, 1, 1, 0, '2026-04-24 23:01:05');
INSERT INTO `chat_message` VALUES (56, 0, 0, 12, '您的服务已通过审核并上架！', NULL, 1, 0, 0, '2026-04-24 23:33:02');
INSERT INTO `chat_message` VALUES (57, 0, 0, 12, '您的服务已通过审核并上架！', NULL, 1, 0, 0, '2026-04-25 00:14:28');
INSERT INTO `chat_message` VALUES (58, 0, 0, 12, '您的服务已通过审核并上架！', NULL, 1, 0, 0, '2026-04-25 09:13:38');

-- ----------------------------
-- Table structure for complaint
-- ----------------------------
DROP TABLE IF EXISTS `complaint`;
CREATE TABLE `complaint`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `complainant_id` bigint NOT NULL COMMENT '投诉方用户ID',
  `respondent_id` bigint NOT NULL COMMENT '被投诉方用户ID',
  `order_id` bigint NOT NULL COMMENT '关联订单ID',
  `type` tinyint NOT NULL DEFAULT 1 COMMENT '投诉类型: 1-服务质量 2-安全问题 3-违规行为 4-其他',
  `content` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '投诉内容',
  `status` tinyint NOT NULL DEFAULT 0 COMMENT '状态: 0-待处理 1-处理中 2-已解决 3-已关闭',
  `handler_id` bigint NULL DEFAULT NULL COMMENT '处理客服/管理员ID',
  `result` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '处理结果',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '内部备注',
  `deleted` tinyint NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_complainant_id`(`complainant_id` ASC) USING BTREE,
  INDEX `idx_order_id`(`order_id` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '投诉表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of complaint
-- ----------------------------

-- ----------------------------
-- Table structure for complaint_image
-- ----------------------------
DROP TABLE IF EXISTS `complaint_image`;
CREATE TABLE `complaint_image`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `complaint_id` bigint NOT NULL COMMENT '投诉ID',
  `image_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '图片URL',
  `deleted` tinyint NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_complaint_id`(`complaint_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '投诉举证图片表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of complaint_image
-- ----------------------------

-- ----------------------------
-- Table structure for consultation
-- ----------------------------
DROP TABLE IF EXISTS `consultation`;
CREATE TABLE `consultation`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint NOT NULL COMMENT '咨询用户ID',
  `customer_service_id` bigint NULL DEFAULT NULL COMMENT '接待客服ID',
  `type` tinyint NOT NULL DEFAULT 1 COMMENT '咨询类型: 1-平台使用 2-订单问题 3-提现问题 4-其他',
  `first_message` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '首条咨询内容',
  `status` tinyint NOT NULL DEFAULT 0 COMMENT '状态: 0-待接入 1-处理中 2-已解决 3-未解决',
  `deleted` tinyint NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_customer_service_id`(`customer_service_id` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '在线咨询表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of consultation
-- ----------------------------

-- ----------------------------
-- Table structure for consultation_message
-- ----------------------------
DROP TABLE IF EXISTS `consultation_message`;
CREATE TABLE `consultation_message`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `consultation_id` bigint NOT NULL COMMENT '咨询ID',
  `sender_id` bigint NOT NULL COMMENT '发送方用户ID',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '消息内容',
  `msg_type` tinyint NOT NULL DEFAULT 1 COMMENT '消息类型: 1-文字 2-图片',
  `is_read` tinyint NOT NULL DEFAULT 0 COMMENT '是否已读',
  `deleted` tinyint NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '发送时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_consultation_id`(`consultation_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 15 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '咨询消息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of consultation_message
-- ----------------------------

-- ----------------------------
-- Table structure for favorite
-- ----------------------------
DROP TABLE IF EXISTS `favorite`;
CREATE TABLE `favorite`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `target_id` bigint NOT NULL COMMENT '收藏目标ID',
  `target_type` tinyint NOT NULL DEFAULT 1 COMMENT '收藏类型: 1-服务人员 2-服务类型',
  `deleted` tinyint NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_user_target`(`user_id` ASC, `target_id` ASC, `target_type` ASC) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '收藏表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of favorite
-- ----------------------------

-- ----------------------------
-- Table structure for operation_log
-- ----------------------------
DROP TABLE IF EXISTS `operation_log`;
CREATE TABLE `operation_log`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint NOT NULL COMMENT '操作人ID',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '操作人账号',
  `action` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '操作动作',
  `detail` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '操作详情',
  `ip` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '操作IP',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '操作时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_created_time`(`created_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 57 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '操作日志表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of operation_log
-- ----------------------------
INSERT INTO `operation_log` VALUES (1, 1, '平台管理员', '禁用用户账号: userId=1090', NULL, NULL, '2026-04-09 20:54:47');
INSERT INTO `operation_log` VALUES (2, 1, '平台管理员', '启用用户账号: userId=1090', NULL, NULL, '2026-04-09 20:54:50');
INSERT INTO `operation_log` VALUES (3, 1, '平台管理员', '添加新用户: username=何九, role=1', NULL, NULL, '2026-04-10 10:30:00');
INSERT INTO `operation_log` VALUES (4, 1, '平台管理员', '添加新用户: username=何十, role=1', NULL, NULL, '2026-04-10 10:37:13');
INSERT INTO `operation_log` VALUES (5, 1, '平台管理员', '更新用户信息: userId=1092', NULL, NULL, '2026-04-10 14:53:57');
INSERT INTO `operation_log` VALUES (6, 1, '平台管理员', '禁用用户账号: userId=1092', NULL, NULL, '2026-04-10 14:54:27');
INSERT INTO `operation_log` VALUES (7, 1, '平台管理员', '启用用户账号: userId=1092', NULL, NULL, '2026-04-10 14:55:06');
INSERT INTO `operation_log` VALUES (8, 1, '平台管理员', '禁用用户账号: userId=1092', NULL, NULL, '2026-04-10 14:55:09');
INSERT INTO `operation_log` VALUES (9, 1, '平台管理员', '更新用户信息: userId=1092', NULL, NULL, '2026-04-10 14:55:15');
INSERT INTO `operation_log` VALUES (10, 1, '平台管理员', '审核服务人员证书: workerId=868, 结果=通过', NULL, NULL, '2026-04-10 17:03:27');
INSERT INTO `operation_log` VALUES (11, 1, '平台管理员', '审核服务人员资质: workerId=868, result=2', NULL, NULL, '2026-04-10 17:04:07');
INSERT INTO `operation_log` VALUES (12, 1, '平台管理员', '审核服务人员证书: workerId=868, 结果=通过', NULL, NULL, '2026-04-10 23:07:22');
INSERT INTO `operation_log` VALUES (13, 1, '平台管理员', '审核服务人员资质: workerId=857, result=2', NULL, NULL, '2026-04-10 23:07:42');
INSERT INTO `operation_log` VALUES (14, 1, '平台管理员', '启用用户账号: userId=1092', NULL, NULL, '2026-04-10 23:08:01');
INSERT INTO `operation_log` VALUES (15, 1, '平台管理员', '审核服务: serviceId=153, result=1', NULL, NULL, '2026-04-11 15:15:12');
INSERT INTO `operation_log` VALUES (16, 1, '平台管理员', '审核服务: serviceId=154, result=1', NULL, NULL, '2026-04-11 15:17:24');
INSERT INTO `operation_log` VALUES (17, 1, '平台管理员', '审核服务: serviceId=154, result=2', NULL, NULL, '2026-04-11 15:17:43');
INSERT INTO `operation_log` VALUES (18, 1, '平台管理员', '管理员发布服务: workerId=868, serviceTypeId=1', NULL, NULL, '2026-04-11 16:00:25');
INSERT INTO `operation_log` VALUES (19, 1, '平台管理员', '管理员修改服务: serviceId=155', NULL, NULL, '2026-04-11 16:29:23');
INSERT INTO `operation_log` VALUES (20, 1, '平台管理员', '管理员删除服务: serviceId=153', NULL, NULL, '2026-04-11 16:29:35');
INSERT INTO `operation_log` VALUES (21, 1, '平台管理员', '管理员修改订单服务时间: orderId=27', NULL, NULL, '2026-04-11 17:32:40');
INSERT INTO `operation_log` VALUES (22, 1, '平台管理员', '管理员删除订单: orderId=27', NULL, NULL, '2026-04-11 17:39:49');
INSERT INTO `operation_log` VALUES (23, 1, '平台管理员', '管理员删除订单: orderId=27', NULL, NULL, '2026-04-11 17:40:27');
INSERT INTO `operation_log` VALUES (24, 1, '平台管理员', '管理员删除订单: orderId=27', NULL, NULL, '2026-04-11 17:43:33');
INSERT INTO `operation_log` VALUES (25, 1, '平台管理员', '管理员删除用户: userId=9', NULL, NULL, '2026-04-11 17:51:57');
INSERT INTO `operation_log` VALUES (26, 1, '平台管理员', '审核服务: serviceId=155, result=1', NULL, NULL, '2026-04-11 20:19:28');
INSERT INTO `operation_log` VALUES (27, 1, '平台管理员', '审核证书: certId=15, 结果=通过', NULL, NULL, '2026-04-18 22:05:29');
INSERT INTO `operation_log` VALUES (28, 1, '平台管理员', '审核证书: certId=15, 结果=驳回', NULL, NULL, '2026-04-18 22:07:56');
INSERT INTO `operation_log` VALUES (29, 1, '平台管理员', '审核证书: certId=15, 结果=通过', NULL, NULL, '2026-04-18 22:11:44');
INSERT INTO `operation_log` VALUES (30, 1, '平台管理员', '审核证书: certId=16, 结果=通过', NULL, NULL, '2026-04-18 22:17:43');
INSERT INTO `operation_log` VALUES (31, 1, '平台管理员', '审核证书: certId=3, 结果=驳回', NULL, NULL, '2026-04-18 22:40:05');
INSERT INTO `operation_log` VALUES (32, 1, '平台管理员', '审核服务: serviceId=97, result=1', NULL, NULL, '2026-04-19 12:15:29');
INSERT INTO `operation_log` VALUES (33, 1, '平台管理员', '审核服务: serviceId=109, result=1', NULL, NULL, '2026-04-19 16:58:34');
INSERT INTO `operation_log` VALUES (34, 1, '平台管理员', '禁用用户账号: userId=13', NULL, NULL, '2026-04-19 20:57:34');
INSERT INTO `operation_log` VALUES (35, 1, '平台管理员', '启用用户账号: userId=13', NULL, NULL, '2026-04-19 20:57:36');
INSERT INTO `operation_log` VALUES (36, 1, '平台管理员', '禁用用户账号: userId=13', NULL, NULL, '2026-04-23 13:51:58');
INSERT INTO `operation_log` VALUES (37, 1, '平台管理员', '启用用户账号: userId=13', NULL, NULL, '2026-04-23 13:52:01');
INSERT INTO `operation_log` VALUES (38, 1, '平台管理员', '审核用户实名认证: userId=1260, result=2', NULL, NULL, '2026-04-23 16:28:39');
INSERT INTO `operation_log` VALUES (39, 1, '测试姓名', '审核服务: serviceId=174, result=1', NULL, NULL, '2026-04-23 20:30:51');
INSERT INTO `operation_log` VALUES (40, 1, '测试姓名', '审核服务: serviceId=173, result=2', NULL, NULL, '2026-04-23 20:54:36');
INSERT INTO `operation_log` VALUES (41, 1, '测试姓名', '审核用户实名认证: userId=1276, result=2', NULL, NULL, '2026-04-23 20:55:16');
INSERT INTO `operation_log` VALUES (42, 1, '测试姓名', '更新用户信息: userId=1276', NULL, NULL, '2026-04-23 20:55:37');
INSERT INTO `operation_log` VALUES (43, 1, '测试姓名', '禁用用户账号: userId=1276', NULL, NULL, '2026-04-23 20:55:43');
INSERT INTO `operation_log` VALUES (44, 1, '测试姓名', '启用用户账号: userId=1276', NULL, NULL, '2026-04-23 20:55:46');
INSERT INTO `operation_log` VALUES (45, 1, '测试姓名', '管理员删除用户: userId=1276', NULL, NULL, '2026-04-23 20:55:48');
INSERT INTO `operation_log` VALUES (46, 1, '小美', '审核服务: serviceId=175, result=1', NULL, NULL, '2026-04-24 13:04:55');
INSERT INTO `operation_log` VALUES (47, 1, '小美', '审核服务: serviceId=176, result=1', NULL, NULL, '2026-04-24 16:21:29');
INSERT INTO `operation_log` VALUES (48, 1, '小美', '审核证书: certId=15, 结果=通过', NULL, NULL, '2026-04-24 16:25:26');
INSERT INTO `operation_log` VALUES (49, 1, '小美', '审核服务: serviceId=177, result=1', NULL, NULL, '2026-04-24 22:46:31');
INSERT INTO `operation_log` VALUES (50, 1, '小美', '审核服务: serviceId=178, result=1', NULL, NULL, '2026-04-24 22:56:30');
INSERT INTO `operation_log` VALUES (51, 1, '小美', '审核服务: serviceId=179, result=1', NULL, NULL, '2026-04-24 23:33:02');
INSERT INTO `operation_log` VALUES (52, 1, '小美', '禁用用户账号: userId=13', NULL, NULL, '2026-04-24 23:39:19');
INSERT INTO `operation_log` VALUES (53, 1, '小美', '启用用户账号: userId=13', NULL, NULL, '2026-04-24 23:39:23');
INSERT INTO `operation_log` VALUES (54, 1, '小美', '审核服务: serviceId=180, result=1', NULL, NULL, '2026-04-25 00:14:28');
INSERT INTO `operation_log` VALUES (55, 1, '小美', '审核服务: serviceId=181, result=1', NULL, NULL, '2026-04-25 09:13:38');
INSERT INTO `operation_log` VALUES (56, 1, '小美', '审核证书: certId=20, 结果=通过', NULL, NULL, '2026-04-25 09:16:43');

-- ----------------------------
-- Table structure for order_status_log
-- ----------------------------
DROP TABLE IF EXISTS `order_status_log`;
CREATE TABLE `order_status_log`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `order_id` bigint NOT NULL COMMENT '订单ID',
  `old_status` tinyint NULL DEFAULT NULL COMMENT '原状态',
  `new_status` tinyint NOT NULL COMMENT '新状态',
  `operator_id` bigint NULL DEFAULT NULL COMMENT '操作人ID',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_order_id`(`order_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 138 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '订单状态变更日志表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of order_status_log
-- ----------------------------
INSERT INTO `order_status_log` VALUES (1, 1, NULL, 0, 1, '订单创建', '2026-02-27 20:46:27');
INSERT INTO `order_status_log` VALUES (2, 1, 0, 1, 16, '服务人员接单', '2026-02-27 20:46:27');
INSERT INTO `order_status_log` VALUES (3, 1, 1, 2, 16, '订单状态更新', '2026-02-27 20:46:27');
INSERT INTO `order_status_log` VALUES (4, 1, 2, 3, 16, '服务开始', '2026-02-27 20:46:27');
INSERT INTO `order_status_log` VALUES (5, 1, 3, 4, 16, '服务完成', '2026-02-27 20:46:27');
INSERT INTO `order_status_log` VALUES (6, 2, NULL, 0, 2, '订单创建', '2026-02-27 20:46:27');
INSERT INTO `order_status_log` VALUES (7, 2, 0, 1, 17, '服务人员接单', '2026-02-27 20:46:27');
INSERT INTO `order_status_log` VALUES (8, 2, 1, 2, 17, '订单状态更新', '2026-02-27 20:46:27');
INSERT INTO `order_status_log` VALUES (9, 2, 2, 3, 17, '服务开始', '2026-02-27 20:46:27');
INSERT INTO `order_status_log` VALUES (10, 2, 3, 4, 17, '服务完成', '2026-02-27 20:46:27');
INSERT INTO `order_status_log` VALUES (11, 3, NULL, 0, 3, '订单创建', '2026-02-27 20:46:27');
INSERT INTO `order_status_log` VALUES (12, 3, 0, 1, 18, '服务人员接单', '2026-02-27 20:46:27');
INSERT INTO `order_status_log` VALUES (13, 3, 1, 2, 18, '订单状态更新', '2026-02-27 20:46:27');
INSERT INTO `order_status_log` VALUES (14, 3, 2, 3, 18, '服务开始', '2026-02-27 20:46:27');
INSERT INTO `order_status_log` VALUES (15, 3, 3, 4, 18, '服务完成', '2026-02-27 20:46:27');
INSERT INTO `order_status_log` VALUES (16, 16, NULL, 0, 1089, '创建订单', '2026-04-08 20:55:50');
INSERT INTO `order_status_log` VALUES (17, 17, NULL, 0, 1089, '创建订单', '2026-04-08 21:06:49');
INSERT INTO `order_status_log` VALUES (18, 18, NULL, 0, 1089, '创建订单', '2026-04-08 21:09:26');
INSERT INTO `order_status_log` VALUES (19, 19, NULL, 0, 1089, '创建订单', '2026-04-08 21:42:39');
INSERT INTO `order_status_log` VALUES (20, 20, NULL, 0, 1089, '创建订单', '2026-04-09 10:41:24');
INSERT INTO `order_status_log` VALUES (21, 21, NULL, 0, 1089, '创建订单', '2026-04-09 10:42:06');
INSERT INTO `order_status_log` VALUES (22, 22, NULL, 0, 1089, '创建订单', '2026-04-09 10:43:35');
INSERT INTO `order_status_log` VALUES (23, 23, NULL, 0, 1089, '创建订单', '2026-04-09 10:55:01');
INSERT INTO `order_status_log` VALUES (24, 24, NULL, 0, 1089, '创建订单', '2026-04-09 11:04:14');
INSERT INTO `order_status_log` VALUES (25, 25, NULL, 0, 1089, '创建订单', '2026-04-09 16:02:49');
INSERT INTO `order_status_log` VALUES (26, 25, 0, 5, 1089, '取消订单：null', '2026-04-09 16:58:06');
INSERT INTO `order_status_log` VALUES (27, 24, 0, 5, 1089, '取消订单：null', '2026-04-09 16:58:34');
INSERT INTO `order_status_log` VALUES (28, 23, 0, 5, 1089, '取消订单：null', '2026-04-09 17:07:58');
INSERT INTO `order_status_log` VALUES (29, 22, 0, 5, 1089, '取消订单：null', '2026-04-09 17:11:07');
INSERT INTO `order_status_log` VALUES (30, 16, 0, 5, 1089, '取消订单：null', '2026-04-09 17:11:35');
INSERT INTO `order_status_log` VALUES (31, 17, 0, 5, 1089, '取消订单：null', '2026-04-09 17:11:39');
INSERT INTO `order_status_log` VALUES (32, 18, 0, 5, 1089, '取消订单：null', '2026-04-09 17:12:00');
INSERT INTO `order_status_log` VALUES (33, 19, 0, 5, 1089, '取消订单：null', '2026-04-09 17:12:09');
INSERT INTO `order_status_log` VALUES (34, 20, 0, 5, 1089, '取消订单：null', '2026-04-09 17:12:13');
INSERT INTO `order_status_log` VALUES (35, 26, NULL, 0, 1089, '创建订单', '2026-04-09 18:23:52');
INSERT INTO `order_status_log` VALUES (36, 26, 0, 5, 1089, '取消订单：null', '2026-04-09 18:24:42');
INSERT INTO `order_status_log` VALUES (37, 27, NULL, 0, 1089, '创建订单', '2026-04-09 18:25:31');
INSERT INTO `order_status_log` VALUES (38, 101, NULL, 0, 101, '创建订单', '2026-04-12 14:44:35');
INSERT INTO `order_status_log` VALUES (39, 102, NULL, 0, 101, '创建订单', '2026-04-12 14:44:57');
INSERT INTO `order_status_log` VALUES (40, 103, NULL, 0, 101, '创建订单', '2026-04-12 14:45:28');
INSERT INTO `order_status_log` VALUES (41, 104, NULL, 0, 101, '创建订单', '2026-04-12 14:46:06');
INSERT INTO `order_status_log` VALUES (42, 105, NULL, 0, 101, '创建订单', '2026-04-12 14:46:36');
INSERT INTO `order_status_log` VALUES (43, 104, 0, 1, 11, '服务人员接单', '2026-04-12 14:49:15');
INSERT INTO `order_status_log` VALUES (44, 102, 0, 1, 11, '服务人员接单', '2026-04-12 14:49:19');
INSERT INTO `order_status_log` VALUES (45, 103, 0, 1, 11, '服务人员接单', '2026-04-12 14:49:25');
INSERT INTO `order_status_log` VALUES (46, 101, 0, 1, 11, '服务人员接单', '2026-04-12 14:49:34');
INSERT INTO `order_status_log` VALUES (47, 105, 0, 0, 19, '拒单: 临时有事', '2026-04-12 14:50:22');
INSERT INTO `order_status_log` VALUES (48, 102, 1, 3, 11, '服务人员到达打卡', '2026-04-12 14:54:27');
INSERT INTO `order_status_log` VALUES (49, 103, 1, 3, 11, '服务人员到达打卡', '2026-04-12 14:54:29');
INSERT INTO `order_status_log` VALUES (50, 104, 1, 3, 11, '服务人员到达打卡', '2026-04-12 14:54:31');
INSERT INTO `order_status_log` VALUES (51, 104, 3, 4, 11, '服务完成', '2026-04-12 15:52:37');
INSERT INTO `order_status_log` VALUES (52, 102, 3, 4, 11, '服务完成', '2026-04-12 15:52:41');
INSERT INTO `order_status_log` VALUES (53, 104, 3, 4, 101, '雇主确认服务完成', '2026-04-12 15:54:26');
INSERT INTO `order_status_log` VALUES (54, 103, 3, 4, 101, '雇主确认服务完成', '2026-04-12 16:08:22');
INSERT INTO `order_status_log` VALUES (55, 106, NULL, 0, 101, '创建订单', '2026-04-12 16:26:04');
INSERT INTO `order_status_log` VALUES (56, 106, 0, 1, 11, '服务人员接单', '2026-04-12 16:32:10');
INSERT INTO `order_status_log` VALUES (57, 101, 1, 3, 11, '服务人员到达打卡', '2026-04-12 16:32:16');
INSERT INTO `order_status_log` VALUES (58, 106, 1, 3, 101, '开启服务', '2026-04-12 16:58:52');
INSERT INTO `order_status_log` VALUES (59, 105, 0, 5, 101, '取消订单：buxuyao', '2026-04-12 17:18:11');
INSERT INTO `order_status_log` VALUES (60, 106, 3, 4, 101, '雇主确认服务完成', '2026-04-12 17:19:02');
INSERT INTO `order_status_log` VALUES (61, 107, NULL, 0, 101, '创建订单', '2026-04-12 17:24:56');
INSERT INTO `order_status_log` VALUES (62, 107, 0, 1, 19, '服务人员接单', '2026-04-12 17:26:11');
INSERT INTO `order_status_log` VALUES (63, 107, 1, 3, 19, '开启服务', '2026-04-12 17:27:15');
INSERT INTO `order_status_log` VALUES (64, 107, 3, 4, 19, '服务完成', '2026-04-12 17:27:27');
INSERT INTO `order_status_log` VALUES (65, 104, 3, 4, 101, '雇主确认服务完成', '2026-04-12 17:57:49');
INSERT INTO `order_status_log` VALUES (66, 102, 3, 4, 101, '雇主确认服务完成', '2026-04-12 20:38:23');
INSERT INTO `order_status_log` VALUES (67, 108, NULL, 0, 101, '创建订单', '2026-04-17 21:07:10');
INSERT INTO `order_status_log` VALUES (68, 101, 3, 4, 101, '雇主确认服务完成', '2026-04-17 21:14:21');
INSERT INTO `order_status_log` VALUES (69, 108, 0, 1, 11, '服务人员接单', '2026-04-17 21:25:12');
INSERT INTO `order_status_log` VALUES (70, 108, 1, 3, 11, '开启服务', '2026-04-17 21:25:14');
INSERT INTO `order_status_log` VALUES (71, 108, 3, 4, 11, '服务完成', '2026-04-17 21:25:17');
INSERT INTO `order_status_log` VALUES (72, 109, NULL, 0, 101, '创建订单', '2026-04-17 21:33:50');
INSERT INTO `order_status_log` VALUES (73, 110, NULL, 0, 101, '创建订单', '2026-04-17 21:34:13');
INSERT INTO `order_status_log` VALUES (74, 111, NULL, 0, 101, '创建订单', '2026-04-17 21:34:44');
INSERT INTO `order_status_log` VALUES (75, 112, NULL, 0, 101, '创建订单', '2026-04-17 21:35:12');
INSERT INTO `order_status_log` VALUES (76, 110, 0, 1, 11, '服务人员接单', '2026-04-17 21:36:11');
INSERT INTO `order_status_log` VALUES (77, 111, 0, 1, 11, '服务人员接单', '2026-04-17 21:36:17');
INSERT INTO `order_status_log` VALUES (78, 109, 0, 1, 11, '服务人员接单', '2026-04-17 21:36:21');
INSERT INTO `order_status_log` VALUES (79, 110, 1, 3, 11, '开启服务', '2026-04-17 21:36:26');
INSERT INTO `order_status_log` VALUES (80, 109, 1, 3, 11, '开启服务', '2026-04-17 21:36:35');
INSERT INTO `order_status_log` VALUES (81, 109, 3, 4, 11, '服务完成', '2026-04-17 21:36:41');
INSERT INTO `order_status_log` VALUES (82, 110, 3, 4, 101, '雇主确认服务完成', '2026-04-18 16:34:49');
INSERT INTO `order_status_log` VALUES (83, 111, 1, 3, 101, '开启服务', '2026-04-18 18:48:28');
INSERT INTO `order_status_log` VALUES (84, 111, 3, 4, 101, '雇主确认服务完成', '2026-04-18 18:48:39');
INSERT INTO `order_status_log` VALUES (85, 113, NULL, 0, 101, '创建订单', '2026-04-19 12:27:16');
INSERT INTO `order_status_log` VALUES (86, 113, 0, 1, 11, '服务人员接单', '2026-04-19 12:28:02');
INSERT INTO `order_status_log` VALUES (87, 112, 0, 1, 11, '服务人员接单', '2026-04-19 12:28:10');
INSERT INTO `order_status_log` VALUES (88, 113, 1, 3, 101, '开启服务', '2026-04-19 12:28:27');
INSERT INTO `order_status_log` VALUES (89, 112, 1, 3, 101, '开启服务', '2026-04-19 12:28:29');
INSERT INTO `order_status_log` VALUES (90, 113, 3, 4, 101, '雇主确认服务完成', '2026-04-19 12:30:53');
INSERT INTO `order_status_log` VALUES (91, 112, 3, 4, 101, '雇主确认服务完成', '2026-04-19 12:32:40');
INSERT INTO `order_status_log` VALUES (92, 114, NULL, 0, 101, '创建订单', '2026-04-19 20:47:37');
INSERT INTO `order_status_log` VALUES (93, 114, 0, 5, 101, '取消订单：ok', '2026-04-22 11:43:01');
INSERT INTO `order_status_log` VALUES (94, 115, NULL, 0, 101, '创建订单', '2026-04-23 20:46:53');
INSERT INTO `order_status_log` VALUES (95, 115, 0, 1, 11, '服务人员接单', '2026-04-23 20:47:17');
INSERT INTO `order_status_log` VALUES (96, 113, 0, 1, 11, '服务人员接单', '2026-04-23 20:47:21');
INSERT INTO `order_status_log` VALUES (97, 115, 1, 3, 101, '开启服务', '2026-04-23 20:49:23');
INSERT INTO `order_status_log` VALUES (98, 113, 1, 3, 11, '开启服务', '2026-04-23 20:49:35');
INSERT INTO `order_status_log` VALUES (99, 115, 3, 4, 101, '雇主确认服务完成', '2026-04-23 20:49:44');
INSERT INTO `order_status_log` VALUES (100, 113, 3, 4, 11, '服务完成', '2026-04-24 11:23:05');
INSERT INTO `order_status_log` VALUES (101, 116, NULL, 0, 101, '创建订单', '2026-04-24 14:27:37');
INSERT INTO `order_status_log` VALUES (102, 117, NULL, 0, 102, '创建订单', '2026-04-24 15:36:29');
INSERT INTO `order_status_log` VALUES (103, 118, NULL, 0, 102, '创建订单', '2026-04-24 15:37:30');
INSERT INTO `order_status_log` VALUES (104, 119, NULL, 0, 102, '创建订单', '2026-04-24 15:38:02');
INSERT INTO `order_status_log` VALUES (105, 120, NULL, 0, 102, '创建订单', '2026-04-24 15:38:31');
INSERT INTO `order_status_log` VALUES (106, 120, 0, 1, 11, '服务人员接单', '2026-04-24 15:39:11');
INSERT INTO `order_status_log` VALUES (107, 117, 0, 0, 11, '拒单: 临时有事', '2026-04-24 15:39:29');
INSERT INTO `order_status_log` VALUES (108, 117, 0, 0, 11, '拒单: 临时有事', '2026-04-24 15:40:32');
INSERT INTO `order_status_log` VALUES (109, 120, 1, 3, 102, '开启服务', '2026-04-24 15:42:41');
INSERT INTO `order_status_log` VALUES (110, 120, 3, 4, 102, '雇主确认服务完成', '2026-04-24 15:42:46');
INSERT INTO `order_status_log` VALUES (111, 119, 0, 1, 11, '服务人员接单', '2026-04-24 15:50:45');
INSERT INTO `order_status_log` VALUES (112, 118, 0, 1, 11, '服务人员接单', '2026-04-24 15:51:02');
INSERT INTO `order_status_log` VALUES (113, 119, 1, 3, 102, '开启服务', '2026-04-24 15:54:07');
INSERT INTO `order_status_log` VALUES (114, 121, NULL, 0, 102, '创建订单', '2026-04-24 16:22:22');
INSERT INTO `order_status_log` VALUES (115, 121, 0, 1, 11, '服务人员接单', '2026-04-24 16:22:43');
INSERT INTO `order_status_log` VALUES (116, 121, 1, 3, 102, '开启服务', '2026-04-24 16:22:57');
INSERT INTO `order_status_log` VALUES (117, 121, 3, 4, 102, '雇主确认服务完成', '2026-04-24 16:23:02');
INSERT INTO `order_status_log` VALUES (118, 122, NULL, 0, 103, '创建订单', '2026-04-24 22:48:17');
INSERT INTO `order_status_log` VALUES (119, 122, 0, 1, 12, '服务人员接单', '2026-04-24 22:48:37');
INSERT INTO `order_status_log` VALUES (120, 122, 1, 3, 103, '开启服务', '2026-04-24 22:48:44');
INSERT INTO `order_status_log` VALUES (121, 122, 3, 4, 103, '雇主确认服务完成', '2026-04-24 22:48:50');
INSERT INTO `order_status_log` VALUES (122, 122, 4, 3, 12, '开启服务', '2026-04-24 22:53:15');
INSERT INTO `order_status_log` VALUES (123, 122, 3, 4, 12, '服务完成', '2026-04-24 22:53:28');
INSERT INTO `order_status_log` VALUES (124, 123, NULL, 0, 103, '创建订单', '2026-04-24 22:57:24');
INSERT INTO `order_status_log` VALUES (125, 123, 0, 1, 12, '服务人员接单', '2026-04-24 22:57:37');
INSERT INTO `order_status_log` VALUES (126, 123, 1, 3, 12, '开启服务', '2026-04-24 22:57:48');
INSERT INTO `order_status_log` VALUES (127, 123, 3, 3, 103, '开启服务', '2026-04-24 22:57:51');
INSERT INTO `order_status_log` VALUES (128, 123, 3, 4, 103, '雇主确认服务完成', '2026-04-24 22:57:55');
INSERT INTO `order_status_log` VALUES (129, 124, NULL, 0, 103, '创建订单', '2026-04-24 23:34:09');
INSERT INTO `order_status_log` VALUES (130, 124, 0, 1, 12, '服务人员接单', '2026-04-24 23:34:31');
INSERT INTO `order_status_log` VALUES (131, 124, 1, 3, 12, '开启服务', '2026-04-24 23:34:35');
INSERT INTO `order_status_log` VALUES (132, 124, 3, 4, 103, '雇主确认服务完成', '2026-04-24 23:34:45');
INSERT INTO `order_status_log` VALUES (133, 125, NULL, 0, 103, '创建订单', '2026-04-25 00:15:41');
INSERT INTO `order_status_log` VALUES (134, 125, 0, 1, 12, '服务人员接单', '2026-04-25 00:15:54');
INSERT INTO `order_status_log` VALUES (135, 125, 1, 3, 103, '开启服务', '2026-04-25 00:16:26');
INSERT INTO `order_status_log` VALUES (136, 125, 3, 4, 103, '雇主确认服务完成', '2026-04-25 00:16:29');
INSERT INTO `order_status_log` VALUES (137, 126, NULL, 0, 103, '创建订单', '2026-04-25 09:14:34');

-- ----------------------------
-- Table structure for orders
-- ----------------------------
DROP TABLE IF EXISTS `orders`;
CREATE TABLE `orders`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `order_no` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '订单编号',
  `employer_id` bigint NOT NULL COMMENT '雇主ID',
  `worker_id` bigint NULL DEFAULT NULL COMMENT '服务人员ID',
  `service_type_id` bigint NOT NULL COMMENT '服务类型ID',
  `address_id` bigint NULL DEFAULT NULL,
  `address_detail` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '服务地址快照',
  `service_date` datetime NOT NULL COMMENT '预约服务时间',
  `service_hours` decimal(4, 1) NOT NULL COMMENT '服务时长（小时）',
  `unit_price` decimal(10, 2) NOT NULL COMMENT '服务单价',
  `total_price` decimal(12, 2) NOT NULL COMMENT '订单总价',
  `status` tinyint NOT NULL DEFAULT 0 COMMENT '订单状态: 0-待接单 1-已接单 2-待服务 3-服务中 4-已完成 5-已取消 6-纠纷处理中 7-拒单',
  `pay_status` tinyint NOT NULL DEFAULT 0 COMMENT '支付状态: 0-未支付 1-已支付 2-已退款',
  `pay_type` tinyint NULL DEFAULT NULL COMMENT '支付方式: 1-微信 2-支付宝',
  `pay_time` datetime NULL DEFAULT NULL COMMENT '支付时间',
  `is_emergency` tinyint NOT NULL DEFAULT 0 COMMENT '是否应急订单: 0-否 1-是',
  `emergency_desc` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '应急需求描述',
  `commission_rate` decimal(5, 4) NOT NULL DEFAULT 0.1000 COMMENT '佣金比例',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '订单备注',
  `cancel_reason` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '取消原因',
  `refuse_reason` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '拒单原因',
  `user_evaluation` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '用户评价',
  `evaluation_time` datetime NULL DEFAULT NULL COMMENT '评价时间',
  `service_quality_score` tinyint NULL DEFAULT NULL COMMENT '服务质量评分(1-5)',
  `service_attitude_score` tinyint NULL DEFAULT NULL COMMENT '服务态度评分(1-5)',
  `professional_score` tinyint NULL DEFAULT NULL COMMENT '专业程度评分(1-5)',
  `evaluation_image` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '服务照片(URL)',
  `checkin_time` datetime NULL DEFAULT NULL COMMENT '服务人员打卡时间',
  `checkin_latitude` decimal(10, 7) NULL DEFAULT NULL COMMENT '打卡纬度',
  `checkin_longitude` decimal(10, 7) NULL DEFAULT NULL COMMENT '打卡经度',
  `complete_time` datetime NULL DEFAULT NULL COMMENT '服务完成时间',
  `deleted` tinyint NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `order_no`(`order_no` ASC) USING BTREE,
  INDEX `idx_employer_id`(`employer_id` ASC) USING BTREE,
  INDEX `idx_worker_id`(`worker_id` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  INDEX `idx_created_time`(`created_time` ASC) USING BTREE,
  INDEX `idx_order_no`(`order_no` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 127 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '订单表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of orders
-- ----------------------------
INSERT INTO `orders` VALUES (101, 'RC20260412144435118784', 101, 11, 1, NULL, '广东省肇庆市端州区信安大道13号', '2026-04-12 00:00:00', 3.0, 80.00, 240.00, 4, 1, 1, '2026-04-12 14:44:35', 0, NULL, 0.1000, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-04-12 16:32:16', NULL, NULL, '2026-04-17 21:14:21', 0, '2026-04-12 14:44:35', '2026-04-17 21:14:21');
INSERT INTO `orders` VALUES (102, 'RC20260412144456741568', 101, 11, 1, NULL, '广东省肇庆市端州区信安大道13号', '2026-04-16 00:00:00', 8.0, 80.00, 640.00, 4, 1, 1, '2026-04-12 14:44:57', 0, NULL, 0.1000, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-04-12 14:54:27', NULL, NULL, '2026-04-12 20:38:23', 0, '2025-12-12 14:44:57', '2026-04-20 14:45:34');
INSERT INTO `orders` VALUES (103, 'RC20260412144528498560', 101, 11, 1, NULL, '广东省肇庆市端州区信安大道13号', '2026-04-23 00:00:00', 2.0, 80.00, 160.00, 4, 1, 1, '2025-12-12 14:45:28', 0, NULL, 0.1000, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-12-12 14:54:29', NULL, NULL, '2025-12-12 16:08:22', 0, '2026-04-12 14:45:28', '2026-04-20 14:45:21');
INSERT INTO `orders` VALUES (104, 'RC20260412144605261888', 101, 11, 1, NULL, '广东省肇庆市端州区信安大道13号', '2026-04-30 00:00:00', 2.0, 80.00, 160.00, 4, 1, 1, '2026-04-12 14:46:06', 0, NULL, 0.1000, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-04-12 14:54:31', NULL, NULL, '2026-04-12 17:57:49', 0, '2026-04-12 14:46:06', '2026-04-12 17:57:49');
INSERT INTO `orders` VALUES (106, 'RC20260412162603650688', 101, 11, 1, NULL, '广东省肇庆市端州区信安大道13号', '2026-04-18 09:00:00', 2.0, 80.00, 160.00, 4, 1, 1, '2026-04-12 16:26:04', 0, NULL, 0.1000, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-04-12 16:58:52', NULL, NULL, '2026-04-12 17:19:02', 0, '2026-04-12 16:26:04', '2026-04-12 17:19:02');
INSERT INTO `orders` VALUES (107, 'RC20260412172455502720', 101, 19, 5, NULL, '广东省肇庆市端州区信安大道13号', '2026-04-25 00:00:00', 4.0, 150.00, 600.00, 4, 1, 1, '2026-04-12 17:24:56', 0, NULL, 0.1000, '', NULL, NULL, '', '2026-04-12 19:41:06', 5, 4, 4, NULL, '2026-04-12 17:27:15', NULL, NULL, '2026-04-12 17:27:27', 0, '2026-04-12 17:24:56', '2026-04-12 19:41:06');
INSERT INTO `orders` VALUES (108, 'RC20260417210709638144', 101, 11, 1, NULL, '广东省肇庆市端州区信安大道13号', '2026-04-19 00:00:00', 2.0, 80.00, 160.00, 4, 1, 1, '2026-04-17 21:07:10', 0, NULL, 0.1000, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-04-17 21:25:14', NULL, NULL, '2026-04-17 21:25:17', 0, '2026-04-17 21:07:10', '2026-04-17 21:25:17');
INSERT INTO `orders` VALUES (109, 'RC20260417213349967872', 101, 11, 1, NULL, '广东省肇庆市端州区信安大道13号', '2026-04-17 00:00:00', 2.0, 80.00, 160.00, 4, 1, 1, '2026-04-17 21:33:50', 0, NULL, 0.1000, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-04-17 21:36:35', NULL, NULL, '2026-04-17 21:36:41', 0, '2026-04-17 21:33:50', '2026-04-17 21:36:41');
INSERT INTO `orders` VALUES (110, 'RC20260417213412953472', 101, 11, 1, NULL, '广东省肇庆市端州区信安大道13号', '2026-04-24 00:00:00', 4.0, 80.00, 320.00, 4, 1, 1, '2026-04-17 21:34:13', 0, NULL, 0.1000, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-04-17 21:36:26', NULL, NULL, '2026-04-18 16:34:49', 0, '2026-04-17 21:34:13', '2026-04-18 16:34:49');
INSERT INTO `orders` VALUES (111, 'RC20260417213444646592', 101, 11, 1, NULL, '广东省肇庆市端州区信安大道13号', '2026-04-25 00:00:00', 8.0, 80.00, 640.00, 4, 1, 1, '2026-04-17 21:34:44', 0, NULL, 0.1000, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-04-18 18:48:28', NULL, NULL, '2026-04-18 18:48:39', 0, '2026-04-17 21:34:44', '2026-04-18 18:48:39');
INSERT INTO `orders` VALUES (112, 'RC20260417213511257856', 101, 11, 1, NULL, '广东省肇庆市端州区信安大道13号', '2026-04-19 00:00:00', 3.0, 80.00, 240.00, 4, 1, 1, '2026-04-17 21:35:12', 0, NULL, 0.1000, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-04-19 12:28:29', NULL, NULL, '2026-04-19 12:32:40', 0, '2026-04-17 21:35:12', '2026-04-19 12:32:40');
INSERT INTO `orders` VALUES (113, 'RC20260419122715708288', 101, 11, 1, NULL, '广东省肇庆市端州区信安大道13号', '2026-04-23 19:00:00', 2.0, 30.00, 60.00, 4, 1, 1, '2026-04-19 12:27:16', 0, NULL, 0.1000, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-04-23 20:49:35', NULL, NULL, '2026-04-24 11:23:05', 0, '2026-04-19 12:27:16', '2026-04-24 11:23:05');
INSERT INTO `orders` VALUES (114, 'RC20260419204736897984', 101, 20, 64, NULL, '广东省肇庆市端州区信安大道13号', '2026-04-23 14:00:00', 2.0, 200.00, 400.00, 5, 1, 1, '2026-04-19 20:47:37', 0, NULL, 0.1000, '', 'ok', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, '2026-04-19 20:47:37', '2026-04-22 11:43:01');
INSERT INTO `orders` VALUES (115, 'RC20260423204652774528', 101, 11, 2, NULL, '广东省肇庆市端州区信安大道13号', '2026-04-24 14:00:00', 2.0, 50.00, 100.00, 4, 1, 1, '2026-04-23 20:46:53', 0, NULL, 0.1000, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-04-23 20:49:23', NULL, NULL, '2026-04-23 20:49:44', 0, '2026-04-23 20:46:53', '2026-04-23 20:49:44');
INSERT INTO `orders` VALUES (116, 'RC20260424142736614400', 101, 16, 5, NULL, '广东省肇庆市端州区信安大道13号', '2026-04-25 00:00:00', 2.0, 150.00, 300.00, 0, 1, 1, '2026-04-24 14:27:37', 0, NULL, 0.1000, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2026-04-24 14:27:36', '2026-04-24 14:27:37');
INSERT INTO `orders` VALUES (117, 'RC20260424153628229760', 102, 11, 1, NULL, '广东省肇庆市鼎湖区莲花镇14号', '2026-04-25 00:00:00', 2.0, 80.00, 160.00, 0, 1, 1, '2026-04-24 15:36:29', 0, NULL, 0.1000, '', NULL, '临时有事', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2026-04-24 15:36:29', '2026-04-24 15:40:32');
INSERT INTO `orders` VALUES (118, 'RC20260424153729937728', 102, 11, 1, NULL, '广东省肇庆市鼎湖区莲花镇14号', '2026-04-25 00:00:00', 4.0, 80.00, 320.00, 1, 1, 1, '2026-04-24 15:37:30', 0, NULL, 0.1000, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2026-04-24 15:37:30', '2026-04-24 15:51:02');
INSERT INTO `orders` VALUES (119, 'RC20260424153801399296', 102, 11, 2, NULL, '广东省肇庆市鼎湖区莲花镇14号', '2026-04-27 00:00:00', 4.0, 150.00, 600.00, 3, 1, 1, '2026-04-24 15:38:02', 0, NULL, 0.1000, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-04-24 15:54:07', NULL, NULL, NULL, 0, '2026-04-24 15:38:02', '2026-04-24 15:54:07');
INSERT INTO `orders` VALUES (120, 'RC20260424153830932352', 102, 11, 11, NULL, '广东省肇庆市鼎湖区莲花镇14号', '2026-04-26 00:00:00', 5.0, 100.00, 500.00, 4, 1, 1, '2026-04-24 15:38:31', 0, NULL, 0.1000, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-04-24 15:42:41', NULL, NULL, '2026-04-24 15:42:46', 0, '2026-04-24 15:38:31', '2026-04-24 15:42:46');
INSERT INTO `orders` VALUES (121, 'RC20260424162222980480', 102, 11, 1, NULL, '广东省肇庆市鼎湖区莲花镇14号', '2026-04-25 00:00:00', 3.0, 50.00, 150.00, 4, 1, 1, '2026-04-24 16:22:22', 0, NULL, 0.1000, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-04-24 16:22:57', NULL, NULL, '2026-04-24 16:23:02', 0, '2026-04-24 16:22:22', '2026-04-24 16:23:02');
INSERT INTO `orders` VALUES (122, 'RC20260424224816941568', 103, 12, 8, NULL, '广东省肇庆市高要区白土镇15号', '2026-04-24 00:00:00', 3.0, 40.00, 120.00, 4, 1, 1, '2026-04-24 22:48:17', 0, NULL, 0.1000, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-04-24 22:53:15', NULL, NULL, '2026-04-24 22:53:28', 0, '2026-04-24 22:48:17', '2026-04-24 22:53:28');
INSERT INTO `orders` VALUES (123, 'RC20260424225723690304', 103, 12, 8, NULL, '广东省肇庆市高要区白土镇15号', '2026-04-25 00:00:00', 3.0, 50.00, 150.00, 4, 1, 1, '2026-04-24 22:57:24', 0, NULL, 0.1000, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-04-24 22:57:51', NULL, NULL, '2026-04-24 22:57:55', 0, '2026-04-24 22:57:24', '2026-04-24 22:57:55');
INSERT INTO `orders` VALUES (124, 'RC20260424233409348352', 103, 12, 8, NULL, '广东省肇庆市高要区白土镇15号', '2026-04-24 00:00:00', 2.0, 60.00, 120.00, 4, 1, 1, '2026-04-24 23:34:09', 0, NULL, 0.1000, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-04-24 23:34:35', NULL, NULL, '2026-04-24 23:34:45', 0, '2026-04-24 23:34:09', '2026-04-24 23:34:45');
INSERT INTO `orders` VALUES (125, 'RC20260425001541587904', 103, 12, 8, NULL, '广东省肇庆市高要区白土镇15号', '2026-04-25 00:00:00', 2.0, 60.00, 120.00, 4, 1, 1, '2026-04-25 00:15:41', 0, NULL, 0.1000, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-04-25 00:16:26', NULL, NULL, '2026-04-25 00:16:29', 0, '2026-04-25 00:15:41', '2026-04-25 00:16:29');
INSERT INTO `orders` VALUES (126, 'RC20260425091433207168', 103, 11, 1, NULL, '广东省肇庆市高要区白土镇15号', '2026-04-25 00:00:00', 3.0, 50.00, 150.00, 0, 1, 1, '2026-04-25 09:14:34', 0, NULL, 0.1000, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2026-04-25 09:14:34', '2026-04-25 09:14:34');

-- ----------------------------
-- Table structure for review
-- ----------------------------
DROP TABLE IF EXISTS `review`;
CREATE TABLE `review`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `order_id` bigint NOT NULL COMMENT '订单ID',
  `employer_id` bigint NOT NULL COMMENT '雇主ID',
  `worker_id` bigint NOT NULL COMMENT '服务人员ID',
  `score_overall` tinyint NOT NULL COMMENT '总体评分(1-5)',
  `score_timeliness` tinyint NOT NULL COMMENT '服务及时性(1-5)',
  `score_professionalism` tinyint NOT NULL COMMENT '专业度(1-5)',
  `score_communication` tinyint NOT NULL COMMENT '沟通顺畅度(1-5)',
  `score_tool` tinyint NOT NULL COMMENT '工具准备完整性(1-5)',
  `content` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '文字评价内容',
  `deleted` tinyint NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `order_id`(`order_id` ASC) USING BTREE,
  INDEX `idx_order_id`(`order_id` ASC) USING BTREE,
  INDEX `idx_worker_id`(`worker_id` ASC) USING BTREE,
  INDEX `idx_employer_id`(`employer_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 30 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '评价表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of review
-- ----------------------------
INSERT INTO `review` VALUES (16, 107, 101, 19, 5, 4, 4, 5, 5, '012', 0, '2026-04-12 19:41:06', '2026-04-12 21:57:01');
INSERT INTO `review` VALUES (17, 106, 101, 11, 1, 1, 1, 5, 5, '', 0, '2026-04-12 20:37:36', '2026-04-12 20:37:36');
INSERT INTO `review` VALUES (18, 104, 101, 11, 5, 5, 4, 5, 5, '00', 0, '2026-04-12 21:31:58', '2026-04-18 18:15:59');
INSERT INTO `review` VALUES (19, 109, 101, 11, 5, 4, 4, 5, 5, '很棒', 0, '2026-04-18 16:18:00', '2026-04-18 18:44:05');
INSERT INTO `review` VALUES (20, 108, 101, 11, 5, 4, 4, 5, 5, '很棒', 0, '2026-04-18 16:18:18', '2026-04-18 16:18:36');
INSERT INTO `review` VALUES (21, 110, 101, 11, 5, 4, 5, 5, 5, '赵阿姨工作很认真，打扫很细致', 0, '2026-04-18 16:35:00', '2026-04-18 18:48:24');
INSERT INTO `review` VALUES (22, 113, 101, 11, 5, 5, 4, 5, 5, '111', 0, '2026-04-19 12:31:59', '2026-04-19 12:35:39');
INSERT INTO `review` VALUES (23, 112, 101, 11, 4, 4, 4, 5, 5, '222', 0, '2026-04-19 12:32:50', '2026-04-19 12:32:50');
INSERT INTO `review` VALUES (24, 115, 101, 11, 5, 5, 5, 5, 5, '服务很好', 0, '2026-04-23 20:50:39', '2026-04-23 20:50:59');
INSERT INTO `review` VALUES (25, 121, 102, 11, 5, 4, 4, 5, 5, '', 0, '2026-04-24 16:23:08', '2026-04-24 16:23:08');
INSERT INTO `review` VALUES (26, 122, 103, 12, 5, 5, 5, 5, 5, '很好', 0, '2026-04-24 22:49:18', '2026-04-24 22:49:18');
INSERT INTO `review` VALUES (27, 123, 103, 12, 5, 4, 4, 5, 5, '美味', 0, '2026-04-24 22:58:08', '2026-04-24 22:58:08');
INSERT INTO `review` VALUES (28, 124, 103, 12, 5, 5, 4, 5, 5, '很好', 0, '2026-04-24 23:35:01', '2026-04-24 23:35:01');
INSERT INTO `review` VALUES (29, 125, 103, 12, 5, 5, 5, 5, 5, '健康美味', 0, '2026-04-25 00:16:39', '2026-04-25 00:16:55');

-- ----------------------------
-- Table structure for review_image
-- ----------------------------
DROP TABLE IF EXISTS `review_image`;
CREATE TABLE `review_image`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `review_id` bigint NOT NULL COMMENT '评价ID',
  `image_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '图片URL',
  `deleted` tinyint NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_review_id`(`review_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 38 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '评价图片表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of review_image
-- ----------------------------
INSERT INTO `review_image` VALUES (16, 16, '/files/review/2026/04/12/b55dd463-bb6e-4459-bb24-bce08f9a4e63.png', 1, '2026-04-12 19:41:06');
INSERT INTO `review_image` VALUES (17, 16, '/files/review/2026/04/12/f8145fd1-7760-420c-88d2-d91239edac5c.png', 1, '2026-04-12 20:35:55');
INSERT INTO `review_image` VALUES (18, 17, '/files/review/2026/04/12/d6c22cd7-f176-4c1a-b1aa-ea83c9a91e15.png', 0, '2026-04-12 20:37:36');
INSERT INTO `review_image` VALUES (19, 16, '/files/review/2026/04/12/475fa51d-9c35-4aa7-bf98-6d04c4eb51ab.png', 1, '2026-04-12 20:56:42');
INSERT INTO `review_image` VALUES (20, 18, '/files/review/2026/04/12/b459ac0a-2b4f-40ba-8732-b84c7c15e655.png', 1, '2026-04-12 21:31:58');
INSERT INTO `review_image` VALUES (21, 21, '/files/review/2026/04/18/00c5c6ac-0a12-48f5-8d96-c7cad3fea04c.png', 1, '2026-04-18 17:07:44');
INSERT INTO `review_image` VALUES (22, 21, '/files/review/2026/04/18/7217f094-2ac2-4cdf-a324-1d1878f304e6.png', 1, '2026-04-18 18:15:00');
INSERT INTO `review_image` VALUES (23, 21, '/files/review/2026/04/18/0de36b6d-c930-4b06-84bf-dac3b6fec902.png', 1, '2026-04-18 18:15:00');
INSERT INTO `review_image` VALUES (24, 21, '/files/review/2026/04/18/76574286-cd5d-4e07-b53d-40aec398544d.png', 1, '2026-04-18 18:15:00');
INSERT INTO `review_image` VALUES (25, 18, '/files/review/2026/04/18/1ee646b4-c56b-49fe-b7d5-0353725c7624.png', 0, '2026-04-18 18:15:59');
INSERT INTO `review_image` VALUES (26, 21, '/files/review/2026/04/18/c024fcf6-a8dd-4223-9801-6ad132b2e7ba.png', 1, '2026-04-18 18:16:48');
INSERT INTO `review_image` VALUES (27, 21, '/files/review/2026/04/18/7bc64639-e57a-4f2d-a29c-4de272b67ae8.png', 1, '2026-04-18 18:16:48');
INSERT INTO `review_image` VALUES (28, 21, '/files/review/2026/04/18/12ab006a-556b-42bd-9217-c1a9ab605fb4.png', 0, '2026-04-18 18:19:39');
INSERT INTO `review_image` VALUES (29, 21, '/files/review/2026/04/18/0fbbce87-9fce-4c8b-88f6-7fb5a102dc24.png', 0, '2026-04-18 18:19:39');
INSERT INTO `review_image` VALUES (30, 22, '/files/review/2026/04/19/fc3cecbe-0043-4647-b5ce-b34f52780d5a.png', 0, '2026-04-19 12:31:59');
INSERT INTO `review_image` VALUES (31, 23, '/files/review/2026/04/19/d72e9dda-6556-47df-8fd2-ecc962ef7dd7.png', 0, '2026-04-19 12:32:50');
INSERT INTO `review_image` VALUES (32, 24, '/files/review/2026/04/23/b9816e04-8b31-4925-aebc-19481b10a786.png', 0, '2026-04-23 20:50:39');
INSERT INTO `review_image` VALUES (33, 26, '/files/review/2026/04/24/68249f6a-6e97-467e-baa4-27458f7458ac.png', 0, '2026-04-24 22:49:18');
INSERT INTO `review_image` VALUES (34, 27, '/files/review/2026/04/24/aefa2763-fb9a-4d64-bec4-832bc88f0040.png', 0, '2026-04-24 22:58:08');
INSERT INTO `review_image` VALUES (35, 28, '/files/review/2026/04/24/a5abe95a-77af-4186-927b-a16a4ab065e5.png', 0, '2026-04-24 23:35:01');
INSERT INTO `review_image` VALUES (36, 29, '/files/review/2026/04/25/7e2ef608-fdf6-44b0-82f9-d41b6e6ff057.webp', 0, '2026-04-25 00:16:55');
INSERT INTO `review_image` VALUES (37, 29, '/files/review/2026/04/25/798958af-c94e-455e-9027-31015894c742.webp', 0, '2026-04-25 00:16:55');

-- ----------------------------
-- Table structure for service_contract
-- ----------------------------
DROP TABLE IF EXISTS `service_contract`;
CREATE TABLE `service_contract`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `contract_no` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '合同编号',
  `order_id` bigint NOT NULL COMMENT '订单ID',
  `order_no` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '订单编号',
  `employer_id` bigint NULL DEFAULT NULL COMMENT '雇主ID',
  `employer_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '雇主姓名',
  `employer_phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '雇主电话',
  `worker_id` bigint NULL DEFAULT NULL COMMENT '服务人员ID',
  `worker_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '服务人员姓名',
  `worker_phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '服务人员电话',
  `worker_cert_no` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '服务人员证书编号',
  `service_type_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '服务类型名称',
  `service_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '服务内容',
  `service_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '服务地址',
  `service_time` datetime NULL DEFAULT NULL COMMENT '服务时间',
  `service_hours` decimal(10, 2) NULL DEFAULT NULL COMMENT '服务时长',
  `unit_price` decimal(10, 2) NULL DEFAULT NULL COMMENT '服务单价',
  `total_amount` decimal(10, 2) NULL DEFAULT NULL COMMENT '合同总金额',
  `commission_rate` decimal(5, 4) NULL DEFAULT NULL COMMENT '佣金比例',
  `status` int NULL DEFAULT 0 COMMENT '合同状态',
  `effective_time` datetime NULL DEFAULT NULL COMMENT '生效时间',
  `completion_time` datetime NULL DEFAULT NULL COMMENT '完成时间',
  `attachment_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '附件',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  `deleted` int NULL DEFAULT 0 COMMENT '逻辑删除',
  `created_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_contract_no`(`contract_no` ASC) USING BTREE,
  INDEX `idx_order_id`(`order_id` ASC) USING BTREE,
  INDEX `idx_employer_id`(`employer_id` ASC) USING BTREE,
  INDEX `idx_worker_id`(`worker_id` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 41 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '家政服务合同表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of service_contract
-- ----------------------------
INSERT INTO `service_contract` VALUES (15, 'RC20260412144435200464', 101, 'RC20260412144435118784', 101, '何一', '13800138101', 110, '赵阿姨', '13800138011', 'ZJ20210011', '日常保洁', '根据甲方需求，乙方提供专业的家政服务，包括但不限于：\n1. 日常保洁服务\n2. 按照行业标准完成约定服务项目\n3. 使用专业工具和设备\n4. 保证服务质量和安全\n5. 遵守职业道德和客户隐私\n', '广东省肇庆市端州区信安大道13号', '2026-04-12 00:00:00', 3.00, 80.00, 240.00, 0.1000, 2, NULL, '2026-04-17 21:14:22', NULL, '', 0, '2026-04-12 14:44:35', '2026-04-17 21:14:22');
INSERT INTO `service_contract` VALUES (16, 'RC20260412144456743809', 102, 'RC20260412144456741568', 101, '何一', '13800138101', 110, '赵阿姨', '13800138011', 'ZJ20210011', '日常保洁', '根据甲方需求，乙方提供专业的家政服务，包括但不限于：\n1. 日常保洁服务\n2. 按照行业标准完成约定服务项目\n3. 使用专业工具和设备\n4. 保证服务质量和安全\n5. 遵守职业道德和客户隐私\n', '广东省肇庆市端州区信安大道13号', '2026-04-16 00:00:00', 8.00, 80.00, 640.00, 0.1000, 2, NULL, '2026-04-12 20:38:25', NULL, '', 0, '2026-04-12 14:44:57', '2026-04-12 20:38:25');
INSERT INTO `service_contract` VALUES (17, 'RC20260412144528980075', 103, 'RC20260412144528498560', 101, '何一', '13800138101', 110, '赵阿姨', '13800138011', 'ZJ20210011', '日常保洁', '根据甲方需求，乙方提供专业的家政服务，包括但不限于：\n1. 日常保洁服务\n2. 按照行业标准完成约定服务项目\n3. 使用专业工具和设备\n4. 保证服务质量和安全\n5. 遵守职业道德和客户隐私\n', '广东省肇庆市端州区信安大道13号', '2026-04-23 00:00:00', 2.00, 80.00, 160.00, 0.1000, 2, NULL, '2026-04-12 16:08:23', NULL, '', 0, '2026-04-12 14:45:28', '2026-04-12 16:08:23');
INSERT INTO `service_contract` VALUES (18, 'RC20260412144605278755', 104, 'RC20260412144605261888', 101, '何一', '13800138101', 110, '赵阿姨', '13800138011', 'ZJ20210011', '日常保洁', '根据甲方需求，乙方提供专业的家政服务，包括但不限于：\n1. 日常保洁服务\n2. 按照行业标准完成约定服务项目\n3. 使用专业工具和设备\n4. 保证服务质量和安全\n5. 遵守职业道德和客户隐私\n', '广东省肇庆市端州区信安大道13号', '2026-04-30 00:00:00', 2.00, 80.00, 160.00, 0.1000, 2, NULL, '2026-04-12 17:57:52', NULL, '', 0, '2026-04-12 14:46:06', '2026-04-12 17:57:52');
INSERT INTO `service_contract` VALUES (19, 'RC20260412144635122069', 105, 'RC20260412144635710336', 101, '何一', '13800138101', 190, '李工', '13800138019', 'ZJ20210019', '空调维修', '根据甲方需求，乙方提供专业的家政服务，包括但不限于：\n1. 空调维修服务\n2. 按照行业标准完成约定服务项目\n3. 使用专业工具和设备\n4. 保证服务质量和安全\n5. 遵守职业道德和客户隐私\n', '广东省肇庆市端州区信安大道13号', '2026-05-02 00:00:00', 2.00, 150.00, 300.00, 0.1000, 3, NULL, NULL, NULL, '', 1, '2026-04-12 14:46:36', '2026-04-12 17:18:11');
INSERT INTO `service_contract` VALUES (20, 'RC20260412162603562058', 106, 'RC20260412162603650688', 101, '何一', '13800138101', 110, '赵阿姨', '13800138011', 'ZJ20210011', '日常保洁', '根据甲方需求，乙方提供专业的家政服务，包括但不限于：\n1. 日常保洁服务\n2. 按照行业标准完成约定服务项目\n3. 使用专业工具和设备\n4. 保证服务质量和安全\n5. 遵守职业道德和客户隐私\n', '广东省肇庆市端州区信安大道13号', '2026-04-17 00:00:00', 2.00, 80.00, 160.00, 0.1000, 2, '2026-04-12 16:58:53', '2026-04-12 17:19:03', NULL, '', 0, '2026-04-12 16:26:04', '2026-04-12 17:19:03');
INSERT INTO `service_contract` VALUES (21, 'RC20260412172455125830', 107, 'RC20260412172455502720', 101, '何一', '13800138101', 190, '李工', '13800138019', 'ZJ20210019', '空调维修', '根据甲方需求，乙方提供专业的家政服务，包括但不限于：\n1. 空调维修服务\n2. 按照行业标准完成约定服务项目\n3. 使用专业工具和设备\n4. 保证服务质量和安全\n5. 遵守职业道德和客户隐私\n', '广东省肇庆市端州区信安大道13号', '2026-04-25 00:00:00', 4.00, 150.00, 600.00, 0.1000, 2, NULL, '2026-04-12 17:27:27', NULL, '', 0, '2026-04-12 17:24:56', '2026-04-12 17:27:27');
INSERT INTO `service_contract` VALUES (22, 'RC20260417210710871470', 108, 'RC20260417210709638144', 101, '何一', '13800138101', 110, '赵阿姨', '13800138011', 'ZJ20210011', '日常保洁', '根据甲方需求，乙方提供专业的家政服务，包括但不限于：\n1. 日常保洁服务\n2. 按照行业标准完成约定服务项目\n3. 使用专业工具和设备\n4. 保证服务质量和安全\n5. 遵守职业道德和客户隐私\n', '广东省肇庆市端州区信安大道13号', '2026-04-19 00:00:00', 2.00, 80.00, 160.00, 0.1000, 2, NULL, '2026-04-17 21:25:17', NULL, '', 0, '2026-04-17 21:07:10', '2026-04-17 21:25:17');
INSERT INTO `service_contract` VALUES (23, 'RC20260417213349824573', 109, 'RC20260417213349967872', 101, '何一', '13800138101', 110, '赵阿姨', '13800138011', 'ZJ20210011', '日常保洁', '根据甲方需求，乙方提供专业的家政服务，包括但不限于：\n1. 日常保洁服务\n2. 按照行业标准完成约定服务项目\n3. 使用专业工具和设备\n4. 保证服务质量和安全\n5. 遵守职业道德和客户隐私\n', '广东省肇庆市端州区信安大道13号', '2026-04-17 00:00:00', 2.00, 80.00, 160.00, 0.1000, 2, NULL, '2026-04-17 21:36:41', NULL, '', 0, '2026-04-17 21:33:50', '2026-04-17 21:36:41');
INSERT INTO `service_contract` VALUES (24, 'RC20260417213412695397', 110, 'RC20260417213412953472', 101, '何一', '13800138101', 110, '赵阿姨', '13800138011', 'ZJ20210011', '日常保洁', '根据甲方需求，乙方提供专业的家政服务，包括但不限于：\n1. 日常保洁服务\n2. 按照行业标准完成约定服务项目\n3. 使用专业工具和设备\n4. 保证服务质量和安全\n5. 遵守职业道德和客户隐私\n', '广东省肇庆市端州区信安大道13号', '2026-04-24 00:00:00', 4.00, 80.00, 320.00, 0.1000, 2, NULL, '2026-04-18 16:34:50', NULL, '', 0, '2026-04-17 21:34:13', '2026-04-18 16:34:50');
INSERT INTO `service_contract` VALUES (25, 'RC20260417213444457243', 111, 'RC20260417213444646592', 101, '何一', '13800138101', 110, '赵阿姨', '13800138011', 'ZJ20210011', '日常保洁', '根据甲方需求，乙方提供专业的家政服务，包括但不限于：\n1. 日常保洁服务\n2. 按照行业标准完成约定服务项目\n3. 使用专业工具和设备\n4. 保证服务质量和安全\n5. 遵守职业道德和客户隐私\n', '广东省肇庆市端州区信安大道13号', '2026-04-25 00:00:00', 8.00, 80.00, 640.00, 0.1000, 2, '2026-04-18 18:48:29', '2026-04-18 18:48:40', NULL, '', 0, '2026-04-17 21:34:44', '2026-04-18 18:48:40');
INSERT INTO `service_contract` VALUES (26, 'RC20260417213511756935', 112, 'RC20260417213511257856', 101, '何一', '13800138101', 110, '赵阿姨', '13800138011', 'ZJ20210011', '日常保洁', '根据甲方需求，乙方提供专业的家政服务，包括但不限于：\n1. 日常保洁服务\n2. 按照行业标准完成约定服务项目\n3. 使用专业工具和设备\n4. 保证服务质量和安全\n5. 遵守职业道德和客户隐私\n', '广东省肇庆市端州区信安大道13号', '2026-04-19 00:00:00', 3.00, 80.00, 240.00, 0.1000, 2, '2026-04-19 12:28:30', '2026-04-19 12:32:40', NULL, '', 0, '2026-04-17 21:35:12', '2026-04-19 12:32:40');
INSERT INTO `service_contract` VALUES (27, 'RC20260419122715820781', 113, 'RC20260419122715708288', 101, '何一', '13800138101', 11, '赵阿姨', '13800138011', 'ZJ20210011', '日常保洁', '根据甲方需求，乙方提供专业的家政服务，包括但不限于：\n1. 日常保洁服务\n2. 按照行业标准完成约定服务项目\n3. 使用专业工具和设备\n4. 保证服务质量和安全\n5. 遵守职业道德和客户隐私\n', '广东省肇庆市端州区信安大道13号', '2026-04-19 00:00:00', 2.00, 30.00, 60.00, 0.1000, 2, '2026-04-19 12:28:27', '2026-04-24 11:23:05', NULL, '', 0, '2026-04-19 12:27:16', '2026-04-24 11:23:05');
INSERT INTO `service_contract` VALUES (28, 'RC20260419204736448605', 114, 'RC20260419204736897984', 101, '何一', '13800138101', 20, '周工', '13800138020', 'ZJ20210020', '宠物美容', '根据甲方需求，乙方提供专业的家政服务，包括但不限于：\n1. 宠物美容服务\n2. 按照行业标准完成约定服务项目\n3. 使用专业工具和设备\n4. 保证服务质量和安全\n5. 遵守职业道德和客户隐私\n', '广东省肇庆市端州区信安大道13号', '2026-04-19 00:00:00', 2.00, 200.00, 400.00, 0.1000, 3, NULL, NULL, NULL, '', 1, '2026-04-19 20:47:37', '2026-04-22 11:43:01');
INSERT INTO `service_contract` VALUES (29, 'RC20260423204652169616', 115, 'RC20260423204652774528', 101, '何一', '13800138101', 11, '赵阿姨', '13912345678', 'ZJ20210011', '深度保洁', '根据甲方需求，乙方提供专业的家政服务，包括但不限于：\n1. 深度保洁服务\n2. 按照行业标准完成约定服务项目\n3. 使用专业工具和设备\n4. 保证服务质量和安全\n5. 遵守职业道德和客户隐私\n', '广东省肇庆市端州区信安大道13号', '2026-04-23 00:00:00', 2.00, 50.00, 100.00, 0.1000, 2, '2026-04-23 20:49:24', '2026-04-23 20:49:45', NULL, '', 0, '2026-04-23 20:46:53', '2026-04-23 20:49:45');
INSERT INTO `service_contract` VALUES (30, 'RC20260424142736688214', 116, 'RC20260424142736614400', 101, '何一', '13800138101', 16, '赵工', '13800138016', 'ZJ20210016', '空调维修', '根据甲方需求，乙方提供专业的家政服务，包括但不限于：\n1. 空调维修服务\n2. 按照行业标准完成约定服务项目\n3. 使用专业工具和设备\n4. 保证服务质量和安全\n5. 遵守职业道德和客户隐私\n', '广东省肇庆市端州区信安大道13号', '2026-04-25 00:00:00', 2.00, 150.00, 300.00, 0.1000, 0, NULL, NULL, NULL, '', 0, '2026-04-24 14:27:37', '2026-04-24 14:27:37');
INSERT INTO `service_contract` VALUES (31, 'RC20260424153628683166', 117, 'RC20260424153628229760', 102, '何小梅', '13800138102', 11, '赵阿姨', '13800138011', 'ZJ20210011', '日常保洁', '根据甲方需求，乙方提供专业的家政服务，包括但不限于：\n1. 日常保洁服务\n2. 按照行业标准完成约定服务项目\n3. 使用专业工具和设备\n4. 保证服务质量和安全\n5. 遵守职业道德和客户隐私\n', '广东省肇庆市鼎湖区莲花镇14号', '2026-04-25 00:00:00', 2.00, 80.00, 160.00, 0.1000, 0, NULL, NULL, NULL, '', 0, '2026-04-24 15:36:29', '2026-04-24 15:36:29');
INSERT INTO `service_contract` VALUES (32, 'RC20260424153729854564', 118, 'RC20260424153729937728', 102, '何小梅', '13800138102', 11, '赵阿姨', '13800138011', 'ZJ20210011', '日常保洁', '根据甲方需求，乙方提供专业的家政服务，包括但不限于：\n1. 日常保洁服务\n2. 按照行业标准完成约定服务项目\n3. 使用专业工具和设备\n4. 保证服务质量和安全\n5. 遵守职业道德和客户隐私\n', '广东省肇庆市鼎湖区莲花镇14号', '2026-04-25 00:00:00', 4.00, 80.00, 320.00, 0.1000, 0, NULL, NULL, NULL, '', 0, '2026-04-24 15:37:30', '2026-04-24 15:37:30');
INSERT INTO `service_contract` VALUES (33, 'RC20260424153801465943', 119, 'RC20260424153801399296', 102, '何小梅', '13800138102', 11, '赵阿姨', '13800138011', 'ZJ20210011', '深度保洁', '根据甲方需求，乙方提供专业的家政服务，包括但不限于：\n1. 深度保洁服务\n2. 按照行业标准完成约定服务项目\n3. 使用专业工具和设备\n4. 保证服务质量和安全\n5. 遵守职业道德和客户隐私\n', '广东省肇庆市鼎湖区莲花镇14号', '2026-04-27 00:00:00', 4.00, 150.00, 600.00, 0.1000, 1, '2026-04-24 15:54:08', NULL, NULL, '', 0, '2026-04-24 15:38:02', '2026-04-24 15:54:08');
INSERT INTO `service_contract` VALUES (34, 'RC20260424153830948770', 120, 'RC20260424153830932352', 102, '何小梅', '13800138102', 11, '赵阿姨', '13800138011', 'ZJ20210011', '擦窗服务', '根据甲方需求，乙方提供专业的家政服务，包括但不限于：\n1. 擦窗服务服务\n2. 按照行业标准完成约定服务项目\n3. 使用专业工具和设备\n4. 保证服务质量和安全\n5. 遵守职业道德和客户隐私\n', '广东省肇庆市鼎湖区莲花镇14号', '2026-04-26 00:00:00', 5.00, 100.00, 500.00, 0.1000, 2, '2026-04-24 15:42:43', '2026-04-24 15:42:48', NULL, '', 0, '2026-04-24 15:38:31', '2026-04-24 15:42:48');
INSERT INTO `service_contract` VALUES (35, 'RC20260424162222508824', 121, 'RC20260424162222980480', 102, '何小梅', '13800138102', 11, '赵阿姨', '13800138011', 'ZJ20210011', '日常保洁', '根据甲方需求，乙方提供专业的家政服务，包括但不限于：\n1. 日常保洁服务\n2. 按照行业标准完成约定服务项目\n3. 使用专业工具和设备\n4. 保证服务质量和安全\n5. 遵守职业道德和客户隐私\n', '广东省肇庆市鼎湖区莲花镇14号', '2026-04-25 00:00:00', 3.00, 50.00, 150.00, 0.1000, 2, '2026-04-24 16:22:58', '2026-04-24 16:23:03', NULL, '', 0, '2026-04-24 16:22:22', '2026-04-24 16:23:03');
INSERT INTO `service_contract` VALUES (36, 'RC20260424224816874915', 122, 'RC20260424224816941568', 103, '何三', '13800138103', 12, '钱阿姨', '13800138012', 'ZJ20210012', '日常烹饪', '根据甲方需求，乙方提供专业的家政服务，包括但不限于：\n1. 日常烹饪服务\n2. 按照行业标准完成约定服务项目\n3. 使用专业工具和设备\n4. 保证服务质量和安全\n5. 遵守职业道德和客户隐私\n', '广东省肇庆市高要区白土镇15号', '2026-04-24 00:00:00', 3.00, 40.00, 120.00, 0.1000, 2, '2026-04-24 22:48:45', '2026-04-24 22:53:28', NULL, '', 0, '2026-04-24 22:48:17', '2026-04-24 22:53:28');
INSERT INTO `service_contract` VALUES (37, 'RC20260424225723982687', 123, 'RC20260424225723690304', 103, '何三', '13800138103', 12, '钱阿姨', '13800138012', 'ZJ20210012', '日常烹饪', '根据甲方需求，乙方提供专业的家政服务，包括但不限于：\n1. 日常烹饪服务\n2. 按照行业标准完成约定服务项目\n3. 使用专业工具和设备\n4. 保证服务质量和安全\n5. 遵守职业道德和客户隐私\n', '广东省肇庆市高要区白土镇15号', '2026-04-25 00:00:00', 3.00, 50.00, 150.00, 0.1000, 2, '2026-04-24 22:57:52', '2026-04-24 22:57:56', NULL, '', 0, '2026-04-24 22:57:24', '2026-04-24 22:57:56');
INSERT INTO `service_contract` VALUES (38, 'RC20260424233409664333', 124, 'RC20260424233409348352', 103, '何三', '13800138103', 12, '钱阿姨', '13800138012', 'ZJ20210012', '日常烹饪', '根据甲方需求，乙方提供专业的家政服务，包括但不限于：\n1. 日常烹饪服务\n2. 按照行业标准完成约定服务项目\n3. 使用专业工具和设备\n4. 保证服务质量和安全\n5. 遵守职业道德和客户隐私\n', '广东省肇庆市高要区白土镇15号', '2026-04-24 00:00:00', 2.00, 60.00, 120.00, 0.1000, 2, NULL, '2026-04-24 23:34:46', NULL, '', 0, '2026-04-24 23:34:09', '2026-04-24 23:34:46');
INSERT INTO `service_contract` VALUES (39, 'RC20260425001541749964', 125, 'RC20260425001541587904', 103, '何三', '13800138103', 12, '钱阿姨', '13800138012', 'ZJ20210012', '日常烹饪', '根据甲方需求，乙方提供专业的家政服务，包括但不限于：\n1. 日常烹饪服务\n2. 按照行业标准完成约定服务项目\n3. 使用专业工具和设备\n4. 保证服务质量和安全\n5. 遵守职业道德和客户隐私\n', '广东省肇庆市高要区白土镇15号', '2026-04-25 00:00:00', 2.00, 60.00, 120.00, 0.1000, 2, '2026-04-25 00:16:28', '2026-04-25 00:16:31', NULL, '', 0, '2026-04-25 00:15:41', '2026-04-25 00:16:31');
INSERT INTO `service_contract` VALUES (40, 'RC20260425091433802335', 126, 'RC20260425091433207168', 103, '何三', '13800138103', 11, '赵阿姨', '13800138011', 'ZJ20210011', '日常保洁', '根据甲方需求，乙方提供专业的家政服务，包括但不限于：\n1. 日常保洁服务\n2. 按照行业标准完成约定服务项目\n3. 使用专业工具和设备\n4. 保证服务质量和安全\n5. 遵守职业道德和客户隐私\n', '广东省肇庆市高要区白土镇15号', '2026-04-25 00:00:00', 3.00, 50.00, 150.00, 0.1000, 0, NULL, NULL, NULL, '', 0, '2026-04-25 09:14:34', '2026-04-25 09:14:34');

-- ----------------------------
-- Table structure for service_progress
-- ----------------------------
DROP TABLE IF EXISTS `service_progress`;
CREATE TABLE `service_progress`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `order_id` bigint NOT NULL COMMENT '订单ID',
  `stage` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '服务阶段（如：已出发/已到达/清洁前/清洁中/清洁后）',
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '阶段说明',
  `deleted` tinyint NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_order_id`(`order_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 26 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '服务进度表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of service_progress
-- ----------------------------
INSERT INTO `service_progress` VALUES (1, 1, '已接单', '服务人员已接单，准备前往服务地点', 0, '2026-02-27 20:46:27');
INSERT INTO `service_progress` VALUES (2, 1, '已到达', '服务人员已到达服务地点', 0, '2026-02-27 20:46:27');
INSERT INTO `service_progress` VALUES (3, 1, '清洁前', '开始清洁前的准备工作', 0, '2026-02-27 20:46:27');
INSERT INTO `service_progress` VALUES (4, 1, '清洁中', '正在进行日常保洁工作', 0, '2026-02-27 20:46:27');
INSERT INTO `service_progress` VALUES (5, 1, '清洁后', '清洁工作已完成', 0, '2026-02-27 20:46:27');
INSERT INTO `service_progress` VALUES (6, 2, '已接单', '育儿嫂已接单，准备前往雇主家中', 0, '2026-02-27 20:46:27');
INSERT INTO `service_progress` VALUES (7, 2, '已到达', '育儿嫂已到达雇主家中', 0, '2026-02-27 20:46:27');
INSERT INTO `service_progress` VALUES (8, 2, '服务中', '正在照顾小孩', 0, '2026-02-27 20:46:27');
INSERT INTO `service_progress` VALUES (9, 2, '服务完成', '一天的育儿服务完成', 0, '2026-02-27 20:46:27');
INSERT INTO `service_progress` VALUES (10, 3, '已接单', '月嫂已接单，准备前往雇主家中', 0, '2026-02-27 20:46:27');
INSERT INTO `service_progress` VALUES (11, 3, '已到达', '月嫂已到达雇主家中', 0, '2026-02-27 20:46:27');
INSERT INTO `service_progress` VALUES (12, 3, '服务中', '正在进行产后护理和新生儿护理', 0, '2026-02-27 20:46:27');
INSERT INTO `service_progress` VALUES (13, 3, '服务完成', '月嫂服务完成', 0, '2026-02-27 20:46:27');
INSERT INTO `service_progress` VALUES (14, 4, '已接单', '维修师傅已接单，准备前往雇主家中', 0, '2026-02-27 20:46:27');
INSERT INTO `service_progress` VALUES (15, 4, '已到达', '维修师傅已到达，开始检查空调', 0, '2026-02-27 20:46:27');
INSERT INTO `service_progress` VALUES (16, 103, '服务中', '已开始提供服务', 0, '2026-04-12 14:54:39');
INSERT INTO `service_progress` VALUES (17, 104, '服务中', '已开始提供服务', 0, '2026-04-12 14:54:56');
INSERT INTO `service_progress` VALUES (18, 103, '服务中', '已开始提供服务', 0, '2026-04-12 14:55:01');
INSERT INTO `service_progress` VALUES (19, 104, '服务中', '已开始提供服务', 0, '2026-04-12 15:29:23');
INSERT INTO `service_progress` VALUES (20, 103, '服务中', '已开始提供服务', 0, '2026-04-12 15:29:25');
INSERT INTO `service_progress` VALUES (21, 102, '服务中', '已开始提供服务', 0, '2026-04-12 15:29:27');
INSERT INTO `service_progress` VALUES (22, 104, '服务中', '已开始提供服务', 0, '2026-04-12 15:43:16');
INSERT INTO `service_progress` VALUES (23, 104, '服务中', '已开始提供服务', 0, '2026-04-12 15:43:19');
INSERT INTO `service_progress` VALUES (24, 104, '服务中', '已开始提供服务', 0, '2026-04-12 15:51:32');
INSERT INTO `service_progress` VALUES (25, 104, '服务中', '已开始提供服务', 0, '2026-04-12 15:51:34');

-- ----------------------------
-- Table structure for service_progress_image
-- ----------------------------
DROP TABLE IF EXISTS `service_progress_image`;
CREATE TABLE `service_progress_image`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `progress_id` bigint NOT NULL COMMENT '服务进度ID',
  `order_id` bigint NOT NULL COMMENT '订单ID',
  `image_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '图片URL',
  `deleted` tinyint NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_progress_id`(`progress_id` ASC) USING BTREE,
  INDEX `idx_order_id`(`order_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 15 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '服务进度图片表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of service_progress_image
-- ----------------------------
INSERT INTO `service_progress_image` VALUES (1, 1, 1, '/files/service_progress/rc202401010001_1.jpg', 0, '2026-02-27 20:46:27');
INSERT INTO `service_progress_image` VALUES (2, 2, 1, '/files/service_progress/rc202401010001_2.jpg', 0, '2026-02-27 20:46:27');
INSERT INTO `service_progress_image` VALUES (3, 3, 1, '/files/service_progress/rc202401010001_3.jpg', 0, '2026-02-27 20:46:27');
INSERT INTO `service_progress_image` VALUES (4, 4, 1, '/files/service_progress/rc202401010001_4.jpg', 0, '2026-02-27 20:46:27');
INSERT INTO `service_progress_image` VALUES (5, 5, 1, '/files/service_progress/rc202401010001_5.jpg', 0, '2026-02-27 20:46:27');
INSERT INTO `service_progress_image` VALUES (6, 6, 2, '/files/service_progress/rc202401010002_1.jpg', 0, '2026-02-27 20:46:27');
INSERT INTO `service_progress_image` VALUES (7, 7, 2, '/files/service_progress/rc202401010002_2.jpg', 0, '2026-02-27 20:46:27');
INSERT INTO `service_progress_image` VALUES (8, 8, 2, '/files/service_progress/rc202401010002_3.jpg', 0, '2026-02-27 20:46:27');
INSERT INTO `service_progress_image` VALUES (9, 9, 2, '/files/service_progress/rc202401010002_4.jpg', 0, '2026-02-27 20:46:27');
INSERT INTO `service_progress_image` VALUES (10, 10, 3, '/files/service_progress/rc202401010003_1.jpg', 0, '2026-02-27 20:46:27');
INSERT INTO `service_progress_image` VALUES (11, 11, 3, '/files/service_progress/rc202401010003_2.jpg', 0, '2026-02-27 20:46:27');
INSERT INTO `service_progress_image` VALUES (12, 12, 3, '/files/service_progress/rc202401010003_3.jpg', 0, '2026-02-27 20:46:27');
INSERT INTO `service_progress_image` VALUES (13, 13, 3, '/files/service_progress/rc202401010003_4.jpg', 0, '2026-02-27 20:46:27');
INSERT INTO `service_progress_image` VALUES (14, 14, 4, '/files/service_progress/rc202401010004_1.jpg', 0, '2026-02-27 20:46:27');

-- ----------------------------
-- Table structure for service_type
-- ----------------------------
DROP TABLE IF EXISTS `service_type`;
CREATE TABLE `service_type`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '服务类型名称',
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '服务描述',
  `min_price` decimal(10, 2) NULL DEFAULT NULL COMMENT '参考最低价格',
  `max_price` decimal(10, 2) NULL DEFAULT NULL COMMENT '参考最高价格',
  `price_unit` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '价格单位：小时/单次/周/月等',
  `icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '服务图标URL',
  `sort` int NOT NULL DEFAULT 0 COMMENT '排序值',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '状态: 0-禁用 1-启用',
  `deleted` tinyint NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 115 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '服务类型表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of service_type
-- ----------------------------
INSERT INTO `service_type` VALUES (1, '日常保洁', '家庭日常清洁服务，包括地面、家具、厨卫清洁', 50.00, 150.00, '小时', NULL, 1, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:45:56');
INSERT INTO `service_type` VALUES (2, '深度保洁', '全屋深度清洁，包括死角、顽固污渍处理', 100.00, 300.00, '小时', NULL, 2, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:45:56');
INSERT INTO `service_type` VALUES (3, '育儿嫂', '专业婴幼儿照护服务，包括喂养、护理、早教', 200.00, 500.00, '月', NULL, 3, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:45:56');
INSERT INTO `service_type` VALUES (4, '月嫂服务', '产后母婴护理，包括产妇护理、新生儿照护', 300.00, 800.00, '月', NULL, 4, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:45:56');
INSERT INTO `service_type` VALUES (5, '空调维修', '空调故障检测与维修服务', 80.00, 500.00, '次', NULL, 5, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (6, '空调清洗', '空调内外机深度清洗消毒', 60.00, 200.00, '次', NULL, 6, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (7, '居民搬家', '家庭住宅搬家服务，含打包搬运', 200.00, 1000.00, '次', NULL, 7, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (8, '日常烹饪', '家常菜肴制作，营养搭配', 80.00, 200.00, '小时', NULL, 8, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:45:56');
INSERT INTO `service_type` VALUES (9, '养老护理', '老年人日常生活照护服务', 150.00, 400.00, '月', NULL, 9, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:45:56');
INSERT INTO `service_type` VALUES (10, '马桶疏通', '马桶堵塞疏通服务', 50.00, 200.00, '次', NULL, 10, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (11, '擦窗服务', '窗户内外玻璃清洁', 60.00, 180.00, '小时', NULL, 11, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:45:56');
INSERT INTO `service_type` VALUES (12, '全屋保洁套餐', '全屋深度保洁一站式服务', 200.00, 600.00, '次', NULL, 12, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (13, '厨房清洁', '厨房油污深度清洁', 80.00, 250.00, '小时', NULL, 13, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:45:56');
INSERT INTO `service_type` VALUES (14, '卫生间清洁', '卫生间深度清洁消毒', 60.00, 200.00, '小时', NULL, 14, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:45:56');
INSERT INTO `service_type` VALUES (15, '沙发清洗', '布艺/皮质沙发专业清洗', 100.00, 300.00, '次', NULL, 15, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (16, '窗帘清洗', '窗帘拆卸清洗服务', 80.00, 250.00, '次', NULL, 16, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (17, '油烟机清洗', '油烟机深度拆洗', 80.00, 200.00, '次', NULL, 17, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (18, '洗衣机清洗', '洗衣机内筒清洁消毒', 60.00, 150.00, '次', NULL, 18, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (19, '冰箱清洗', '冰箱内部清洁除味', 60.00, 150.00, '次', NULL, 19, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (20, '洗衣机维修', '洗衣机故障检测维修', 80.00, 400.00, '次', NULL, 20, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (21, '冰箱维修', '冰箱故障检测维修', 100.00, 500.00, '次', NULL, 21, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (22, '电视维修', '电视机故障检测维修', 80.00, 600.00, '次', NULL, 22, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (23, '烤箱维修', '电烤箱故障检测维修', 80.00, 300.00, '次', NULL, 23, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (24, '微波炉维修', '微波炉故障检测维修', 60.00, 250.00, '次', NULL, 24, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (25, '热水器维修', '热水器故障检测维修', 80.00, 400.00, '次', NULL, 25, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (26, '洗碗机维修', '洗碗机故障检测维修', 100.00, 500.00, '次', NULL, 26, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (27, '烘干机维修', '烘干机故障检测维修', 80.00, 400.00, '次', NULL, 27, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (28, '地漏疏通', '地漏堵塞疏通服务', 50.00, 200.00, '次', NULL, 28, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (29, '厨房水槽疏通', '厨房水槽管道疏通', 50.00, 200.00, '次', NULL, 29, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (30, '洗手盆疏通', '洗手盆管道疏通服务', 50.00, 200.00, '次', NULL, 30, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (31, '主管道疏通', '房屋主排水管道疏通', 100.00, 500.00, '次', NULL, 31, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (32, '浴缸疏通', '浴缸排水口疏通服务', 60.00, 250.00, '次', NULL, 32, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (33, '小便池疏通', '小便池堵塞疏通服务', 60.00, 200.00, '次', NULL, 33, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (34, '新生儿护理', '0-28天新生儿专业护理', 250.00, 600.00, '月', NULL, 34, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:45:56');
INSERT INTO `service_type` VALUES (35, '婴儿照护', '0-1岁婴儿日常照护', 200.00, 500.00, '月', NULL, 35, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:45:56');
INSERT INTO `service_type` VALUES (36, '幼儿照护', '1-3岁幼儿照护服务', 180.00, 450.00, '月', NULL, 36, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:45:56');
INSERT INTO `service_type` VALUES (37, '睡眠训练', '婴幼儿睡眠习惯培养', 150.00, 400.00, '次', NULL, 37, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (38, '早教服务', '婴幼儿早期教育启蒙', 150.00, 400.00, '次', NULL, 38, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (39, '新生儿照护', '新生儿日常护理与喂养', 300.00, 700.00, '月', NULL, 39, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:45:56');
INSERT INTO `service_type` VALUES (40, '母乳喂养指导', '专业母乳喂养指导服务', 200.00, 500.00, '次', NULL, 40, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (41, '月子餐制作', '产后营养月子餐定制', 150.00, 400.00, '月', NULL, 41, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:45:56');
INSERT INTO `service_type` VALUES (42, '产后恢复', '产后身体恢复指导', 200.00, 500.00, '次', NULL, 42, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (43, '办公室搬迁', '企业办公室搬迁服务', 300.00, 2000.00, '次', NULL, 43, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (44, '打包服务', '专业打包整理服务', 100.00, 500.00, '次', NULL, 44, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (45, '家具拆装', '家具拆卸与安装服务', 80.00, 400.00, '次', NULL, 45, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (46, '仓储服务', '物品临时存储服务', 50.00, 300.00, '月', NULL, 46, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:45:56');
INSERT INTO `service_type` VALUES (47, '宴会烹饪', '家宴、聚会宴席制作', 200.00, 800.00, '次', NULL, 47, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (48, '宝宝辅食', '婴幼儿营养辅食制作', 100.00, 300.00, '次', NULL, 48, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (49, '营养膳食', '健康营养餐定制', 120.00, 350.00, '月', NULL, 49, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:45:56');
INSERT INTO `service_type` VALUES (50, '川菜制作', '正宗川菜烹饪服务', 100.00, 300.00, '次', NULL, 50, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (51, '粤菜制作', '正宗粤菜烹饪服务', 100.00, 300.00, '次', NULL, 51, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (52, '陪护服务', '老年人陪伴照护服务', 120.00, 350.00, '月', NULL, 52, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:45:56');
INSERT INTO `service_type` VALUES (53, '康复护理', '老年人康复训练辅助', 150.00, 400.00, '小时', NULL, 53, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:45:56');
INSERT INTO `service_type` VALUES (54, '用药提醒', '老年人用药管理服务', 80.00, 200.00, '月', NULL, 54, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:45:56');
INSERT INTO `service_type` VALUES (55, '老年餐制作', '老年人营养餐食制作', 100.00, 250.00, '月', NULL, 55, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:45:56');
INSERT INTO `service_type` VALUES (56, '面部护理', '专业面部美容护理', 100.00, 500.00, '次', NULL, 56, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (57, '按摩服务', '全身按摩放松服务', 100.00, 400.00, '次', NULL, 57, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (58, 'SPA护理', '水疗SPA放松服务', 150.00, 600.00, '次', NULL, 58, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (59, '足疗服务', '足部按摩护理服务', 80.00, 300.00, '次', NULL, 59, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (60, '瘦身塑形', '专业瘦身塑形服务', 200.00, 800.00, '次', NULL, 60, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (61, '宠物喂养', '宠物日常喂养服务', 50.00, 150.00, '次', NULL, 61, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (62, '遛狗服务', '宠物遛弯陪伴服务', 40.00, 120.00, '次', NULL, 62, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (63, '宠物洗澡', '宠物清洁洗澡服务', 60.00, 200.00, '次', NULL, 63, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (64, '宠物美容', '宠物造型美容服务', 80.00, 300.00, '次', NULL, 64, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (65, '宠物训练', '宠物行为训练服务', 100.00, 400.00, '次', NULL, 65, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (66, '绿植养护', '室内外绿植养护服务', 50.00, 200.00, '小时', NULL, 66, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:13');
INSERT INTO `service_type` VALUES (67, '修剪造型', '植物修剪造型服务', 80.00, 300.00, '小时', NULL, 67, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:13');
INSERT INTO `service_type` VALUES (68, '病虫害防治', '植物病虫害防治服务', 60.00, 250.00, '月', NULL, 68, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:21');
INSERT INTO `service_type` VALUES (69, '花园设计', '庭院花园设计服务', 200.00, 1000.00, '次', NULL, 69, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');
INSERT INTO `service_type` VALUES (70, '植物租摆', '绿植租赁摆放服务', 100.00, 500.00, '月', NULL, 70, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:45:56');
INSERT INTO `service_type` VALUES (71, '全屋消毒', '全屋深度消毒服务', 150.00, 500.00, '小时', NULL, 71, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:13');
INSERT INTO `service_type` VALUES (72, '病毒消杀', '病毒细菌专业消杀', 200.00, 600.00, '小时', NULL, 72, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:13');
INSERT INTO `service_type` VALUES (73, '甲醛治理', '室内甲醛检测治理', 300.00, 1500.00, '月', NULL, 73, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:21');
INSERT INTO `service_type` VALUES (74, '霉菌清除', '霉菌检测清除服务', 150.00, 500.00, '月', NULL, 74, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:21');
INSERT INTO `service_type` VALUES (75, '空气净化', '室内空气净化服务', 100.00, 400.00, '次', NULL, 75, 1, 0, '2026-04-11 23:08:34', '2026-04-12 12:47:33');

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户名',
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '手机号',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '密码（MD5+盐值加密）',
  `salt` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '密码盐值',
  `role` tinyint NOT NULL DEFAULT 1 COMMENT '角色: 1-雇主 2-服务人员 3-管理员 4-客服',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '状态: 0-禁用 1-正常',
  `real_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '真实姓名',
  `id_card` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '身份证号（脱敏存储）',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '头像URL',
  `audit_status` tinyint NULL DEFAULT 0 COMMENT '实名认证状态: 0-未认证 1-审核中 2-已认证 3-已驳回',
  `audit_remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '认证驳回原因',
  `id_card_front` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '身份证正面照片URL',
  `id_card_back` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '身份证反面照片URL',
  `last_login_time` datetime NULL DEFAULT NULL COMMENT '最后登录时间',
  `deleted` tinyint NOT NULL DEFAULT 0 COMMENT '逻辑删除: 0-正常 1-已删除',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `phone`(`phone` ASC) USING BTREE,
  INDEX `idx_phone`(`phone` ASC) USING BTREE,
  INDEX `idx_role`(`role` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1277 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '系统用户表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES (1, '平台管理员', '13800138000', 'e10adc3949ba59abbe56e057f20f883e', '123456', 3, 1, '小美', '440106198805201221', NULL, 2, NULL, NULL, NULL, '2026-04-25 00:47:08', 0, '2026-02-27 20:43:49', '2026-04-25 00:47:08');
INSERT INTO `sys_user` VALUES (2, '客服一号', '13800000002', 'e10adc3949ba59abbe56e057f20f883e', '123456', 4, 1, '客服一号', '440106199905201221', NULL, 2, NULL, NULL, NULL, '2026-04-11 22:39:54', 0, '2026-02-27 20:43:49', '2026-04-11 22:39:56');
INSERT INTO `sys_user` VALUES (11, '赵阿姨', '13800138011', 'e10adc3949ba59abbe56e057f20f883e', '123456', 2, 1, '赵阿姨', '440106197505201221', '/files/avatars/2026/04/12/498f9d73-352f-475e-b823-f2ef11b7d337.png', 2, NULL, NULL, NULL, '2026-04-24 14:10:56', 0, '2026-04-07 21:33:23', '2026-04-24 14:10:56');
INSERT INTO `sys_user` VALUES (12, '钱阿姨', '13800138012', 'e10adc3949ba59abbe56e057f20f883e', '123456', 2, 1, '钱阿姨', '440106197705201222', '/files/avatars/2026/04/09/8eb1fe91-77c9-498b-ad80-895247dd38f4.png', 2, '', NULL, NULL, '2026-04-25 00:47:42', 0, '2026-04-08 14:03:41', '2026-04-25 00:47:42');
INSERT INTO `sys_user` VALUES (13, '孙阿姨', '13800138013', 'e10adc3949ba59abbe56e057f20f883e', '123456', 2, 1, '孙阿姨', '440106197605201223', NULL, 2, NULL, NULL, NULL, '2026-04-11 22:39:59', 0, '2026-04-11 22:26:26', '2026-04-24 23:39:23');
INSERT INTO `sys_user` VALUES (14, '李阿姨', '13800138014', 'e10adc3949ba59abbe56e057f20f883e', '123456', 2, 1, '李阿姨', '440106198405201224', NULL, 2, NULL, NULL, NULL, '2026-04-11 22:40:02', 0, '2026-04-11 22:26:26', '2026-04-11 22:45:56');
INSERT INTO `sys_user` VALUES (15, '周阿姨', '13800138015', 'e10adc3949ba59abbe56e057f20f883e', '123456', 2, 1, '周阿姨', '440106198905201225', NULL, 2, NULL, NULL, NULL, '2026-04-11 22:40:09', 0, '2026-04-11 22:26:26', '2026-04-11 22:46:05');
INSERT INTO `sys_user` VALUES (16, '赵工', '13800138016', 'e10adc3949ba59abbe56e057f20f883e', '123456', 2, 1, '赵工', '440106199105201216', NULL, 2, NULL, NULL, NULL, '2026-04-11 22:40:12', 0, '2026-04-11 22:26:26', '2026-04-11 22:46:21');
INSERT INTO `sys_user` VALUES (17, '钱工', '13800138017', 'e10adc3949ba59abbe56e057f20f883e', '123456', 2, 1, '钱工', '440106199205201217', NULL, 2, NULL, NULL, NULL, '2026-04-11 22:40:15', 0, '2026-04-11 22:26:26', '2026-04-11 22:46:24');
INSERT INTO `sys_user` VALUES (18, '孙工', '13800138018', 'e10adc3949ba59abbe56e057f20f883e', '123456', 2, 1, '孙工', '440106199305201218', NULL, 2, NULL, NULL, NULL, '2026-04-11 22:40:18', 0, '2026-04-11 22:26:26', '2026-04-11 22:46:26');
INSERT INTO `sys_user` VALUES (19, '李工', '13800138019', 'e10adc3949ba59abbe56e057f20f883e', '123456', 2, 1, '李工', '440106199405201219', NULL, 2, NULL, NULL, NULL, '2026-04-12 17:25:31', 0, '2026-04-11 22:26:26', '2026-04-12 17:25:31');
INSERT INTO `sys_user` VALUES (20, '周工', '13800138020', 'e10adc3949ba59abbe56e057f20f883e', '123456', 2, 1, '周工', '44010619950520121x', NULL, 2, NULL, NULL, NULL, '2026-04-11 22:40:24', 0, '2026-04-11 22:26:26', '2026-04-11 22:46:32');
INSERT INTO `sys_user` VALUES (101, '何一', '13800138101', 'e10adc3949ba59abbe56e057f20f883e', '123456', 1, 1, '何一', '411723198410175112', '/files/avatars/2026/04/19/4a01a090-9755-4745-be8a-74f360deb3d8.png', 2, '', '/files/id-cards/2026/04/08/fe02b60f-f5f3-4bde-8394-eeb939fe45bb.png', '/files/id-cards/2026/04/08/1d662c3b-aff6-407d-8d74-276003f62fc9.png', '2026-04-24 14:10:12', 0, '2026-04-08 12:20:52', '2026-04-24 14:10:12');
INSERT INTO `sys_user` VALUES (102, '何小梅', '13800138102', 'e10adc3949ba59abbe56e057f20f883e', '123456', 1, 1, '何小梅', '411723196710175122', '/files/avatars/2026/04/24/b085a113-0e97-4f82-b496-42f3bdf6ec2a.png', 2, NULL, NULL, NULL, '2026-04-24 15:33:48', 0, '2026-04-10 10:30:00', '2026-04-24 15:44:52');
INSERT INTO `sys_user` VALUES (103, '何三', '13800138103', 'e10adc3949ba59abbe56e057f20f883e', '123456', 1, 1, '何三', '411723199410175112', NULL, 2, NULL, NULL, NULL, '2026-04-25 00:48:16', 0, '2026-04-10 10:37:13', '2026-04-25 00:48:16');

-- ----------------------------
-- Table structure for system_config
-- ----------------------------
DROP TABLE IF EXISTS `system_config`;
CREATE TABLE `system_config`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `config_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '配置键',
  `config_value` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '配置值',
  `description` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '配置说明',
  `deleted` tinyint NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `config_key`(`config_key` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 110 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '系统配置表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of system_config
-- ----------------------------

-- ----------------------------
-- Table structure for user_information
-- ----------------------------
DROP TABLE IF EXISTS `user_information`;
CREATE TABLE `user_information`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `receiver` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '收货人',
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '手机号',
  `age` int NULL DEFAULT NULL COMMENT '年龄',
  `gender` int NULL DEFAULT NULL COMMENT '性别：1-男 2-女',
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '完整地址',
  `province` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '省份',
  `city` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '城市',
  `district` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '区县',
  `detail` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '详细地址',
  `latitude` decimal(10, 7) NULL DEFAULT NULL COMMENT '纬度',
  `longitude` decimal(10, 7) NULL DEFAULT NULL COMMENT '经度',
  `is_default` tinyint NOT NULL DEFAULT 0 COMMENT '是否默认地址: 0-否 1-是',
  `deleted` tinyint NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2518 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '地址表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of user_information
-- ----------------------------
INSERT INTO `user_information` VALUES (1, 1, '小美', '13800138000', 37, 1, '', '广东省', '肇庆市', '端州区', '星湖大道1号', NULL, NULL, 1, 0, '2026-04-11 23:26:30', '2026-04-25 00:47:08');
INSERT INTO `user_information` VALUES (2, 2, '客服一号', '13800000002', 26, 2, '广东省肇庆市端州区建设三路2号', '广东省', '肇庆市', '端州区', '建设三路2号', NULL, NULL, 1, 0, '2026-04-11 23:26:30', '2026-04-11 23:30:44');
INSERT INTO `user_information` VALUES (11, 11, '赵阿姨', '13800138011', 50, 2, '广东省肇庆市端州区天宁北路3号', '广东省', '肇庆市', '端州区', '天宁北路3号', NULL, NULL, 1, 0, '2026-04-11 23:26:30', '2026-04-24 14:10:56');
INSERT INTO `user_information` VALUES (12, 12, '钱阿姨', '13800138012', 48, 2, '广东省肇庆市端州区端州四路4号', '广东省', '肇庆市', '端州区', '端州四路4号', NULL, NULL, 1, 0, '2026-04-11 23:26:30', '2026-04-25 00:47:41');
INSERT INTO `user_information` VALUES (13, 13, '孙阿姨', '13800138013', 49, 2, '广东省肇庆市鼎湖区坑口街道5号', '广东省', '肇庆市', '鼎湖区', '坑口街道5号', NULL, NULL, 1, 0, '2026-04-11 23:26:30', '2026-04-24 23:39:22');
INSERT INTO `user_information` VALUES (14, 14, '李阿姨', '13800138014', 41, 2, '广东省肇庆市鼎湖区桂城街道6号', '广东省', '肇庆市', '鼎湖区', '桂城街道6号', NULL, NULL, 1, 0, '2026-04-11 23:26:30', '2026-04-11 23:31:09');
INSERT INTO `user_information` VALUES (15, 15, '周阿姨', '13800138015', 36, 2, '广东省肇庆市高要区南岸街道7号', '广东省', '肇庆市', '高要区', '南岸街道7号', NULL, NULL, 1, 0, '2026-04-11 23:26:30', '2026-04-11 23:31:11');
INSERT INTO `user_information` VALUES (16, 16, '赵工', '13800138016', 34, 1, '广东省肇庆市高要区金利镇8号', '广东省', '肇庆市', '高要区', '金利镇8号', NULL, NULL, 1, 0, '2026-04-11 23:26:30', '2026-04-11 23:31:13');
INSERT INTO `user_information` VALUES (17, 17, '钱工', '13800138017', 33, 1, '广东省肇庆市四会市东城街道9号', '广东省', '肇庆市', '四会市', '东城街道9号', NULL, NULL, 1, 0, '2026-04-11 23:26:30', '2026-04-11 23:31:16');
INSERT INTO `user_information` VALUES (18, 18, '孙工', '13800138018', 32, 1, '广东省肇庆市四会市城中街道10号', '广东省', '肇庆市', '四会市', '城中街道10号', NULL, NULL, 1, 0, '2026-04-11 23:26:30', '2026-04-11 23:31:18');
INSERT INTO `user_information` VALUES (19, 19, '李工', '13800138019', 31, 1, '广东省肇庆市端州区黄岗街道11号', '广东省', '肇庆市', '端州区', '黄岗街道11号', NULL, NULL, 1, 0, '2026-04-11 23:26:30', '2026-04-11 23:31:20');
INSERT INTO `user_information` VALUES (20, 20, '周工', '13800138020', 30, 1, '广东省肇庆市端州区睦岗街道12号', '广东省', '肇庆市', '端州区', '睦岗街道12号', NULL, NULL, 1, 0, '2026-04-11 23:26:30', '2026-04-11 23:31:23');
INSERT INTO `user_information` VALUES (101, 101, '何一', '13800138101', 41, 1, '广东省肇庆市端州区信安大道13号', '广东省', '肇庆市', '端州区', '信安大道13号', NULL, NULL, 1, 0, '2026-04-11 23:26:30', '2026-04-24 14:10:12');
INSERT INTO `user_information` VALUES (102, 102, '何小梅', '13800138102', 58, 2, '广东省肇庆市鼎湖区莲花镇14号', '广东省', '肇庆市', '鼎湖区', '莲花镇14号', NULL, NULL, 1, 0, '2026-04-11 23:26:30', '2026-04-24 15:44:52');
INSERT INTO `user_information` VALUES (103, 103, '何三', '13800138103', 31, 1, '广东省肇庆市高要区白土镇15号', '广东省', '肇庆市', '高要区', '白土镇15号', NULL, NULL, 1, 0, '2026-04-11 23:26:30', '2026-04-25 00:48:15');

-- ----------------------------
-- Table structure for withdrawal
-- ----------------------------
DROP TABLE IF EXISTS `withdrawal`;
CREATE TABLE `withdrawal`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `worker_id` bigint NOT NULL COMMENT '服务人员ID',
  `amount` decimal(12, 2) NOT NULL COMMENT '提现金额',
  `account_type` tinyint NOT NULL COMMENT '账户类型: 1-银行卡 2-微信',
  `account_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '账户姓名',
  `account_no` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '账户号码',
  `status` tinyint NOT NULL DEFAULT 0 COMMENT '状态: 0-待审核 1-已通过 2-已拒绝 3-已打款',
  `handler_id` bigint NULL DEFAULT NULL COMMENT '审核管理员ID',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注/拒绝原因',
  `processed_time` datetime NULL DEFAULT NULL COMMENT '处理时间',
  `deleted` tinyint NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_worker_id`(`worker_id` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '提现申请表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of withdrawal
-- ----------------------------

-- ----------------------------
-- Table structure for worker
-- ----------------------------
DROP TABLE IF EXISTS `worker`;
CREATE TABLE `worker`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint NOT NULL COMMENT '关联用户ID',
  `age` tinyint NULL DEFAULT 0 COMMENT '年龄',
  `gender` tinyint NULL DEFAULT NULL COMMENT '性别: 1-男 2-女',
  `bio` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '个人简介',
  `audit_status` tinyint NOT NULL DEFAULT 0 COMMENT '资质审核状态: 0-待审核 1-已通过 2-已驳回',
  `audit_remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '审核驳回原因',
  `avg_score` decimal(3, 2) NOT NULL DEFAULT 5.00 COMMENT '平均综合评分',
  `score_timeliness` decimal(3, 2) NOT NULL DEFAULT 5.00 COMMENT '服务及时性平均分',
  `score_profession` decimal(3, 2) NOT NULL DEFAULT 5.00 COMMENT '专业度平均分',
  `score_communication` decimal(3, 2) NOT NULL DEFAULT 5.00 COMMENT '沟通顺畅度平均分',
  `score_tool` decimal(3, 2) NOT NULL DEFAULT 5.00 COMMENT '工具准备完整性平均分',
  `total_orders` int NOT NULL DEFAULT 0 COMMENT '完成订单总数',
  `complaint_count` int NOT NULL DEFAULT 0 COMMENT '投诉次数',
  `good_rate` decimal(5, 2) NOT NULL DEFAULT 100.00 COMMENT '好评率（%）',
  `balance` decimal(12, 2) NOT NULL DEFAULT 0.00 COMMENT '可提现余额',
  `is_online` tinyint NOT NULL DEFAULT 1 COMMENT '是否在线接单: 0-否 1-是',
  `cert_no` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '证书编号',
  `cert_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '证书名称',
  `cert_images` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '证书图片URL（多个图片用逗号分隔）',
  `latitude` decimal(10, 7) NULL DEFAULT NULL COMMENT '当前纬度',
  `longitude` decimal(10, 7) NULL DEFAULT NULL COMMENT '当前经度',
  `deleted` tinyint NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `cert_audit_status` int NULL DEFAULT 0 COMMENT '证书审核状态: 0-待审核 1-已通过 2-已驳回',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_audit_status`(`audit_status` ASC) USING BTREE,
  INDEX `idx_avg_score`(`avg_score` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 891 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '服务人员信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of worker
-- ----------------------------
INSERT INTO `worker` VALUES (11, 11, 50, 2, '专业保洁服务10年，擅长家庭日常清洁、深度保洁，工作认真负责，深受客户好评。', 1, NULL, 4.78, 4.83, 4.78, 4.70, 4.80, 174, 0, 98.09, 6819.50, 1, 'ZJ20210011', '家政服务员资格证', '/files/certs/zhao_ayi_cert.jpg', NULL, NULL, 0, '2026-04-11 23:37:25', '2026-04-24 16:23:08', 1);
INSERT INTO `worker` VALUES (12, 12, 48, 2, '资深育儿嫂，持有育婴师证，擅长0-3岁婴幼儿护理、早教启蒙，有爱心耐心。', 1, NULL, 4.90, 4.80, 4.90, 4.90, 4.80, 208, 1, 97.25, 4127.00, 1, 'ZJ20210012', '育婴师资格证', '/files/certs/qian_ayi_cert.jpg', NULL, NULL, 0, '2026-04-11 23:37:25', '2026-04-25 00:16:55', 1);
INSERT INTO `worker` VALUES (13, 13, 49, 2, '专业月嫂8年经验，擅长产妇护理、新生儿照护、月子餐制作，持证上岗。', 1, NULL, 4.90, 4.90, 4.90, 4.80, 4.90, 89, 0, 99.00, 4200.00, 1, 'ZJ20210013', '母婴护理师证', '/files/certs/sun_ayi_cert.jpg', NULL, NULL, 0, '2026-04-11 23:37:25', '2026-04-18 21:50:15', 1);
INSERT INTO `worker` VALUES (14, 14, 41, 2, '养老护理专业毕业，擅长老年人日常照护、康复护理，有医院陪护经验。', 1, NULL, 4.70, 4.80, 4.70, 4.60, 4.70, 128, 2, 95.80, 1890.00, 1, 'ZJ20210014', '养老护理员证', '/files/certs/li_ayi_cert.jpg', NULL, NULL, 0, '2026-04-11 23:37:25', '2026-04-18 21:50:17', 1);
INSERT INTO `worker` VALUES (15, 15, 36, 2, '擅长粤菜、川菜及营养膳食制作，有高级厨师证，可接家宴、月子餐。', 1, NULL, 4.80, 4.70, 4.90, 4.80, 4.80, 95, 0, 96.50, 2100.00, 1, 'ZJ20210015', '中式烹调师证', '/files/certs/zhou_ayi_cert.jpg', NULL, NULL, 0, '2026-04-11 23:37:25', '2026-04-18 21:50:19', 1);
INSERT INTO `worker` VALUES (16, 16, 34, 1, '专业家电维修技师，擅长空调、冰箱、洗衣机维修，技术过硬，收费合理。', 1, NULL, 4.60, 4.70, 4.80, 4.50, 4.60, 267, 3, 94.20, 3200.00, 1, 'ZJ20210016', '家电维修技师证', '/files/certs/zhao_gong_cert.jpg', NULL, NULL, 0, '2026-04-11 23:37:25', '2026-04-18 21:50:21', 1);
INSERT INTO `worker` VALUES (17, 17, 33, 1, '专业管道疏通师傅，设备齐全，快速上门，疏通马桶、地漏、主管道等。', 1, NULL, 4.50, 4.80, 4.60, 4.40, 4.50, 312, 5, 92.80, 2800.00, 1, 'ZJ20210017', '管道疏通技工证', '/files/certs/qian_gong_cert.jpg', NULL, NULL, 0, '2026-04-11 23:37:25', '2026-04-18 21:50:23', 1);
INSERT INTO `worker` VALUES (18, 18, 32, 1, '专业搬家团队负责人，提供居民搬家、办公室搬迁、家具拆装服务。', 1, NULL, 4.70, 4.60, 4.70, 4.80, 4.70, 178, 1, 95.50, 1950.00, 1, 'ZJ20210018', '搬运装卸工证', '/files/certs/sun_gong_cert.jpg', NULL, NULL, 0, '2026-04-11 23:37:25', '2026-04-18 21:50:25', 1);
INSERT INTO `worker` VALUES (19, 19, 31, 1, '专业空调清洗维修技师，提供空调清洗、加氟、维修一站式服务。', 1, NULL, 4.76, 4.86, 4.75, 4.70, 4.80, 246, 2, 95.73, 3290.00, 1, 'ZJ20210019', '制冷设备维修证', '/files/certs/li_gong_cert.jpg', NULL, NULL, 0, '2026-04-11 23:37:25', '2026-04-18 21:50:27', 1);
INSERT INTO `worker` VALUES (20, 20, 30, 1, '全能家政服务人员，可提供保洁、维修、跑腿等多种服务，随叫随到。', 1, NULL, 4.60, 4.70, 4.60, 4.50, 4.60, 189, 4, 93.50, 1680.00, 1, 'ZJ20210020', '家政服务员资格证', '/files/certs/zhou_gong_cert.jpg', NULL, NULL, 0, '2026-04-11 23:37:25', '2026-04-19 20:47:28', 1);
INSERT INTO `worker` VALUES (890, 1260, 25, 1, '潘晓慧，专业家政服务人员，竭诚为您服务', 1, NULL, 4.50, 5.00, 5.00, 5.00, 5.00, 0, 0, 98.00, 0.00, 1, NULL, NULL, NULL, NULL, NULL, 0, '2026-04-23 15:25:42', '2026-04-23 15:25:42', 0);

-- ----------------------------
-- Table structure for worker_area
-- ----------------------------
DROP TABLE IF EXISTS `worker_area`;
CREATE TABLE `worker_area`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `worker_id` bigint NOT NULL COMMENT '服务人员ID',
  `province` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '省份',
  `city` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '城市',
  `district` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '区县',
  `latitude` decimal(10, 7) NOT NULL COMMENT '区域中心纬度',
  `longitude` decimal(10, 7) NOT NULL COMMENT '区域中心经度',
  `radius_km` decimal(5, 2) NOT NULL DEFAULT 5.00 COMMENT '服务半径（公里）',
  `deleted` tinyint NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_worker_id`(`worker_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 31 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '服务人员服务区域表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of worker_area
-- ----------------------------

-- ----------------------------
-- Table structure for worker_certification
-- ----------------------------
DROP TABLE IF EXISTS `worker_certification`;
CREATE TABLE `worker_certification`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `worker_id` bigint NOT NULL,
  `cert_no` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '证书编号',
  `cert_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '证书名称',
  `cert_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '证书图片URL',
  `cert_audit_status` int NOT NULL DEFAULT 0 COMMENT '审核状态:0待审核1通过2驳回',
  `audit_remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '审核备注',
  `auditor_id` bigint NULL DEFAULT NULL COMMENT '审核人ID',
  `audit_time` datetime NULL DEFAULT NULL COMMENT '审核时间',
  `deleted` tinyint NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '鏇存柊鏃堕棿',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_worker_id`(`worker_id` ASC) USING BTREE,
  INDEX `idx_audit_status`(`cert_audit_status` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1002 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '服务人员资质证书表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of worker_certification
-- ----------------------------
INSERT INTO `worker_certification` VALUES (1, 11, 'HZJY2025001', '家政服务员职业技能等级证书（高级）', 'https://kz.gzshanen.com/uploads/allimg/20230821/1-230R120555aJ.jpg', 1, '证书真实有效，审核通过', 1, '2026-04-12 01:38:37', 0, '2026-04-12 01:38:37', '2026-04-18 15:58:00');
INSERT INTO `worker_certification` VALUES (2, 12, 'HZJY2025002', '育婴师职业技能等级证书（高级）', 'https://kz.gzshanen.com/uploads/allimg/20230821/1-230R120555aJ.jpg', 1, '证书真实有效，审核通过', 1, '2026-04-12 01:38:37', 0, '2026-04-12 01:38:37', '2026-04-18 15:58:03');
INSERT INTO `worker_certification` VALUES (3, 12, 'HZJY2025003', '早教师专项能力证书', 'https://kz.gzshanen.com/uploads/allimg/20230821/1-230R120555aJ.jpg', 2, '照片不清晰，请重新上传', 1, '2026-04-18 22:40:05', 0, '2026-04-12 01:38:37', '2026-04-18 22:40:05');
INSERT INTO `worker_certification` VALUES (4, 13, 'HZJY2025004', '母婴护理师（月嫂）专项能力证书', 'https://kz.gzshanen.com/uploads/allimg/20230821/1-230R120555aJ.jpg', 1, '证书真实有效，审核通过', 1, '2026-04-12 01:38:37', 0, '2026-04-12 01:38:37', '2026-04-18 15:58:07');
INSERT INTO `worker_certification` VALUES (5, 13, 'HZJY2025005', '育婴师职业技能等级证书（高级）', 'https://kz.gzshanen.com/uploads/allimg/20230821/1-230R120555aJ.jpg', 1, '证书真实有效，审核通过', 1, '2026-04-12 01:38:37', 0, '2026-04-12 01:38:37', '2026-04-18 15:58:14');
INSERT INTO `worker_certification` VALUES (6, 14, 'HZJY2025006', '养老护理员职业技能等级证书（高级）', 'https://kz.gzshanen.com/uploads/allimg/20230821/1-230R120555aJ.jpg', 1, '证书真实有效，审核通过', 1, '2026-04-12 01:38:37', 0, '2026-04-12 01:38:37', '2026-04-18 15:58:18');
INSERT INTO `worker_certification` VALUES (7, 14, 'HZJY2025007', '健康管理师证书', 'https://kz.gzshanen.com/uploads/allimg/20230821/1-230R120555aJ.jpg', 1, '证书真实有效，审核通过', 1, '2026-04-12 01:38:37', 0, '2026-04-12 01:38:37', '2026-04-18 15:58:21');
INSERT INTO `worker_certification` VALUES (8, 15, 'HZJY2025008', '中式烹调师职业技能等级证书（高级）', 'https://kz.gzshanen.com/uploads/allimg/20230821/1-230R120555aJ.jpg', 1, '证书真实有效，审核通过', 1, '2026-04-12 01:38:37', 0, '2026-04-12 01:38:37', '2026-04-18 15:58:24');
INSERT INTO `worker_certification` VALUES (9, 15, 'HZJY2025009', '公共营养师证书', 'https://kz.gzshanen.com/uploads/allimg/20230821/1-230R120555aJ.jpg', 1, '证书真实有效，审核通过', 1, '2026-04-12 01:38:37', 0, '2026-04-12 01:38:37', '2026-04-18 15:58:26');
INSERT INTO `worker_certification` VALUES (10, 16, 'HZJY2025010', '家用电器维修工职业技能等级证书', 'https://kz.gzshanen.com/uploads/allimg/20230821/1-230R120555aJ.jpg', 1, '证书真实有效，审核通过', 1, '2026-04-12 01:38:37', 0, '2026-04-12 01:38:37', '2026-04-18 15:58:29');
INSERT INTO `worker_certification` VALUES (11, 17, 'HZJY2025011', '管道工职业技能等级证书', 'https://kz.gzshanen.com/uploads/allimg/20230821/1-230R120555aJ.jpg', 1, '证书真实有效，审核通过', 1, '2026-04-12 01:38:37', 0, '2026-04-12 01:38:37', '2026-04-18 15:58:36');
INSERT INTO `worker_certification` VALUES (12, 18, 'HZJY2025012', '搬家服务师职业技能等级证书', 'https://kz.gzshanen.com/uploads/allimg/20230821/1-230R120555aJ.jpg', 1, '证书真实有效，审核通过', 1, '2026-04-12 01:38:37', 0, '2026-04-12 01:38:37', '2026-04-18 15:58:38');
INSERT INTO `worker_certification` VALUES (13, 19, 'HZJY2025013', '制冷设备维修工职业技能等级证书', 'https://kz.gzshanen.com/uploads/allimg/20230821/1-230R120555aJ.jpg', 1, '证书真实有效，审核通过', 1, '2026-04-12 01:38:37', 0, '2026-04-12 01:38:37', '2026-04-18 15:58:40');
INSERT INTO `worker_certification` VALUES (14, 20, 'HZJY2025014', '家政服务员职业技能等级证书（高级）', 'https://kz.gzshanen.com/uploads/allimg/20230821/1-230R120555aJ.jpg', 1, '证书真实有效，审核通过', 1, '2026-04-12 01:38:37', 0, '2026-04-12 01:38:37', '2026-04-18 15:58:42');
INSERT INTO `worker_certification` VALUES (15, 11, 'HZJY2025015', '保洁师专项能力证书', 'https://kz.gzshanen.com/uploads/allimg/20230821/1-230R120555aJ.jpg', 1, '证书真实有效，审核通过', 1, '2026-04-24 16:25:26', 0, '2026-04-12 01:38:37', '2026-04-24 16:25:26');
INSERT INTO `worker_certification` VALUES (16, 12, 'HZJY2025016', '保育员职业技能等级证书', 'https://kz.gzshanen.com/uploads/allimg/20230821/1-230R120555aJ.jpg', 1, '证书真实有效，审核通过', 1, '2026-04-18 22:17:43', 0, '2026-04-12 01:38:37', '2026-04-18 22:17:43');
INSERT INTO `worker_certification` VALUES (17, 13, 'HZJY2025017', '中式面点师职业技能等级证书', 'https://kz.gzshanen.com/uploads/allimg/20230821/1-230R120555aJ.jpg', 0, NULL, NULL, NULL, 0, '2026-04-12 01:38:37', '2026-04-18 15:58:56');
INSERT INTO `worker_certification` VALUES (18, 14, 'HZJY2025018', '养老护理员职业技能等级证书（中级）', 'https://kz.gzshanen.com/uploads/allimg/20230821/1-230R120555aJ.jpg', 0, NULL, NULL, NULL, 0, '2026-04-12 01:38:37', '2026-04-18 15:58:58');
INSERT INTO `worker_certification` VALUES (19, 15, 'HZJY2025019', '中式面点师职业技能等级证书', 'https://kz.gzshanen.com/uploads/allimg/20230821/1-230R120555aJ.jpg', 0, NULL, NULL, NULL, 0, '2026-04-12 01:38:37', '2026-04-18 15:59:00');
INSERT INTO `worker_certification` VALUES (20, 16, 'HZJY2025020', '制冷设备维修工职业技能等级证书', 'https://kz.gzshanen.com/uploads/allimg/20230821/1-230R120555aJ.jpg', 1, '证书真实有效，审核通过', 1, '2026-04-25 09:16:43', 0, '2026-04-12 01:38:37', '2026-04-25 09:16:43');
INSERT INTO `worker_certification` VALUES (21, 17, 'HZJY2025021', '水电维修工职业技能等级证书', 'https://kz.gzshanen.com/uploads/allimg/20230821/1-230R120555aJ.jpg', 0, NULL, NULL, NULL, 0, '2026-04-12 01:38:37', '2026-04-18 15:59:04');
INSERT INTO `worker_certification` VALUES (22, 18, 'HZJY2025022', '家具拆装师专项能力证书', 'https://kz.gzshanen.com/uploads/allimg/20230821/1-230R120555aJ.jpg', 0, NULL, NULL, NULL, 0, '2026-04-12 01:38:37', '2026-04-18 15:59:06');
INSERT INTO `worker_certification` VALUES (23, 19, 'HZJY2025023', '家电清洗师专项能力证书', 'https://kz.gzshanen.com/uploads/allimg/20230821/1-230R120555aJ.jpg', 0, NULL, NULL, NULL, 0, '2026-04-12 01:38:37', '2026-04-18 15:59:08');
INSERT INTO `worker_certification` VALUES (24, 20, 'HZJY2025024', '跑腿服务师专项能力证书', 'https://kz.gzshanen.com/uploads/allimg/20230821/1-230R120555aJ.jpg', 0, NULL, NULL, NULL, 0, '2026-04-12 01:38:37', '2026-04-18 15:59:11');
INSERT INTO `worker_certification` VALUES (25, 11, 'HZJY2025025', '高级保洁师专项能力证书', 'https://kz.gzshanen.com/uploads/allimg/20230821/1-230R120555aJ.jpg', 2, '证书有效期已过期，驳回审核', 1, '2026-04-12 01:38:37', 0, '2026-04-12 01:38:37', '2026-04-18 15:59:26');
INSERT INTO `worker_certification` VALUES (26, 12, 'HZJY2025026', '高级育婴师职业技能等级证书', 'https://homecare-cert.oss-cn-guangzhou.aliyuncs.com/worker12/cert4.pdf', 2, '证书信息与持证人不符，驳回审核', 1, '2026-04-12 01:38:37', 0, '2026-04-12 01:38:37', '2026-04-18 22:18:11');
INSERT INTO `worker_certification` VALUES (27, 13, 'HZJY2025027', '高级母婴护理师专项能力证书', 'https://homecare-cert.oss-cn-guangzhou.aliyuncs.com/worker13/cert4.pdf', 2, '证书照片模糊，无法核验，驳回审核', 1, '2026-04-12 01:38:37', 0, '2026-04-12 01:38:37', '2026-04-13 12:42:56');
INSERT INTO `worker_certification` VALUES (28, 14, 'HZJY2025028', '高级养老护理员职业技能等级证书', 'https://homecare-cert.oss-cn-guangzhou.aliyuncs.com/worker14/cert4.pdf', 2, '证书伪造，驳回审核', 1, '2026-04-12 01:38:37', 0, '2026-04-12 01:38:37', '2026-04-13 12:42:56');
INSERT INTO `worker_certification` VALUES (29, 15, 'HZJY2025029', '高级中式烹调师职业技能等级证书', 'https://homecare-cert.oss-cn-guangzhou.aliyuncs.com/worker15/cert4.pdf', 2, '证书未加盖官方钢印，驳回审核', 1, '2026-04-12 01:38:37', 0, '2026-04-12 01:38:37', '2026-04-13 12:42:56');
INSERT INTO `worker_certification` VALUES (30, 16, 'HZJY2025030', '高级家用电器维修工职业技能等级证书', 'https://homecare-cert.oss-cn-guangzhou.aliyuncs.com/worker16/cert3.pdf', 2, '证书有效期已过期，驳回审核', 1, '2026-04-12 01:38:37', 0, '2026-04-12 01:38:37', '2026-04-13 12:42:56');
INSERT INTO `worker_certification` VALUES (31, 17, 'HZJY2025031', '高级管道工职业技能等级证书', 'https://homecare-cert.oss-cn-guangzhou.aliyuncs.com/worker17/cert3.pdf', 2, '证书信息与持证人不符，驳回审核', 1, '2026-04-12 01:38:37', 0, '2026-04-12 01:38:37', '2026-04-13 12:42:56');
INSERT INTO `worker_certification` VALUES (32, 18, 'HZJY2025032', '高级搬家服务师职业技能等级证书', 'https://homecare-cert.oss-cn-guangzhou.aliyuncs.com/worker18/cert3.pdf', 2, '证书照片模糊，无法核验，驳回审核', 1, '2026-04-12 01:38:37', 0, '2026-04-12 01:38:37', '2026-04-13 12:42:56');
INSERT INTO `worker_certification` VALUES (33, 19, 'HZJY2025033', '高级制冷设备维修工职业技能等级证书', 'https://homecare-cert.oss-cn-guangzhou.aliyuncs.com/worker19/cert3.pdf', 2, '证书伪造，驳回审核', 1, '2026-04-12 01:38:37', 0, '2026-04-12 01:38:37', '2026-04-13 12:42:56');
INSERT INTO `worker_certification` VALUES (34, 20, 'HZJY2025034', '高级家政服务员职业技能等级证书', 'https://homecare-cert.oss-cn-guangzhou.aliyuncs.com/worker20/cert3.pdf', 2, '证书未加盖官方钢印，驳回审核', 1, '2026-04-12 01:38:37', 0, '2026-04-12 01:38:37', '2026-04-13 12:42:56');

-- ----------------------------
-- Table structure for worker_schedule
-- ----------------------------
DROP TABLE IF EXISTS `worker_schedule`;
CREATE TABLE `worker_schedule`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `worker_id` bigint NOT NULL COMMENT '服务人员ID',
  `day_of_week` tinyint NOT NULL COMMENT '星期: 1-周一 2-周二 ... 7-周日',
  `start_time` time NOT NULL COMMENT '空闲开始时间',
  `end_time` time NOT NULL COMMENT '空闲结束时间',
  `deleted` tinyint NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_worker_id`(`worker_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 37 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '服务人员空闲时间表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of worker_schedule
-- ----------------------------

-- ----------------------------
-- Table structure for worker_service
-- ----------------------------
DROP TABLE IF EXISTS `worker_service`;
CREATE TABLE `worker_service`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `worker_id` bigint NOT NULL COMMENT '服务人员ID',
  `service_type_id` bigint NOT NULL COMMENT '服务类型ID',
  `price` decimal(10, 2) NOT NULL COMMENT '服务单价（元/小时）',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '状态: 0-禁用 1-启用',
  `deleted` tinyint NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `audit_status` int NULL DEFAULT 0 COMMENT '审核状态: 0-待审核 1-审核通过 2-已驳回',
  `audit_remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '审核备注（驳回原因）',
  `auditor_id` bigint NULL DEFAULT NULL COMMENT '审核人ID',
  `audit_time` datetime NULL DEFAULT NULL COMMENT '审核时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_worker_id`(`worker_id` ASC) USING BTREE,
  INDEX `idx_service_type_id`(`service_type_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 182 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '服务人员提供的服务表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of worker_service
-- ----------------------------
INSERT INTO `worker_service` VALUES (1, 110, 1, 80.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (2, 110, 2, 150.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (3, 120, 3, 300.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (4, 130, 4, 500.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (5, 190, 5, 150.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (6, 190, 6, 100.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (7, 180, 7, 500.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (8, 150, 8, 120.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (9, 140, 9, 200.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (10, 170, 10, 100.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (11, 110, 11, 100.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (12, 110, 12, 300.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (13, 110, 13, 150.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (14, 110, 14, 100.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (15, 110, 15, 200.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (16, 110, 16, 150.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (17, 110, 17, 120.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (18, 160, 18, 100.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (19, 160, 19, 100.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (20, 160, 20, 200.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (21, 160, 21, 250.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (22, 160, 22, 200.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (23, 160, 23, 150.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (24, 160, 24, 120.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (25, 160, 25, 200.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (26, 160, 26, 250.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (27, 160, 27, 200.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (28, 170, 28, 100.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (29, 170, 29, 100.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (30, 170, 30, 100.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (31, 170, 31, 300.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (32, 170, 32, 120.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (33, 170, 33, 100.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (34, 120, 34, 400.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (35, 120, 35, 350.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (36, 120, 36, 300.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (37, 120, 37, 250.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (38, 120, 38, 250.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (39, 130, 39, 500.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (40, 130, 40, 350.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (41, 130, 41, 250.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (42, 130, 42, 350.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (43, 180, 43, 1000.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (44, 180, 44, 300.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (45, 180, 45, 250.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (46, 180, 46, 200.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (47, 150, 47, 500.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (48, 150, 48, 200.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (49, 150, 49, 250.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (50, 150, 50, 200.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (51, 150, 51, 200.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (52, 140, 52, 250.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (53, 140, 53, 300.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (54, 140, 54, 150.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (55, 140, 55, 180.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (56, 200, 56, 300.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (57, 200, 57, 250.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (58, 200, 58, 400.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (59, 200, 59, 200.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (60, 200, 60, 500.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (61, 200, 61, 100.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (62, 200, 62, 80.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (63, 200, 63, 120.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (64, 200, 64, 200.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (65, 200, 65, 250.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (66, 190, 66, 120.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (67, 190, 67, 200.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (68, 190, 68, 150.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (69, 190, 69, 800.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (70, 190, 70, 300.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (71, 110, 71, 300.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (72, 110, 72, 400.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (73, 110, 73, 1000.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (74, 110, 74, 300.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (75, 110, 75, 250.00, 1, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 1, NULL, 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (76, 110, 3, 350.00, 0, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 0, NULL, NULL, NULL);
INSERT INTO `worker_service` VALUES (77, 120, 1, 100.00, 0, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 0, NULL, NULL, NULL);
INSERT INTO `worker_service` VALUES (78, 130, 9, 250.00, 0, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 0, NULL, NULL, NULL);
INSERT INTO `worker_service` VALUES (79, 140, 8, 150.00, 0, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 0, NULL, NULL, NULL);
INSERT INTO `worker_service` VALUES (80, 150, 4, 550.00, 0, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 0, NULL, NULL, NULL);
INSERT INTO `worker_service` VALUES (81, 160, 10, 120.00, 0, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 0, NULL, NULL, NULL);
INSERT INTO `worker_service` VALUES (82, 170, 20, 250.00, 0, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 0, NULL, NULL, NULL);
INSERT INTO `worker_service` VALUES (83, 180, 11, 120.00, 0, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 0, NULL, NULL, NULL);
INSERT INTO `worker_service` VALUES (84, 190, 15, 250.00, 0, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 0, NULL, NULL, NULL);
INSERT INTO `worker_service` VALUES (85, 200, 7, 600.00, 0, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 0, NULL, NULL, NULL);
INSERT INTO `worker_service` VALUES (86, 110, 39, 600.00, 0, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 2, '服务人员不具备月嫂资质，请提供相关证书', 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (87, 120, 43, 1200.00, 0, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 2, '缺少搬家设备证明', 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (88, 130, 56, 350.00, 0, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 2, '不具备美容服务资质', 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (89, 140, 20, 300.00, 0, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 2, '缺少家电维修资质证书', 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (90, 150, 61, 120.00, 0, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 2, '不具备宠物服务相关证书', 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (91, 160, 34, 450.00, 0, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 2, '缺少育儿嫂专业培训证书', 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (92, 170, 47, 600.00, 0, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 2, '不具备专业厨师资格', 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (93, 180, 66, 150.00, 0, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 2, '缺少园艺服务相关经验证明', 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (94, 190, 4, 600.00, 0, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 2, '不具备月嫂服务资质', 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (95, 200, 9, 300.00, 0, 0, '2026-04-12 00:27:14', '2026-04-12 00:27:14', 2, '缺少养老护理专业证书', 1, '2026-04-12 00:27:14');
INSERT INTO `worker_service` VALUES (96, 11, 1, 20.00, 1, 0, '2026-04-18 22:16:17', '2026-04-18 22:16:17', 0, NULL, NULL, NULL);
INSERT INTO `worker_service` VALUES (97, 11, 1, 30.00, 1, 0, '2026-04-19 12:15:10', '2026-04-19 12:15:29', 1, NULL, 1, '2026-04-19 12:15:29');
INSERT INTO `worker_service` VALUES (98, 11, 1, 80.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (99, 11, 2, 150.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (100, 11, 11, 100.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (101, 11, 12, 300.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (102, 11, 13, 120.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (103, 11, 14, 100.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (104, 11, 15, 200.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (105, 11, 16, 150.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (106, 11, 17, 120.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (107, 11, 18, 100.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (108, 11, 19, 100.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (109, 11, 71, 320.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 17:00:12', 1, NULL, 1, '2026-04-19 16:58:34');
INSERT INTO `worker_service` VALUES (110, 11, 72, 400.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (111, 11, 73, 800.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (112, 11, 74, 300.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (113, 11, 75, 250.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (114, 12, 3, 300.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (115, 12, 34, 400.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (116, 12, 35, 350.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (117, 12, 36, 300.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (118, 12, 37, 250.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (119, 12, 38, 250.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (120, 13, 4, 500.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (121, 13, 39, 500.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (122, 13, 40, 350.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (123, 13, 41, 250.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (124, 13, 42, 350.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (125, 14, 9, 200.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (126, 14, 52, 250.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (127, 14, 53, 300.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (128, 14, 54, 150.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (129, 14, 55, 180.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (130, 15, 8, 120.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (131, 15, 47, 500.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (132, 15, 48, 200.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (133, 15, 49, 250.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (134, 15, 50, 200.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (135, 15, 51, 200.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (136, 16, 5, 150.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (137, 16, 20, 200.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (138, 16, 21, 250.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (139, 16, 22, 200.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (140, 16, 23, 150.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (141, 16, 24, 120.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (142, 16, 25, 200.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (143, 16, 26, 250.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (144, 16, 27, 200.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (145, 17, 10, 100.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (146, 17, 28, 100.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (147, 17, 29, 100.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (148, 17, 30, 100.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (149, 17, 31, 300.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (150, 17, 32, 120.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (151, 17, 33, 100.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (152, 18, 7, 500.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (153, 18, 43, 1000.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (154, 18, 44, 300.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (155, 18, 45, 250.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (156, 18, 46, 200.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (157, 19, 6, 100.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (158, 20, 56, 300.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (159, 20, 57, 250.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (160, 20, 58, 400.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (161, 20, 59, 200.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (162, 20, 60, 500.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (163, 20, 61, 100.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (164, 20, 62, 80.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (165, 20, 63, 120.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (166, 20, 64, 200.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (167, 20, 65, 250.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (168, 19, 66, 120.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (169, 19, 67, 200.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (170, 19, 68, 150.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (171, 19, 69, 800.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (172, 19, 70, 300.00, 1, 0, '2026-04-19 13:00:00', '2026-04-19 13:00:00', 1, NULL, 1, '2026-04-19 13:00:00');
INSERT INTO `worker_service` VALUES (173, 11, 7, 120.00, 1, 0, '2026-04-19 20:31:27', '2026-04-23 20:54:36', 2, '123', 1, '2026-04-23 20:54:36');
INSERT INTO `worker_service` VALUES (174, 11, 3, 50.00, 1, 0, '2026-04-23 20:30:31', '2026-04-24 11:14:54', 0, NULL, 1, '2026-04-23 20:30:51');
INSERT INTO `worker_service` VALUES (175, 11, 1, 80.00, 1, 0, '2026-04-24 13:04:42', '2026-04-24 13:04:55', 1, NULL, 1, '2026-04-24 13:04:55');
INSERT INTO `worker_service` VALUES (176, 11, 1, 50.00, 1, 0, '2026-04-24 16:19:21', '2026-04-24 16:21:29', 1, NULL, 1, '2026-04-24 16:21:29');
INSERT INTO `worker_service` VALUES (177, 12, 8, 40.00, 1, 0, '2026-04-24 22:46:23', '2026-04-24 22:46:31', 1, NULL, 1, '2026-04-24 22:46:31');
INSERT INTO `worker_service` VALUES (178, 12, 8, 50.00, 1, 0, '2026-04-24 22:56:07', '2026-04-24 22:56:30', 1, NULL, 1, '2026-04-24 22:56:30');
INSERT INTO `worker_service` VALUES (179, 12, 8, 60.00, 1, 0, '2026-04-24 23:32:48', '2026-04-24 23:33:02', 1, NULL, 1, '2026-04-24 23:33:02');
INSERT INTO `worker_service` VALUES (180, 12, 8, 60.00, 1, 0, '2026-04-25 00:14:10', '2026-04-25 00:14:28', 1, NULL, 1, '2026-04-25 00:14:28');
INSERT INTO `worker_service` VALUES (181, 12, 8, 55.00, 1, 0, '2026-04-25 09:13:23', '2026-04-25 09:13:38', 1, NULL, 1, '2026-04-25 09:13:38');

-- ----------------------------
-- Triggers structure for table sys_user
-- ----------------------------
DROP TRIGGER IF EXISTS `trg_sync_user_info_after_insert`;
delimiter ;;
CREATE TRIGGER `trg_sync_user_info_after_insert` AFTER INSERT ON `sys_user` FOR EACH ROW BEGIN
    INSERT INTO user_information (
        user_id, 
        receiver, 
        phone, 
        is_default, 
        created_time, 
        updated_time, 
        deleted
    ) VALUES (
        NEW.id,
        NEW.real_name,
        NEW.phone,
        1,
        NOW(),
        NOW(),
        0
    );
END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table sys_user
-- ----------------------------
DROP TRIGGER IF EXISTS `trg_sync_user_info_after_update`;
delimiter ;;
CREATE TRIGGER `trg_sync_user_info_after_update` AFTER UPDATE ON `sys_user` FOR EACH ROW BEGIN
    -- 只有当 realName 或 phone 发生变化时才同步
    IF OLD.real_name != NEW.real_name OR OLD.phone != NEW.phone THEN
        -- 更新已存在的 user_information 记录
        UPDATE user_information 
        SET receiver = NEW.real_name,
            phone = NEW.phone,
            updated_time = NOW()
        WHERE user_id = NEW.id 
          AND deleted = 0;
        
        -- 如果不存在记录，则创建新记录
        IF ROW_COUNT() = 0 THEN
            INSERT INTO user_information (
                user_id, 
                receiver, 
                phone, 
                is_default, 
                created_time, 
                updated_time, 
                deleted
            ) VALUES (
                NEW.id,
                NEW.real_name,
                NEW.phone,
                1,
                NOW(),
                NOW(),
                0
            );
        END IF;
    END IF;
END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table sys_user
-- ----------------------------
DROP TRIGGER IF EXISTS `tri_sys_user_update_sync_info`;
delimiter ;;
CREATE TRIGGER `tri_sys_user_update_sync_info` AFTER UPDATE ON `sys_user` FOR EACH ROW BEGIN
    UPDATE user_information
    SET 
        phone = NEW.phone,
        receiver = NEW.real_name,
        updated_time = NOW()
    WHERE user_id = NEW.id;
END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table sys_user
-- ----------------------------
DROP TRIGGER IF EXISTS `trg_sync_user_info_after_delete`;
delimiter ;;
CREATE TRIGGER `trg_sync_user_info_after_delete` AFTER DELETE ON `sys_user` FOR EACH ROW BEGIN
    UPDATE user_information 
    SET deleted = 1,
        updated_time = NOW()
    WHERE user_id = OLD.id;
END
;;
delimiter ;

SET FOREIGN_KEY_CHECKS = 1;
