/*
 Navicat Premium Data Transfer

 Source Server         : localhost_3306
 Source Server Type    : MySQL
 Source Server Version : 80407 (8.4.7)
 Source Host           : localhost:3306
 Source Schema         : fitness_club

 Target Server Type    : MySQL
 Target Server Version : 80407 (8.4.7)
 File Encoding         : 65001

 Date: 31/12/2025 10:22:24
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for cache
-- ----------------------------
DROP TABLE IF EXISTS `cache`;
CREATE TABLE `cache`  (
  `key` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cache
-- ----------------------------

-- ----------------------------
-- Table structure for cache_locks
-- ----------------------------
DROP TABLE IF EXISTS `cache_locks`;
CREATE TABLE `cache_locks`  (
  `key` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cache_locks
-- ----------------------------

-- ----------------------------
-- Table structure for courses
-- ----------------------------
DROP TABLE IF EXISTS `courses`;
CREATE TABLE `courses`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `instructor` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `schedule` datetime NOT NULL,
  `max_participants` int NOT NULL DEFAULT 0,
  `current_participants` int NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of courses
-- ----------------------------
INSERT INTO `courses` VALUES (1, '瑜伽入门', '适合初学者的瑜伽课程，学习基本体式和呼吸方法', '张教练', '2025-12-31 09:00:00', 15, 1, '2025-12-30 10:37:32', '2025-12-30 11:35:43');
INSERT INTO `courses` VALUES (2, '力量训练', '全面的力量训练课程，增强肌肉力量和耐力', '李教练', '2025-12-31 18:00:00', 10, 1, '2025-12-30 10:37:32', '2025-12-31 00:16:46');
INSERT INTO `courses` VALUES (3, '有氧舞蹈', '有趣的有氧舞蹈课程，燃烧脂肪，提升心肺功能', '王教练', '2026-01-01 19:00:00', 20, 0, '2025-12-30 10:37:32', '2025-12-30 12:00:42');
INSERT INTO `courses` VALUES (4, '普拉提', '核心力量训练，改善体态，增强身体稳定性', '刘教练', '2026-01-02 17:00:00', 12, 0, '2025-12-30 10:37:32', '2025-12-30 12:00:52');
INSERT INTO `courses` VALUES (5, '动感单车', '高强度有氧运动，燃烧卡路里，提升心肺功能', '陈教练', '2026-01-03 18:30:00', 18, 0, '2025-12-30 10:37:32', '2025-12-30 12:38:56');
INSERT INTO `courses` VALUES (6, '拳击训练', '全身力量训练，提高协调性和反应能力', '赵教练', '2026-01-04 20:00:00', 8, 0, '2025-12-30 10:37:32', '2025-12-30 10:37:32');
INSERT INTO `courses` VALUES (7, '游泳基础', '学习标准游泳姿势，提升水感和呼吸技巧', '孙教练', '2026-01-05 10:00:00', 6, 0, '2025-12-30 10:37:32', '2025-12-30 10:37:32');
INSERT INTO `courses` VALUES (8, '拉伸放松', '专业拉伸课程，缓解肌肉紧张，促进恢复', '周教练', '2026-01-06 16:30:00', 15, 0, '2025-12-30 10:37:32', '2025-12-30 10:37:32');
INSERT INTO `courses` VALUES (9, 'HIIT高强度训练', '短时间内高效燃脂，提升体能和代谢', '吴教练', '2025-12-31 19:30:00', 12, 0, '2025-12-30 10:37:32', '2025-12-30 10:37:32');
INSERT INTO `courses` VALUES (10, '核心力量训练', '专注核心肌群训练，提升身体稳定性', '郑教练', '2026-01-01 17:00:00', 10, 0, '2025-12-30 10:37:32', '2025-12-30 10:37:32');

-- ----------------------------
-- Table structure for failed_jobs
-- ----------------------------
DROP TABLE IF EXISTS `failed_jobs`;
CREATE TABLE `failed_jobs`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `failed_jobs_uuid_unique`(`uuid`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of failed_jobs
-- ----------------------------

-- ----------------------------
-- Table structure for job_batches
-- ----------------------------
DROP TABLE IF EXISTS `job_batches`;
CREATE TABLE `job_batches`  (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `cancelled_at` int NULL DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of job_batches
-- ----------------------------

-- ----------------------------
-- Table structure for jobs
-- ----------------------------
DROP TABLE IF EXISTS `jobs`;
CREATE TABLE `jobs`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `queue` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED NULL DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `jobs_queue_index`(`queue`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of jobs
-- ----------------------------

-- ----------------------------
-- Table structure for members
-- ----------------------------
DROP TABLE IF EXISTS `members`;
CREATE TABLE `members`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `membership_start_date` date NOT NULL,
  `membership_end_date` date NOT NULL,
  `member_type` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `user_id` bigint UNSIGNED NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `members_email_unique`(`email`) USING BTREE,
  INDEX `members_user_id_foreign`(`user_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 12 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of members
-- ----------------------------
INSERT INTO `members` VALUES (1, '张三', 'zhangsan@example.com', '13800138001', '2025-12-30', '2026-02-06', '年卡会员', '2025-12-30 10:37:32', '2025-12-30 12:25:47', 3);
INSERT INTO `members` VALUES (2, '李四', 'lisi@example.com', '13800138002', '2025-11-15', '2026-11-15', '年卡会员', '2025-12-30 10:37:32', '2025-12-30 10:37:32', NULL);
INSERT INTO `members` VALUES (3, '王五', 'wangwu@example.com', '13800138003', '2025-10-31', '2026-10-31', '年卡会员', '2025-12-30 10:37:32', '2025-12-30 10:37:32', NULL);
INSERT INTO `members` VALUES (4, '赵六', 'zhaoliu@example.com', '13800138004', '2025-12-15', '2026-12-15', '季卡会员', '2025-12-30 10:37:32', '2025-12-30 10:37:32', NULL);
INSERT INTO `members` VALUES (5, '钱七', 'qianqi@example.com', '13800138005', '2025-10-01', '2026-10-01', '年卡会员', '2025-12-30 10:37:32', '2025-12-30 10:37:32', NULL);
INSERT INTO `members` VALUES (6, '孙八', 'sunba@example.com', '13800138006', '2025-09-01', '2026-09-01', '年卡会员', '2025-12-30 10:37:32', '2025-12-30 10:37:32', NULL);
INSERT INTO `members` VALUES (7, '周九', 'zhoujiu@example.com', '13800138007', '2025-12-10', '2026-12-10', '月卡会员', '2025-12-30 10:37:32', '2025-12-30 10:37:32', NULL);
INSERT INTO `members` VALUES (8, '吴十', 'wushi@example.com', '13800138008', '2025-12-05', '2026-12-05', '季卡会员', '2025-12-30 10:37:32', '2025-12-30 10:37:32', NULL);
INSERT INTO `members` VALUES (9, '郑一', 'zhengyi@example.com', '13800138009', '2025-10-16', '2026-10-16', '年卡会员', '2025-12-30 10:37:32', '2025-12-30 10:37:32', NULL);
INSERT INTO `members` VALUES (10, '陈二', 'chener@example.com', '13800138010', '2025-12-20', '2026-12-20', '月卡会员', '2025-12-30 10:37:32', '2025-12-30 10:37:32', NULL);
INSERT INTO `members` VALUES (11, '12345678', '12345678@qq.com', NULL, '2025-12-30', '2026-12-30', '普通会员', '2025-12-30 12:38:16', '2025-12-30 12:38:16', 5);

-- ----------------------------
-- Table structure for migrations
-- ----------------------------
DROP TABLE IF EXISTS `migrations`;
CREATE TABLE `migrations`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `migration` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 19 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of migrations
-- ----------------------------
INSERT INTO `migrations` VALUES (10, '0001_01_01_000000_create_users_table', 1);
INSERT INTO `migrations` VALUES (11, '0001_01_01_000001_create_cache_table', 1);
INSERT INTO `migrations` VALUES (12, '0001_01_01_000002_create_jobs_table', 1);
INSERT INTO `migrations` VALUES (13, '2025_12_29_005721_create_reservations_table', 1);
INSERT INTO `migrations` VALUES (14, '2025_12_29_005903_create_fitness_tables', 1);
INSERT INTO `migrations` VALUES (15, '2025_12_29_015158_add_unique_indexes', 1);
INSERT INTO `migrations` VALUES (16, '2025_12_29_020422_create_personal_access_tokens_table', 1);
INSERT INTO `migrations` VALUES (17, '2025_12_29_030120_add_user_id_to_members_table', 1);
INSERT INTO `migrations` VALUES (18, '2025_12_30_012451_add_role_to_users_table', 1);

-- ----------------------------
-- Table structure for password_reset_tokens
-- ----------------------------
DROP TABLE IF EXISTS `password_reset_tokens`;
CREATE TABLE `password_reset_tokens`  (
  `email` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of password_reset_tokens
-- ----------------------------

-- ----------------------------
-- Table structure for personal_access_tokens
-- ----------------------------
DROP TABLE IF EXISTS `personal_access_tokens`;
CREATE TABLE `personal_access_tokens`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `personal_access_tokens_token_unique`(`token`) USING BTREE,
  INDEX `personal_access_tokens_tokenable_type_tokenable_id_index`(`tokenable_type`, `tokenable_id`) USING BTREE,
  INDEX `personal_access_tokens_expires_at_index`(`expires_at`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of personal_access_tokens
-- ----------------------------

-- ----------------------------
-- Table structure for reservations
-- ----------------------------
DROP TABLE IF EXISTS `reservations`;
CREATE TABLE `reservations`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint UNSIGNED NOT NULL,
  `course_id` bigint UNSIGNED NOT NULL,
  `reservation_date` datetime NOT NULL,
  `status` enum('pending','confirmed','cancelled') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `reservations_user_id_course_id_unique`(`user_id`, `course_id`) USING BTREE,
  INDEX `reservations_course_id_foreign`(`course_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 18 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Fixed;

-- ----------------------------
-- Records of reservations
-- ----------------------------
INSERT INTO `reservations` VALUES (1, 1, 1, '2025-12-30 10:37:32', 'confirmed', '2025-12-30 10:37:32', '2025-12-30 10:37:32');
INSERT INTO `reservations` VALUES (2, 2, 2, '2025-12-30 10:37:32', 'confirmed', '2025-12-30 10:37:32', '2025-12-30 10:37:32');
INSERT INTO `reservations` VALUES (13, 3, 3, '2025-12-30 12:00:42', 'confirmed', '2025-12-30 12:00:42', '2025-12-30 12:00:42');
INSERT INTO `reservations` VALUES (4, 4, 4, '2025-12-30 10:37:32', 'confirmed', '2025-12-30 10:37:32', '2025-12-30 10:37:32');
INSERT INTO `reservations` VALUES (16, 5, 5, '2025-12-30 12:38:56', 'confirmed', '2025-12-30 12:38:56', '2025-12-30 12:38:56');
INSERT INTO `reservations` VALUES (6, 6, 6, '2025-12-30 10:37:32', 'confirmed', '2025-12-30 10:37:32', '2025-12-30 10:37:32');
INSERT INTO `reservations` VALUES (7, 7, 7, '2025-12-30 10:37:32', 'confirmed', '2025-12-30 10:37:32', '2025-12-30 10:37:32');
INSERT INTO `reservations` VALUES (8, 8, 8, '2025-12-30 10:37:32', 'confirmed', '2025-12-30 10:37:32', '2025-12-30 10:37:32');
INSERT INTO `reservations` VALUES (9, 9, 9, '2025-12-30 10:37:32', 'confirmed', '2025-12-30 10:37:32', '2025-12-30 10:37:32');
INSERT INTO `reservations` VALUES (10, 10, 10, '2025-12-30 10:37:32', 'confirmed', '2025-12-30 10:37:32', '2025-12-30 10:37:32');
INSERT INTO `reservations` VALUES (11, 3, 1, '2025-12-30 11:35:43', 'confirmed', '2025-12-30 11:35:43', '2025-12-30 11:35:43');
INSERT INTO `reservations` VALUES (12, 3, 2, '2025-12-30 11:55:07', 'confirmed', '2025-12-30 11:55:07', '2025-12-30 11:55:07');

-- ----------------------------
-- Table structure for sessions
-- ----------------------------
DROP TABLE IF EXISTS `sessions`;
CREATE TABLE `sessions`  (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED NULL DEFAULT NULL,
  `ip_address` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `user_agent` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `sessions_user_id_index`(`user_id`) USING BTREE,
  INDEX `sessions_last_activity_index`(`last_activity`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sessions
-- ----------------------------
INSERT INTO `sessions` VALUES ('cbl37NYD60MzCG5VOnkG0bowKdbW80SZCnVh8hCk', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoic3JPaDJPWlFhVE5YTHFBYWNOUUh0cnd6c2twdHF0VDdsdk9mWUVLOSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMS90cmFuc2FjdGlvbnMiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO30=', 1767140287);

-- ----------------------------
-- Table structure for transactions
-- ----------------------------
DROP TABLE IF EXISTS `transactions`;
CREATE TABLE `transactions`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint UNSIGNED NOT NULL,
  `member_id` bigint UNSIGNED NOT NULL,
  `type` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` decimal(10, 2) NOT NULL,
  `description` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `transactions_user_id_foreign`(`user_id`) USING BTREE,
  INDEX `transactions_member_id_foreign`(`member_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of transactions
-- ----------------------------
INSERT INTO `transactions` VALUES (1, 1, 1, 'membership_fee', 2999.00, '年卡会员费用', '2025-12-30 10:37:32', '2025-12-30 10:37:32');
INSERT INTO `transactions` VALUES (2, 2, 2, 'membership_fee', 999.00, '季卡会员费用', '2025-12-30 10:37:32', '2025-12-30 10:37:32');
INSERT INTO `transactions` VALUES (3, 3, 3, 'personal_training', 1200.00, '私教课程费用', '2025-12-30 10:37:32', '2025-12-30 10:37:32');
INSERT INTO `transactions` VALUES (4, 4, 4, 'membership_fee', 299.00, '月卡会员费用', '2025-12-30 10:37:32', '2025-12-30 10:37:32');
INSERT INTO `transactions` VALUES (5, 5, 5, 'group_class', 199.00, '团体课程费用', '2025-12-30 10:37:32', '2025-12-30 10:37:32');
INSERT INTO `transactions` VALUES (6, 1, 6, 'membership_fee', 2999.00, '年卡会员费用', '2025-12-30 10:37:32', '2025-12-31 00:18:07');
INSERT INTO `transactions` VALUES (7, 7, 7, 'swimming_fee', 399.00, '游泳年卡费用', '2025-12-30 10:37:32', '2025-12-30 10:37:32');
INSERT INTO `transactions` VALUES (8, 8, 8, 'membership_fee', 999.00, '季卡会员费用', '2025-12-30 10:37:32', '2025-12-30 10:37:32');
INSERT INTO `transactions` VALUES (9, 9, 9, 'yoga_class', 599.00, '瑜伽课程费用', '2025-12-30 10:37:32', '2025-12-30 10:37:32');
INSERT INTO `transactions` VALUES (10, 10, 10, 'membership_fee', 299.00, '月卡会员费用', '2025-12-30 10:37:32', '2025-12-30 10:37:32');

-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `users_email_unique`(`email`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of users
-- ----------------------------
INSERT INTO `users` VALUES (1, '管理员', 'admin@example.com', 'admin', NULL, '$2y$12$/U8nYMTvoOZ6LWHHVbGb1.2S4iwtZ.Sod.DkAGAyrmvhw8lspmTum', NULL, '2025-12-30 10:37:31', '2025-12-30 10:37:31');
INSERT INTO `users` VALUES (2, '测试用户', 'user@example.com', 'customer', NULL, '$2y$12$7KxdFePTkgYzLrolz6xSwu9PsPljoq34zy7DgSh9wearH7l9eubIq', NULL, '2025-12-30 10:37:32', '2025-12-30 10:37:32');
INSERT INTO `users` VALUES (3, '张三', 'zhangsan@example.com', 'customer', NULL, '$2y$12$Sha6mv1u6Z5BNMv8RxLqh..vD2B0w87Ym8cnWItIiqsAJ4uSDu4DG', NULL, '2025-12-30 10:37:32', '2025-12-30 10:37:32');
INSERT INTO `users` VALUES (4, '李管理员', 'liadmin@example.com', 'admin', NULL, '$2y$12$Kzf8AEh2je2.dF71plctN.Q8qQXoiZ6hJ1AKS/fsRF7IrfFn17gwi', NULL, '2025-12-30 10:37:32', '2025-12-30 10:37:32');
INSERT INTO `users` VALUES (5, '12345678', '12345678@qq.com', 'customer', NULL, '$2y$12$dq0TsBX7ny4XeXPg.az/kOMNTB3kWwFUdLJFhGWdeDv/Thmt.d7nq', NULL, '2025-12-30 12:38:00', '2025-12-30 12:38:00');

SET FOREIGN_KEY_CHECKS = 1;
