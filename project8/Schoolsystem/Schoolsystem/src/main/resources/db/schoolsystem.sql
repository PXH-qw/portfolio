/*
 Navicat Premium Dump SQL

 Source Server         : c240
 Source Server Type    : MySQL
 Source Server Version : 80043 (8.0.43)
 Source Host           : localhost:3306
 Source Schema         : schoolsystem

 Target Server Type    : MySQL
 Target Server Version : 80043 (8.0.43)
 File Encoding         : 65001

 Date: 22/11/2025 21:25:26
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for classes
-- ----------------------------
DROP TABLE IF EXISTS `classes`;
CREATE TABLE `classes`  (
  `cid` int NOT NULL AUTO_INCREMENT,
  `cname` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `cdescript` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  PRIMARY KEY (`cid`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 31 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of classes
-- ----------------------------
INSERT INTO `classes` VALUES (1, '一年级一班', '小学一年级的第一个班级');
INSERT INTO `classes` VALUES (2, '一年级二班', '小学一年级的第二个班级');
INSERT INTO `classes` VALUES (3, '二年级一班', '小学二年级的第一个班级');
INSERT INTO `classes` VALUES (4, '二年级二班', '小学二年级的第二个班级');
INSERT INTO `classes` VALUES (5, '三年级一班', '小学三年级的第一个班级');
INSERT INTO `classes` VALUES (6, '三年级二班', '小学三年级的第二个班级');
INSERT INTO `classes` VALUES (7, '四年级一班', '小学四年级的第一个班级');
INSERT INTO `classes` VALUES (8, '四年级二班', '小学四年级的第二个班级');
INSERT INTO `classes` VALUES (9, '五年级一班', '小学五年级的第一个班级');
INSERT INTO `classes` VALUES (10, '五年级二班', '小学五年级的第二个班级');
INSERT INTO `classes` VALUES (11, '六年级一班', '小学六年级的第一个班级');
INSERT INTO `classes` VALUES (12, '六年级二班', '小学六年级的第二个班级');
INSERT INTO `classes` VALUES (13, '初一一班', '初中一年级的第一个班级');
INSERT INTO `classes` VALUES (14, '初一二班', '初中一年级的第二个班级');
INSERT INTO `classes` VALUES (15, '初二一班', '初中二年级的第一个班级');
INSERT INTO `classes` VALUES (16, '初二二班', '初中二年级的第二个班级');
INSERT INTO `classes` VALUES (17, '初三一班', '初中三年级的第一个班级');
INSERT INTO `classes` VALUES (18, '初三二班', '初中三年级的第二个班级');
INSERT INTO `classes` VALUES (19, '高一一班', '高中一年级的第一个班级');
INSERT INTO `classes` VALUES (20, '高一二班', '高中一年级的第二个班级');
INSERT INTO `classes` VALUES (21, '高二一班', '高中二年级的第一个班级');
INSERT INTO `classes` VALUES (22, '高二二班', '高中二年级的第二个班级');
INSERT INTO `classes` VALUES (23, '高三一班', '高中三年级的第一个班级');
INSERT INTO `classes` VALUES (24, '高三二班', '高中三年级的第二个班级');
INSERT INTO `classes` VALUES (25, '计算机专业一班', '计算机科学技术专业本科班级');
INSERT INTO `classes` VALUES (26, '计算机专业二班', '计算机科学技术专业本科班级');
INSERT INTO `classes` VALUES (27, '数学专业一班', '数学与应用数学专业本科班级');
INSERT INTO `classes` VALUES (28, '英语专业一班', '英语语言文学专业本科班级');
INSERT INTO `classes` VALUES (29, '物理专业一班', '物理学专业本科班级');
INSERT INTO `classes` VALUES (30, '化学专业一班', '化学专业本科班级');

-- ----------------------------
-- Table structure for com
-- ----------------------------
DROP TABLE IF EXISTS `com`;
CREATE TABLE `com`  (
  `comid` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `classname` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `comask` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `asktime` datetime NULL DEFAULT NULL,
  `comrepl` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `repltime` datetime NULL DEFAULT NULL,
  `replname` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`comid`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 32 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of com
-- ----------------------------
INSERT INTO `com` VALUES (1, '学生001', '一年级一班', '老师，我不太理解数学中的分数概念，能再讲一遍吗？', '2025-10-01 09:30:00', '分数是表示一个数是另一个数的几分之几的数，比如1/2表示一个整体被分成两份取其中一份。', '2025-10-01 10:15:00', '张老师');
INSERT INTO `com` VALUES (2, '学生002', '一年级一班', '英语单词总是记不住，有什么好方法吗？', '2025-10-02 14:20:00', '可以尝试使用联想记忆法，把单词和熟悉的图像或故事联系起来。', '2025-10-02 15:45:00', '李老师');
INSERT INTO `com` VALUES (3, '学生003', '一年级二班', '物理中的力的概念很抽象，能举些生活中的例子吗？', '2025-10-03 11:10:00', '推拉物品、重力使物体下落、磁铁吸引铁制品等都是力的作用。', '2025-10-03 13:20:00', '王老师');
INSERT INTO `com` VALUES (4, '学生004', '一年级二班', '化学实验中需要注意哪些安全事项？', '2025-10-04 16:05:00', '必须佩戴护目镜和手套，严格按照实验步骤操作，注意化学品的存放和处理。', '2025-10-04 17:30:00', '赵老师');
INSERT INTO `com` VALUES (5, '学生005', '二年级一班', '生物课上说的细胞有什么作用？', '2025-10-05 08:45:00', '细胞是生物体的基本单位，负责执行各种生命活动，如新陈代谢、生长繁殖等。', '2025-10-05 10:10:00', '陈老师');
INSERT INTO `com` VALUES (6, '学生006', '二年级一班', '历史课上的朝代顺序容易搞混怎么办？', '2025-10-06 13:15:00', '可以制作时间轴图表，通过视觉化的方式来记忆朝代顺序。', '2025-10-06 14:40:00', '刘老师');
INSERT INTO `com` VALUES (7, '学生007', '二年级二班', '地理课上的气候类型有哪些？', '2025-10-07 09:50:00', '主要有热带、亚热带、温带、寒带等气候类型，每种气候都有其特点。', '2025-10-07 11:25:00', '杨老师');
INSERT INTO `com` VALUES (8, '学生008', '二年级二班', '计算机编程难学吗？', '2025-10-08 15:30:00', '编程需要逻辑思维，但通过练习和项目实践会逐渐掌握。', '2025-10-08 16:45:00', '黄老师');
INSERT INTO `com` VALUES (9, '学生009', '三年级一班', '美术课上如何构图才好看？', '2025-10-09 10:20:00', '可以运用三分法、对称、对比等构图原则来设计画面布局。', '2025-10-09 12:00:00', '周老师');
INSERT INTO `com` VALUES (10, '学生010', '三年级一班', '体育锻炼多长时间合适？', '2025-10-10 14:10:00', '每次锻炼30-60分钟为宜，注意热身和拉伸。', '2025-10-10 15:30:00', '吴老师');
INSERT INTO `com` VALUES (11, '学生011', '三年级二班', '音乐中的节拍怎么数？', '2025-10-11 11:40:00', '可以跟着音乐用手拍打或点头来感受节拍，4/4拍就是每小节四拍。', '2025-10-11 13:05:00', '徐老师');
INSERT INTO `com` VALUES (12, '学生012', '三年级二班', '心理学能帮助我们什么？', '2025-10-12 16:25:00', '心理学帮助我们了解自己和他人的行为，改善人际关系，提高生活质量。', '2025-10-12 17:50:00', '孙老师');
INSERT INTO `com` VALUES (13, '学生013', '四年级一班', '经济中的供需关系是什么？', '2025-10-13 09:15:00', '供给是指商家愿意提供的商品数量，需求是指消费者愿意购买的数量，两者影响价格。', '2025-10-13 10:40:00', '胡老师');
INSERT INTO `com` VALUES (14, '学生014', '四年级一班', '哲学有什么用处？', '2025-10-14 14:50:00', '哲学帮助我们思考人生意义，培养批判性思维，提升分析问题的能力。', '2025-10-14 16:15:00', '朱老师');
INSERT INTO `com` VALUES (15, '学生015', '四年级二班', '写作文时没有思路怎么办？', '2025-10-15 11:30:00', '可以先列提纲，整理思路，或者从身边的小事入手寻找灵感。', '2025-10-15 12:55:00', '马老师');
INSERT INTO `com` VALUES (16, '学生016', '四年级二班', '环境保护我们可以做什么？', '2025-10-16 15:40:00', '节约用水用电、垃圾分类、减少使用一次性用品、绿色出行等。', '2025-10-16 17:05:00', '郭老师');
INSERT INTO `com` VALUES (17, '学生017', '五年级一班', '天文学研究什么内容？', '2025-10-17 10:05:00', '天文学研究宇宙中的天体，如恒星、行星、星系等的性质和演化规律。', '2025-10-17 11:30:00', '何老师');
INSERT INTO `com` VALUES (18, '学生018', '五年级一班', '社会调查要注意什么？', '2025-10-18 13:40:00', '要确保调查对象的代表性，问题设计要客观，数据收集要真实可靠。', '2025-10-18 15:05:00', '林老师');
INSERT INTO `com` VALUES (19, '学生019', '五年级二班', '政治课学的理论在生活中有什么用？', '2025-10-19 16:15:00', '帮助我们理解国家制度，参与社会事务，维护自身权益。', '2025-10-19 17:40:00', '高老师');
INSERT INTO `com` VALUES (20, '学生020', '五年级二班', '法律和我们有什么关系？', '2025-10-20 09:50:00', '法律保护我们的权利，规范我们的行为，维护社会秩序。', '2025-10-20 11:15:00', '邓老师');
INSERT INTO `com` VALUES (21, '学生021', '六年级一班', '教育学对当老师有什么帮助？', '2025-10-21 14:25:00', '教育学提供教学理论和方法指导，帮助老师更好地进行教学设计和课堂管理。', '2025-10-21 15:50:00', '丁老师');
INSERT INTO `com` VALUES (22, '学生022', '六年级一班', '语言学研究哪些方面？', '2025-10-22 11:00:00', '语言学研究语言的结构、发展、功能以及语言与社会、心理等方面的关系。', '2025-10-22 12:25:00', '郑老师');
INSERT INTO `com` VALUES (23, '学生023', '六年级二班', '统计学在日常生活中有哪些应用？', '2025-10-23 15:35:00', '市场调研、民意调查、质量控制、风险评估等都需要用到统计学方法。', '2025-10-23 17:00:00', '许老师');
INSERT INTO `com` VALUES (24, '学生024', '六年级二班', '工程学主要做什么？', '2025-10-24 10:30:00', '工程学应用科学知识解决实际问题，设计和建造各种设施和产品。', '2025-10-24 11:55:00', '冯老师');
INSERT INTO `com` VALUES (25, '学生025', '初一一班', '材料科学对科技发展有什么意义？', '2025-10-25 14:05:00', '新材料的发现和应用推动科技进步，如半导体材料促进了电子工业发展。', '2025-10-25 15:30:00', '韩老师');
INSERT INTO `com` VALUES (26, '学生026', '初一一班', '建筑学需要学习哪些知识？', '2025-10-26 09:40:00', '需要学习设计、结构、材料、环境、历史等多方面的知识。', '2025-10-26 11:05:00', '曹老师');
INSERT INTO `com` VALUES (27, '学生027', '初一二班', '医学影像技术有什么作用？', '2025-10-27 16:20:00', '帮助医生诊断疾病，观察治疗效果，是现代医学的重要工具。', '2025-10-27 17:45:00', '彭老师');
INSERT INTO `com` VALUES (28, '学生028', '初一二班', '农学如何解决粮食问题？', '2025-10-28 13:10:00', '通过育种技术、病虫害防治、科学种植等方法提高农作物产量和质量。', '2025-10-28 14:35:00', '曾老师');
INSERT INTO `com` VALUES (29, '学生029', '初二一班', '商学中的市场营销学什么？', '2025-10-29 11:55:00', '学习市场分析、消费者行为、品牌管理、销售渠道等商业运作知识。', '2025-10-29 13:20:00', '肖老师');
INSERT INTO `com` VALUES (30, '学生030', '初二一班', '传播学在新媒体时代有什么特点？', '2025-10-30 15:50:00', '传播速度更快、范围更广、互动性更强，但也面临信息过载和虚假信息等问题。', '2025-10-30 17:15:00', '田老师');
INSERT INTO `com` VALUES (31, '小吴', '计算机专业一班', '你好', '2025-11-22 13:13:30', '你好', '2025-11-22 13:13:51', '教师');

-- ----------------------------
-- Table structure for course
-- ----------------------------
DROP TABLE IF EXISTS `course`;
CREATE TABLE `course`  (
  `cid` int NOT NULL AUTO_INCREMENT,
  `ctitle` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `ccontent` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `efile` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`cid`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 31 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of course
-- ----------------------------
INSERT INTO `course` VALUES (1, '数学基础', '数学是研究数量、结构、变化、空间以及信息等概念的一门学科', '/files/math_basic.pdf');
INSERT INTO `course` VALUES (2, '英语语法', '英语语法是英语学习的重要组成部分，包括词法和句法', '/files/english_grammar.pdf');
INSERT INTO `course` VALUES (3, '物理力学', '力学是物理学的一个分支，研究物体在力的作用下的运动规律', '/files/physics_mechanics.pdf');
INSERT INTO `course` VALUES (4, '化学元素', '化学元素是构成物质的基本单位，目前已知的元素有118种', '/files/chemistry_elements.pdf');
INSERT INTO `course` VALUES (5, '生物细胞', '细胞是生物体的基本结构和功能单位', '/files/biology_cells.pdf');
INSERT INTO `course` VALUES (6, '历史朝代', '中国历史朝代顺序：夏、商、周、秦、汉、三国、晋、南北朝、隋、唐、宋、元、明、清', '/files/history_dynasties.pdf');
INSERT INTO `course` VALUES (7, '地理气候', '气候是指某一地区长时间内的天气平均状况', '/files/geography_climate.pdf');
INSERT INTO `course` VALUES (8, '计算机编程', '编程是编写程序的简称，就是让计算机为解决某个问题而使用某种程序设计语言编写程序代码', '/files/computer_programming.pdf');
INSERT INTO `course` VALUES (9, '艺术绘画', '绘画是一种在二维平面上创造视觉形象的艺术形式', '/files/art_painting.pdf');
INSERT INTO `course` VALUES (10, '体育运动', '体育运动是指通过身体活动的方式进行的竞技或健身活动', '/files/sports_exercise.pdf');
INSERT INTO `course` VALUES (11, '音乐乐理', '乐理是学习音乐的基础理论知识', '/files/music_theory.pdf');
INSERT INTO `course` VALUES (12, '心理学认知', '认知心理学研究人类如何获取、存储、处理和使用信息', '/files/psychology_cognition.pdf');
INSERT INTO `course` VALUES (13, '经济学市场', '市场经济是一种以市场机制为基础配置资源的经济体制', '/files/economics_market.pdf');
INSERT INTO `course` VALUES (14, '哲学逻辑', '逻辑学是研究推理和论证的哲学分支', '/files/philosophy_logic.pdf');
INSERT INTO `course` VALUES (15, '文学诗歌', '诗歌是一种抒情言志的文学体裁', '/files/literature_poetry.pdf');
INSERT INTO `course` VALUES (16, '环境生态', '生态学是研究生物与其环境相互关系的科学', '/files/environment_ecology.pdf');
INSERT INTO `course` VALUES (17, '天文星系', '星系是由恒星、行星、星云、星际物质等组成的天体系统', '/files/astronomy_galaxies.pdf');
INSERT INTO `course` VALUES (18, '社会文化', '文化是人类在社会历史发展过程中所创造的物质财富和精神财富的总和', '/files/sociology_culture.pdf');
INSERT INTO `course` VALUES (19, '政治制度', '政治制度是指在特定社会中，统治阶级通过组织政权以实现其政治统治的原则和方式的总和', '/files/politics_system.pdf');
INSERT INTO `course` VALUES (20, '法律基础', '法律是由国家制定或认可并以国家强制力保证实施的，反映由特定物质生活条件所决定的统治阶级意志的规范体系', '/files/law_basics.pdf');
INSERT INTO `course` VALUES (21, '教育方法', '教育方法是教师在教学过程中为完成教学任务、实现教学目的所采用的办法', '/files/education_methods.pdf');
INSERT INTO `course` VALUES (22, '语言文字', '语言文字是人类最重要的交际工具和信息载体', '/files/language_text.pdf');
INSERT INTO `course` VALUES (23, '统计概率', '概率统计是研究随机现象数量规律的数学分支', '/files/statistics_probability.pdf');
INSERT INTO `course` VALUES (24, '工程材料', '工程材料是用于制造各类工程构件和机械零件的材料', '/files/engineering_materials.pdf');
INSERT INTO `course` VALUES (25, '材料金属', '金属材料是工业生产中应用最广泛的一类材料', '/files/materials_metal.pdf');
INSERT INTO `course` VALUES (26, '建筑结构', '建筑结构是指在建筑物中，由各种构件组成的能够承受各种作用的体系', '/files/architecture_structure.pdf');
INSERT INTO `course` VALUES (27, '医学解剖', '解剖学是涉及生命体的结构和组织的生物学分支学科', '/files/medicine_anatomy.pdf');
INSERT INTO `course` VALUES (28, '农学种植', '种植业是农业的主要组成部分之一', '/files/agronomy_planting.pdf');
INSERT INTO `course` VALUES (29, '商学管理', '管理学是研究管理活动基本规律和一般方法的科学', '/files/business_management.pdf');
INSERT INTO `course` VALUES (30, '传播媒体', '媒体是指传播信息的媒介，包括传统媒体和新媒体', '/files/communication_media.pdf');

-- ----------------------------
-- Table structure for experiment
-- ----------------------------
DROP TABLE IF EXISTS `experiment`;
CREATE TABLE `experiment`  (
  `eid` int NOT NULL AUTO_INCREMENT,
  `etitle` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `econtent` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `efile` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`eid`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 31 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of experiment
-- ----------------------------
INSERT INTO `experiment` VALUES (1, '化学实验：酸碱反应', '通过实验观察酸碱中和反应的现象和产物', '/files/exp_chemistry_acidbase.pdf');
INSERT INTO `experiment` VALUES (2, '物理实验：力学定律', '验证牛顿三大运动定律的实验', '/files/exp_physics_mechanics.pdf');
INSERT INTO `experiment` VALUES (3, '生物实验：显微镜使用', '学习显微镜的使用方法并观察细胞结构', '/files/exp_biology_microscope.pdf');
INSERT INTO `experiment` VALUES (4, '计算机实验：编程基础', '学习基础编程语言并编写简单程序', '/files/exp_computer_programming.pdf');
INSERT INTO `experiment` VALUES (5, '数学实验：几何图形', '通过绘图工具研究几何图形的性质', '/files/exp_math_geometry.pdf');
INSERT INTO `experiment` VALUES (6, '英语实验：口语练习', '通过情景对话练习英语口语表达', '/files/exp_english_speaking.pdf');
INSERT INTO `experiment` VALUES (7, '历史实验：文献分析', '分析历史文献并得出相关结论', '/files/exp_history_documents.pdf');
INSERT INTO `experiment` VALUES (8, '地理实验：地图制作', '学习地图绘制的基本方法和技巧', '/files/exp_geography_mapping.pdf');
INSERT INTO `experiment` VALUES (9, '艺术实验：色彩搭配', '研究色彩理论并进行色彩搭配实践', '/files/exp_art_color.pdf');
INSERT INTO `experiment` VALUES (10, '体育实验：体能测试', '进行各项体能测试并分析结果', '/files/exp_sports_fitness.pdf');
INSERT INTO `experiment` VALUES (11, '音乐实验：乐器演奏', '学习乐器演奏技巧并进行表演', '/files/exp_music_instrument.pdf');
INSERT INTO `experiment` VALUES (12, '心理学实验：反应时间', '测试人类反应时间并分析影响因素', '/files/exp_psychology_reaction.pdf');
INSERT INTO `experiment` VALUES (13, '经济学实验：市场模拟', '通过模拟市场交易理解经济规律', '/files/exp_economics_market.pdf');
INSERT INTO `experiment` VALUES (14, '哲学实验：逻辑推理', '通过逻辑游戏训练逻辑思维能力', '/files/exp_philosophy_logic.pdf');
INSERT INTO `experiment` VALUES (15, '文学实验：创作实践', '进行文学创作实践并分享作品', '/files/exp_literature_writing.pdf');
INSERT INTO `experiment` VALUES (16, '环境实验：水质检测', '检测不同水源的水质并分析结果', '/files/exp_environment_water.pdf');
INSERT INTO `experiment` VALUES (17, '天文实验：星空观测', '使用望远镜观测星空并记录天体位置', '/files/exp_astronomy_stars.pdf');
INSERT INTO `experiment` VALUES (18, '社会实验：问卷调查', '设计问卷并进行社会调查分析', '/files/exp_sociology_survey.pdf');
INSERT INTO `experiment` VALUES (19, '政治实验：模拟选举', '通过模拟选举理解政治过程', '/files/exp_politics_election.pdf');
INSERT INTO `experiment` VALUES (20, '法律实验：案例分析', '分析法律案例并进行法庭辩论', '/files/exp_law_case.pdf');
INSERT INTO `experiment` VALUES (21, '教育实验：教学方法', '尝试不同教学方法并比较效果', '/files/exp_education_teaching.pdf');
INSERT INTO `experiment` VALUES (22, '语言实验：方言研究', '研究不同地区的方言特点', '/files/exp_language_dialect.pdf');
INSERT INTO `experiment` VALUES (23, '统计实验：数据分析', '收集数据并进行统计分析', '/files/exp_statistics_analysis.pdf');
INSERT INTO `experiment` VALUES (24, '工程实验：结构测试', '测试不同结构的承重能力', '/files/exp_engineering_structure.pdf');
INSERT INTO `experiment` VALUES (25, '材料实验：硬度测试', '测试不同材料的硬度和性能', '/files/exp_materials_hardness.pdf');
INSERT INTO `experiment` VALUES (26, '建筑实验：模型制作', '制作建筑模型并测试其稳定性', '/files/exp_architecture_model.pdf');
INSERT INTO `experiment` VALUES (27, '医学实验：生理指标', '测量人体各项生理指标并分析', '/files/exp_medicine_physiology.pdf');
INSERT INTO `experiment` VALUES (28, '农学实验：种子发芽', '观察不同条件下种子的发芽情况', '/files/exp_agronomy_seeds.pdf');
INSERT INTO `experiment` VALUES (29, '商学实验：营销策略', '制定并测试不同营销策略的效果', '/files/exp_business_marketing.pdf');
INSERT INTO `experiment` VALUES (30, '传播实验：媒体影响', '研究媒体对公众观点的影响', '/files/exp_communication_media.pdf');

-- ----------------------------
-- Table structure for news
-- ----------------------------
DROP TABLE IF EXISTS `news`;
CREATE TABLE `news`  (
  `nid` int NOT NULL AUTO_INCREMENT,
  `newstitle` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `newscontent` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `newsdate` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`nid`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 31 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of news
-- ----------------------------
INSERT INTO `news` VALUES (1, '人工智能在教育领域的应用', 'AI技术正在改变传统教育模式，个性化学习和智能辅导成为新趋势', '2025-10-01 09:00:00');
INSERT INTO `news` VALUES (2, '在线教育平台用户增长迅速', '疫情期间在线教育需求激增，预计未来几年将持续增长', '2025-10-02 14:30:00');
INSERT INTO `news` VALUES (3, '虚拟现实技术助力实验教学', 'VR技术为学生提供沉浸式学习体验，特别适用于危险或昂贵的实验', '2025-10-03 11:15:00');
INSERT INTO `news` VALUES (4, '编程教育成为基础课程', '越来越多的学校将编程纳入必修课程，培养学生的计算思维', '2025-10-04 16:45:00');
INSERT INTO `news` VALUES (5, 'STEAM教育理念推广', '科学、技术、工程、艺术和数学的跨学科教育模式受到重视', '2025-10-05 10:30:00');
INSERT INTO `news` VALUES (6, '教育大数据分析兴起', '通过分析学生学习数据，为教学改进提供科学依据', '2025-10-06 15:20:00');
INSERT INTO `news` VALUES (7, '智慧校园建设加速', '物联网、云计算等技术在校园管理和服务中的应用越来越广泛', '2025-10-07 08:45:00');
INSERT INTO `news` VALUES (8, '区块链技术在教育认证中的应用', '利用区块链技术确保学历和证书的真实性和不可篡改性', '2025-10-08 13:10:00');
INSERT INTO `news` VALUES (9, '5G技术推动远程教育发展', '5G网络的高速率和低延迟为高质量远程教学提供技术支撑', '2025-10-09 17:30:00');
INSERT INTO `news` VALUES (10, '教育机器人进入课堂', '教育机器人作为教学助手，提供个性化辅导和互动体验', '2025-10-10 12:00:00');
INSERT INTO `news` VALUES (11, '自适应学习系统兴起', '基于人工智能的自适应学习系统能够根据学生能力调整教学内容', '2025-10-11 09:20:00');
INSERT INTO `news` VALUES (12, '混合式教学模式普及', '线上线下相结合的教学模式成为主流，提高教学效果和灵活性', '2025-10-12 14:45:00');
INSERT INTO `news` VALUES (13, '教育游戏化趋势', '将游戏元素融入教学过程，提高学生学习兴趣和参与度', '2025-10-13 11:35:00');
INSERT INTO `news` VALUES (14, '学习分析技术发展', '通过分析学习行为数据，为学生提供学习建议和预警', '2025-10-14 16:10:00');
INSERT INTO `news` VALUES (15, '数字教材广泛应用', '电子教材和多媒体教学资源逐步替代传统纸质教材', '2025-10-15 10:50:00');
INSERT INTO `news` VALUES (16, '智能评估系统发展', 'AI技术在作业批改和考试评估中的应用越来越成熟', '2025-10-16 15:25:00');
INSERT INTO `news` VALUES (17, '教育云平台建设', '基于云计算的教育服务平台为师生提供便捷的资源共享和协作环境', '2025-10-17 08:15:00');
INSERT INTO `news` VALUES (18, '移动学习成为常态', '智能手机和平板电脑使学习不再受时间和地点限制', '2025-10-18 13:40:00');
INSERT INTO `news` VALUES (19, '开放教育资源推广', '免费的在线课程和教学资源为全球学习者提供平等的学习机会', '2025-10-19 18:00:00');
INSERT INTO `news` VALUES (20, '教育信息安全重要性提升', '随着教育数字化进程加快，数据安全和隐私保护成为关注焦点', '2025-10-20 11:30:00');
INSERT INTO `news` VALUES (21, '智能教室建设标准出台', '相关部门发布智能教室建设规范，推动教育信息化标准化发展', '2025-10-21 16:55:00');
INSERT INTO `news` VALUES (22, '教育元宇宙概念兴起', '元宇宙技术在教育领域的应用探索逐步展开', '2025-10-22 09:40:00');
INSERT INTO `news` VALUES (23, '个性化学习路径推荐', '基于大数据和AI技术的学习路径推荐系统帮助学生高效学习', '2025-10-23 14:15:00');
INSERT INTO `news` VALUES (24, '教育物联网应用拓展', '物联网技术在校园设备管理、学生安全等方面发挥重要作用', '2025-10-24 12:20:00');
INSERT INTO `news` VALUES (25, '学习者画像技术成熟', '通过多维度数据分析构建学习者画像，实现精准教学', '2025-10-25 17:50:00');
INSERT INTO `news` VALUES (26, '教育数据治理规范发布', '加强教育数据治理，确保数据安全和合规使用', '2025-10-26 10:25:00');
INSERT INTO `news` VALUES (27, '智能考试系统推广', 'AI监考和自动阅卷技术在各类考试中逐步应用', '2025-10-27 15:40:00');
INSERT INTO `news` VALUES (28, '教育知识图谱建设', '构建学科知识图谱，为智能教学提供知识支撑', '2025-10-28 13:05:00');
INSERT INTO `news` VALUES (29, '教育新基建政策出台', '国家推进教育新基建，加强教育信息化基础设施建设', '2025-10-29 08:50:00');
INSERT INTO `news` VALUES (30, '智慧教育生态体系形成', '整合各类教育技术和资源，构建完整的智慧教育生态系统', '2025-10-30 14:20:00');

-- ----------------------------
-- Table structure for teacher
-- ----------------------------
DROP TABLE IF EXISTS `teacher`;
CREATE TABLE `teacher`  (
  `tid` int NOT NULL AUTO_INCREMENT,
  `tname` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `tpassword` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `tdate` date NULL DEFAULT NULL,
  `tpic` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `tdescript` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `tno` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`tid`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 31 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of teacher
-- ----------------------------
INSERT INTO `teacher` VALUES (1, '张老师', '123456', '1980-01-01', '/images/teacher1.jpg', '数学教师，拥有丰富的教学经验', 'T001');
INSERT INTO `teacher` VALUES (2, '李老师', '123456', '1982-02-02', '/images/teacher2.jpg', '英语教师，海归博士', 'T002');
INSERT INTO `teacher` VALUES (3, '王老师', '123456', '1978-03-03', '/images/teacher3.jpg', '物理教师，市级优秀教师', 'T003');
INSERT INTO `teacher` VALUES (4, '赵老师', '123456', '1985-04-04', '/images/teacher4.jpg', '化学教师，实验技能丰富', 'T004');
INSERT INTO `teacher` VALUES (5, '陈老师', '123456', '1979-05-05', '/images/teacher5.jpg', '生物教师，热爱自然科学研究', 'T005');
INSERT INTO `teacher` VALUES (6, '刘老师', '123456', '1983-06-06', '/images/teacher6.jpg', '历史教师，博学多才', 'T006');
INSERT INTO `teacher` VALUES (7, '杨老师', '123456', '1981-07-07', '/images/teacher7.jpg', '地理教师，实地考察经验丰富', 'T007');
INSERT INTO `teacher` VALUES (8, '黄老师', '123456', '1984-08-08', '/images/teacher8.jpg', '计算机教师，软件工程师背景', 'T008');
INSERT INTO `teacher` VALUES (9, '周老师', '123456', '1977-09-09', '/images/teacher9.jpg', '美术教师，艺术家', 'T009');
INSERT INTO `teacher` VALUES (10, '吴老师', '123456', '1986-10-10', '/images/teacher10.jpg', '体育教师， former职业运动员', 'T010');
INSERT INTO `teacher` VALUES (11, '徐老师', '123456', '1980-11-11', '/images/teacher11.jpg', '音乐教师，音乐学院毕业', 'T011');
INSERT INTO `teacher` VALUES (12, '孙老师', '123456', '1982-12-12', '/images/teacher12.jpg', '心理学教师，心理咨询师', 'T012');
INSERT INTO `teacher` VALUES (13, '胡老师', '123456', '1978-01-13', '/images/teacher13.jpg', '经济学教师，留学博士', 'T013');
INSERT INTO `teacher` VALUES (14, '朱老师', '123456', '1985-02-14', '/images/teacher14.jpg', '哲学教师，思想深邃', 'T014');
INSERT INTO `teacher` VALUES (15, '马老师', '123456', '1979-03-15', '/images/teacher15.jpg', '文学教师，作家', 'T015');
INSERT INTO `teacher` VALUES (16, '郭老师', '123456', '1983-04-16', '/images/teacher16.jpg', '环境科学教师，环保专家', 'T016');
INSERT INTO `teacher` VALUES (17, '何老师', '123456', '1981-05-17', '/images/teacher17.jpg', '天文教师，夜空观测专家', 'T017');
INSERT INTO `teacher` VALUES (18, '林老师', '123456', '1984-06-18', '/images/teacher18.jpg', '社会学教师，田野调查专家', 'T018');
INSERT INTO `teacher` VALUES (19, '高老师', '123456', '1977-07-19', '/images/teacher19.jpg', '政治学教师，政策分析师', 'T019');
INSERT INTO `teacher` VALUES (20, '邓老师', '123456', '1986-08-20', '/images/teacher20.jpg', '法学教师，执业律师', 'T020');
INSERT INTO `teacher` VALUES (21, '丁老师', '123456', '1980-09-21', '/images/teacher21.jpg', '教育学教师，师范院校教授', 'T021');
INSERT INTO `teacher` VALUES (22, '郑老师', '123456', '1982-10-22', '/images/teacher22.jpg', '语言学教师，翻译专家', 'T022');
INSERT INTO `teacher` VALUES (23, '许老师', '123456', '1978-11-23', '/images/teacher23.jpg', '统计学教师，数据分析师', 'T023');
INSERT INTO `teacher` VALUES (24, '冯老师', '123456', '1985-12-24', '/images/teacher24.jpg', '工程力学教师，结构工程师', 'T024');
INSERT INTO `teacher` VALUES (25, '韩老师', '123456', '1979-01-25', '/images/teacher25.jpg', '材料科学教师，研究员', 'T025');
INSERT INTO `teacher` VALUES (26, '曹老师', '123456', '1983-02-26', '/images/teacher26.jpg', '建筑教师，一级建筑师', 'T026');
INSERT INTO `teacher` VALUES (27, '彭老师', '123456', '1981-03-27', '/images/teacher27.jpg', '医学教师，临床医生', 'T027');
INSERT INTO `teacher` VALUES (28, '曾老师', '123456', '1984-04-28', '/images/teacher28.jpg', '农学教师，农业技术专家', 'T028');
INSERT INTO `teacher` VALUES (29, '肖老师', '123456', '1977-05-29', '/images/teacher29.jpg', '商学教师，企业家导师', 'T029');
INSERT INTO `teacher` VALUES (30, '田老师', '123456', '1986-06-30', '/images/teacher30.jpg', '传播学教师，媒体从业者', 'T030');

-- ----------------------------
-- Table structure for test
-- ----------------------------
DROP TABLE IF EXISTS `test`;
CREATE TABLE `test`  (
  `tid` int NOT NULL AUTO_INCREMENT,
  `ttitle` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `tcontent` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  PRIMARY KEY (`tid`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 31 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of test
-- ----------------------------
INSERT INTO `test` VALUES (1, '数学课程介绍', '这是一门关于基础数学的课程，涵盖了代数、几何等内容');
INSERT INTO `test` VALUES (2, '英语课程介绍', '这是一门提升英语听说读写能力的课程');
INSERT INTO `test` VALUES (3, '物理课程介绍', '本课程介绍了经典物理学的基本概念和原理');
INSERT INTO `test` VALUES (4, '化学课程介绍', '学习化学元素、化合物以及反应原理');
INSERT INTO `test` VALUES (5, '生物课程介绍', '探索生命的奥秘，从细胞到生态系统');
INSERT INTO `test` VALUES (6, '历史课程介绍', '了解人类文明的发展历程');
INSERT INTO `test` VALUES (7, '地理课程介绍', '研究地球表面的自然现象和人文景观');
INSERT INTO `test` VALUES (8, '计算机科学导论', '介绍计算机科学的基础知识和编程思维');
INSERT INTO `test` VALUES (9, '艺术欣赏', '培养学生的审美能力和艺术鉴赏力');
INSERT INTO `test` VALUES (10, '体育健康', '促进身体健康，提高运动技能');
INSERT INTO `test` VALUES (11, '音乐理论', '学习音乐基础知识和乐理体系');
INSERT INTO `test` VALUES (12, '心理学入门', '探索人类行为和心理活动的科学');
INSERT INTO `test` VALUES (13, '经济学原理', '理解市场经济运行的基本规律');
INSERT INTO `test` VALUES (14, '哲学思辨', '培养批判性思维和逻辑推理能力');
INSERT INTO `test` VALUES (15, '文学创作', '提升写作技巧和文学表达能力');
INSERT INTO `test` VALUES (16, '环境科学', '关注环境保护和可持续发展');
INSERT INTO `test` VALUES (17, '天文学概论', '探索宇宙的奥秘和星体运行规律');
INSERT INTO `test` VALUES (18, '社会学基础', '研究社会现象和社会关系的学科');
INSERT INTO `test` VALUES (19, '政治学原理', '了解政治理论和政治制度');
INSERT INTO `test` VALUES (20, '法学基础', '学习法律基本知识和法治理念');
INSERT INTO `test` VALUES (21, '教育学概论', '探讨教育规律和教学方法');
INSERT INTO `test` VALUES (22, '语言学导论', '研究语言的本质、结构和发展');
INSERT INTO `test` VALUES (23, '统计学基础', '掌握数据分析和概率统计方法');
INSERT INTO `test` VALUES (24, '工程力学', '学习工程结构受力分析');
INSERT INTO `test` VALUES (25, '材料科学', '了解各种材料的性能和应用');
INSERT INTO `test` VALUES (26, '建筑概论', '介绍建筑设计和城市规划');
INSERT INTO `test` VALUES (27, '医学基础', '普及基础医学知识和健康理念');
INSERT INTO `test` VALUES (28, '农学导论', '了解农业科学和技术发展');
INSERT INTO `test` VALUES (29, '商学原理', '学习商业运作和管理知识');
INSERT INTO `test` VALUES (30, '传播学', '研究信息传播和媒体影响');

-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user`  (
  `uid` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `userpassword` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `usersex` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `userno` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `userdescript` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `class_id` int NULL DEFAULT NULL,
  `upic` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `youxiuok` tinyint(1) NULL DEFAULT 0,
  `checkedok` tinyint(1) NULL DEFAULT 0,
  `classname` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`uid`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 32 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES (1, '学生001', '123456', '男', 'S001', '优秀学生', 1, '/images/student1.jpg', 1, 1, '一年级一班');
INSERT INTO `user` VALUES (2, '学生002', '123456', '女', 'S002', '积极向上', 1, '/images/student2.jpg', 0, 1, '一年级一班');
INSERT INTO `user` VALUES (3, '学生003', '123456', '男', 'S003', '热爱学习', 2, '/images/student3.jpg', 1, 1, '一年级二班');
INSERT INTO `user` VALUES (4, '学生004', '123456', '女', 'S004', '活泼开朗', 2, '/images/student4.jpg', 0, 1, '一年级二班');
INSERT INTO `user` VALUES (5, '学生005', '123456', '男', 'S005', '勤奋好学', 3, '/images/student5.jpg', 1, 1, '二年级一班');
INSERT INTO `user` VALUES (6, '学生006', '123456', '女', 'S006', '乐于助人', 3, '/images/student6.jpg', 0, 1, '二年级一班');
INSERT INTO `user` VALUES (7, '学生007', '123456', '男', 'S007', '品学兼优', 4, '/images/student7.jpg', 1, 1, '二年级二班');
INSERT INTO `user` VALUES (8, '学生008', '123456', '女', 'S008', '多才多艺', 4, '/images/student8.jpg', 0, 1, '二年级二班');
INSERT INTO `user` VALUES (9, '学生009', '123456', '男', 'S009', '聪明伶俐', 5, '/images/student9.jpg', 1, 1, '三年级一班');
INSERT INTO `user` VALUES (10, '学生010', '123456', '女', 'S010', '文静内向', 5, '/images/student10.jpg', 0, 1, '三年级一班');
INSERT INTO `user` VALUES (11, '学生011', '123456', '男', 'S011', '阳光男孩', 6, '/images/student11.jpg', 1, 1, '三年级二班');
INSERT INTO `user` VALUES (12, '学生012', '123456', '女', 'S012', '成绩优异', 6, '/images/student12.jpg', 0, 1, '三年级二班');
INSERT INTO `user` VALUES (13, '学生013', '123456', '男', 'S013', '热爱运动', 7, '/images/student13.jpg', 1, 1, '四年级一班');
INSERT INTO `user` VALUES (14, '学生014', '123456', '女', 'S014', '喜欢阅读', 7, '/images/student14.jpg', 0, 1, '四年级一班');
INSERT INTO `user` VALUES (15, '学生015', '123456', '男', 'S015', '善于思考', 8, '/images/student15.jpg', 1, 1, '四年级二班');
INSERT INTO `user` VALUES (16, '学生016', '123456', '女', 'S016', '爱好广泛', 8, '/images/student16.jpg', 0, 1, '四年级二班');
INSERT INTO `user` VALUES (17, '学生017', '123456', '男', 'S017', '尊敬师长', 9, '/images/student17.jpg', 1, 1, '五年级一班');
INSERT INTO `user` VALUES (18, '学生018', '123456', '女', 'S018', '团结同学', 9, '/images/student18.jpg', 0, 1, '五年级一班');
INSERT INTO `user` VALUES (19, '学生019', '123456', '男', 'S019', '诚实守信', 10, '/images/student19.jpg', 1, 1, '五年级二班');
INSERT INTO `user` VALUES (20, '学生020', '123456', '女', 'S020', '遵守纪律', 10, '/images/student20.jpg', 0, 1, '五年级二班');
INSERT INTO `user` VALUES (21, '学生021', '123456', '男', 'S021', '勇于担当', 11, '/images/student21.jpg', 1, 1, '六年级一班');
INSERT INTO `user` VALUES (22, '学生022', '123456', '女', 'S022', '乐学善思', 11, '/images/student22.jpg', 0, 1, '六年级一班');
INSERT INTO `user` VALUES (23, '学生023', '123456', '男', 'S023', '自强不息', 12, '/images/student23.jpg', 1, 1, '六年级二班');
INSERT INTO `user` VALUES (24, '学生024', '123456', '女', 'S024', '追求卓越', 12, '/images/student24.jpg', 0, 1, '六年级二班');
INSERT INTO `user` VALUES (25, '学生025', '123456', '男', 'S025', '全面发展', 13, '/images/student25.jpg', 1, 1, '初一一班');
INSERT INTO `user` VALUES (26, '学生026', '123456', '女', 'S026', '独立自主', 13, '/images/student26.jpg', 0, 1, '初一一班');
INSERT INTO `user` VALUES (27, '学生027', '123456', '男', 'S027', '朝气蓬勃', 14, '/images/student27.jpg', 1, 1, '初一二班');
INSERT INTO `user` VALUES (28, '学生028', '123456', '女', 'S028', '刻苦钻研', 14, '/images/student28.jpg', 0, 1, '初一二班');
INSERT INTO `user` VALUES (29, '学生029', '123456', '男', 'S029', '志存高远', 15, '/images/student29.jpg', 1, 1, '初二一班');
INSERT INTO `user` VALUES (30, '学生030', '123456', '女', 'S030', '脚踏实地', 15, '/images/student30.jpg', 0, 1, '初二一班');

SET FOREIGN_KEY_CHECKS = 1;
