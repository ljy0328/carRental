/*
 Navicat Premium Data Transfer

 Source Server         : localhost_3306
 Source Server Type    : MySQL
 Source Server Version : 80035
 Source Host           : localhost:3306
 Source Schema         : car

 Target Server Type    : MySQL
 Target Server Version : 80035
 File Encoding         : 65001

 Date: 06/12/2025 13:53:58
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for bus_car
-- ----------------------------
DROP TABLE IF EXISTS `bus_car`;
CREATE TABLE `bus_car`  (
  `carnumber` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `cartype` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `color` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `price` double(10, 2) NULL DEFAULT NULL,
  `rentprice` double(10, 2) NULL DEFAULT NULL,
  `deposit` double NULL DEFAULT NULL,
  `isrenting` int NULL DEFAULT NULL,
  `description` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `carimg` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `createtime` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`carnumber`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of bus_car
-- ----------------------------
INSERT INTO `bus_car` VALUES ('京a11111', '奥迪A4L', '白色', 300.00, 10.00, 100, 1, '', '2025-12-06/202512061304265222676.jpg', '2020-06-02 10:06:46');
INSERT INTO `bus_car` VALUES ('京a22222', '奔驰c260L', '黑色', 500.00, 20.00, 100, 0, '', '2025-12-06/202512061305192363069.jpg', '2020-06-02 10:07:39');
INSERT INTO `bus_car` VALUES ('京a33333', '宝马320', '蓝色', 400.00, 100.00, 100, 0, '', '2025-12-06/202512061305520563313.jpg', '2020-06-02 10:08:17');
INSERT INTO `bus_car` VALUES ('京A88888', '大众帕萨特', '银色', 250.00, 80.00, 2000, 1, '商务舒适型', '2025-12-06/202512061335331889183.jpg', '2024-01-15 09:00:00');
INSERT INTO `bus_car` VALUES ('京A88889', '丰田凯美瑞', '白色', 280.00, 90.00, 2500, 0, '家用舒适型', '2025-12-06/202512061335428527871.jpg', '2024-01-15 09:01:00');
INSERT INTO `bus_car` VALUES ('京A88890', '本田雅阁', '黑色', 300.00, 100.00, 3000, 0, '商务精英型', '2025-12-06/202512061335524416321.jpg', '2024-01-15 09:02:00');
INSERT INTO `bus_car` VALUES ('京A88891', '别克君威', '红色', 320.00, 110.00, 3500, 0, '运动时尚型', '2025-12-06/202512061336001334994.jpg', '2024-01-15 09:03:00');
INSERT INTO `bus_car` VALUES ('京A88892', '福特蒙迪欧', '灰色', 350.00, 120.00, 4000, 1, '商务豪华型', '2025-12-06/202512061336126125451.jpg', '2024-01-15 09:04:00');
INSERT INTO `bus_car` VALUES ('京A88893', '雪佛兰迈锐宝', '蓝色', 330.00, 115.00, 3800, 0, '运动豪华型', '2025-12-06/202512061336242742206.jpg', '2024-01-15 09:05:00');
INSERT INTO `bus_car` VALUES ('京A88894', '日产天籁', '白色', 290.00, 95.00, 2800, 0, '家用商务型', '2025-12-06/202512061336336351459.jpg', '2024-01-15 09:06:00');
INSERT INTO `bus_car` VALUES ('京A88895', '马自达6', '银色', 270.00, 85.00, 2300, 0, '运动舒适型', '2025-12-06/202512061336430064468.jpg', '2024-01-15 09:07:00');
INSERT INTO `bus_car` VALUES ('京A88896', '现代索纳塔', '黑色', 260.00, 82.00, 2200, 0, '商务经济型', '2025-12-06/202512061336523525117.jpg', '2024-01-15 09:08:00');
INSERT INTO `bus_car` VALUES ('京A88897', '起亚K5', '红色', 240.00, 75.00, 2000, 0, '时尚经济型', '2025-12-06/202512061337013643494.jpg', '2024-01-15 09:09:00');

-- ----------------------------
-- Table structure for bus_check
-- ----------------------------
DROP TABLE IF EXISTS `bus_check`;
CREATE TABLE `bus_check`  (
  `checkid` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `checkdate` datetime NULL DEFAULT NULL,
  `checkdesc` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `problem` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `paymoney` double(255, 0) NULL DEFAULT NULL,
  `opername` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `rentid` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `createtime` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`checkid`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of bus_check
-- ----------------------------
INSERT INTO `bus_check` VALUES ('JC_20200602_100857_811_82643', '2020-06-02 10:08:57', '没有问题', '无', 0, '管理员', 'CZ_20200602_100825_483_16597', '2020-06-02 10:09:28');
INSERT INTO `bus_check` VALUES ('JC_20251206_134025_176_19163', '2025-12-06 13:40:25', '右后视镜破裂', '后视镜损坏', 2000, '管理员', 'CZ_20251206_133753_215_86502', '2025-12-06 13:41:08');

-- ----------------------------
-- Table structure for bus_customer
-- ----------------------------
DROP TABLE IF EXISTS `bus_customer`;
CREATE TABLE `bus_customer`  (
  `identity` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '身份证',
  `custname` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '姓名',
  `sex` int NULL DEFAULT NULL COMMENT '性别',
  `address` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '地址',
  `phone` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '电话',
  `career` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '职位',
  `createtime` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`identity`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of bus_customer
-- ----------------------------
INSERT INTO `bus_customer` VALUES ('110101199001011234', '张明', 1, '北京市朝阳区建国路88号', '15100000001', '软件工程师', '2024-01-15 10:30:00');
INSERT INTO `bus_customer` VALUES ('111', '张三', 1, '上海', '15199999999', '程序员', '2020-06-02 09:49:09');
INSERT INTO `bus_customer` VALUES ('120101199009099012', '孙磊', 1, '天津市和平区南京路1号', '15100000009', '技术总监', '2024-01-15 10:38:00');
INSERT INTO `bus_customer` VALUES ('123', '李四', 1, '广州', '12345678910', '销售员', '2025-11-30 18:06:54');
INSERT INTO `bus_customer` VALUES ('210101199106181801', '唐军', 1, '沈阳市沈河区青年大街1号', '15100000018', '后端工程师', '2024-01-15 10:47:00');
INSERT INTO `bus_customer` VALUES ('220101199107191912', '韩雪', 2, '长春市朝阳区人民大街1号', '15100000019', '全栈工程师', '2024-01-15 10:48:00');
INSERT INTO `bus_customer` VALUES ('230101199108202023', '邓强', 1, '哈尔滨市南岗区中山路1号', '15100000020', '系统分析师', '2024-01-15 10:49:00');
INSERT INTO `bus_customer` VALUES ('310101199002022345', '李晓', 2, '上海市浦东新区陆家嘴环路1000号', '15100000002', '金融分析师', '2024-01-15 10:31:00');
INSERT INTO `bus_customer` VALUES ('320101199005055678', '陈明', 1, '南京市鼓楼区中山北路1号', '15100000005', '项目经理', '2024-01-15 10:34:00');
INSERT INTO `bus_customer` VALUES ('320581199012121245', '马超', 1, '苏州市姑苏区人民路1号', '15100000012', '架构师', '2024-01-15 10:41:00');
INSERT INTO `bus_customer` VALUES ('330101199006066789', '赵婷', 2, '杭州市西湖区文三路90号', '15100000006', '运营总监', '2024-01-15 10:35:00');
INSERT INTO `bus_customer` VALUES ('340101199104161689', '罗鹏', 1, '合肥市庐阳区长江中路1号', '15100000016', '产品设计师', '2024-01-15 10:45:00');
INSERT INTO `bus_customer` VALUES ('350101199101131356', '林静', 2, '福州市鼓楼区五四路1号', '15100000013', '测试工程师', '2024-01-15 10:42:00');
INSERT INTO `bus_customer` VALUES ('370101199102141467', '黄勇', 1, '济南市历下区经十路1号', '15100000014', '运维工程师', '2024-01-15 10:43:00');
INSERT INTO `bus_customer` VALUES ('410101199105171790', '谢雨', 2, '郑州市金水区花园路1号', '15100000017', '前端工程师', '2024-01-15 10:46:00');
INSERT INTO `bus_customer` VALUES ('420101199007077890', '周杰', 1, '武汉市江汉区建设大道1号', '15100000007', '市场经理', '2024-01-15 10:36:00');
INSERT INTO `bus_customer` VALUES ('430101199103151578', '何娜', 2, '长沙市芙蓉区五一大道1号', '15100000015', '数据分析师', '2024-01-15 10:44:00');
INSERT INTO `bus_customer` VALUES ('440101199003033456', '王强', 1, '广州市天河区珠江新城华夏路1号', '15100000003', '产品经理', '2024-01-15 10:32:00');
INSERT INTO `bus_customer` VALUES ('440301199004044567', '刘芳', 2, '深圳市福田区深南大道1001号', '15100000004', 'UI设计师', '2024-01-15 10:33:00');
INSERT INTO `bus_customer` VALUES ('500101199008088901', '吴敏', 2, '重庆市渝中区解放碑步行街1号', '15100000008', '销售总监', '2024-01-15 10:37:00');
INSERT INTO `bus_customer` VALUES ('510101199010101023', '杨丽', 2, '成都市锦江区春熙路北段1号', '15100000010', '人力资源经理', '2024-01-15 10:39:00');
INSERT INTO `bus_customer` VALUES ('610101199011111134', '徐伟', 1, '西安市雁塔区南二环路1号', '15100000011', '财务经理', '2024-01-15 10:40:00');

-- ----------------------------
-- Table structure for bus_rent
-- ----------------------------
DROP TABLE IF EXISTS `bus_rent`;
CREATE TABLE `bus_rent`  (
  `rentid` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `price` double(10, 2) NULL DEFAULT NULL,
  `begindate` datetime NULL DEFAULT NULL,
  `returndate` datetime NULL DEFAULT NULL,
  `rentflag` int NULL DEFAULT NULL,
  `identity` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `carnumber` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `opername` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `createtime` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`rentid`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of bus_rent
-- ----------------------------
INSERT INTO `bus_rent` VALUES ('CZ_20200602_100825_483_16597', 10.00, '2020-06-02 10:08:25', '2020-06-03 00:00:00', 1, '111', '京a11111', '管理员', '2020-06-02 10:08:34');
INSERT INTO `bus_rent` VALUES ('CZ_20251130_181213_356_26897', 10.00, '2025-11-30 18:12:13', '2025-12-02 00:00:00', 0, '111', '京a11111', '管理员', '2025-11-30 18:12:26');
INSERT INTO `bus_rent` VALUES ('CZ_20251206_133753_215_86502', 100.00, '2025-12-06 13:37:53', '2026-01-06 00:00:00', 1, '210101199106181801', '京A88890', '管理员', '2025-12-06 13:38:07');
INSERT INTO `bus_rent` VALUES ('CZ_20251206_133856_505_31210', 80.00, '2025-12-06 13:38:56', '2026-02-12 00:00:00', 0, '430101199103151578', '京A88888', '管理员', '2025-12-06 13:39:04');
INSERT INTO `bus_rent` VALUES ('CZ_20251206_133949_019_88460', 120.00, '2025-12-06 13:39:49', '2026-02-11 00:00:00', 0, '120101199009099012', '京A88892', '管理员', '2025-12-06 13:39:59');

-- ----------------------------
-- Table structure for sys_log_login
-- ----------------------------
DROP TABLE IF EXISTS `sys_log_login`;
CREATE TABLE `sys_log_login`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `loginname` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `loginip` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `logintime` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 239 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of sys_log_login
-- ----------------------------
INSERT INTO `sys_log_login` VALUES (232, '管理员-admin', '0:0:0:0:0:0:0:1', '2025-01-01 10:29:08');
INSERT INTO `sys_log_login` VALUES (233, '管理员-admin', '0:0:0:0:0:0:0:1', '2025-02-02 10:33:07');
INSERT INTO `sys_log_login` VALUES (234, '管理员-admin', '0:0:0:0:0:0:0:1', '2025-03-03 10:47:45');
INSERT INTO `sys_log_login` VALUES (235, '管理员-admin', '0:0:0:0:0:0:0:1', '2025-04-04 11:04:37');
INSERT INTO `sys_log_login` VALUES (236, '管理员-admin', '0:0:0:0:0:0:0:1', '2025-05-05 11:22:45');
INSERT INTO `sys_log_login` VALUES (237, '管理员-admin', '0:0:0:0:0:0:0:1', '2025-11-30 17:47:27');
INSERT INTO `sys_log_login` VALUES (238, '管理员-admin', '0:0:0:0:0:0:0:1', '2025-11-30 17:56:04');
INSERT INTO `sys_log_login` VALUES (239, '管理员-admin', '0:0:0:0:0:0:0:1', '2025-11-30 18:07:30');
INSERT INTO `sys_log_login` VALUES (240, '管理员-admin', '0:0:0:0:0:0:0:1', '2025-12-06 12:32:02');
INSERT INTO `sys_log_login` VALUES (241, '管理员-admin', '0:0:0:0:0:0:0:1', '2025-12-06 12:40:13');
INSERT INTO `sys_log_login` VALUES (242, '管理员-admin', '0:0:0:0:0:0:0:1', '2025-12-06 12:51:54');
INSERT INTO `sys_log_login` VALUES (243, '管理员-admin', '0:0:0:0:0:0:0:1', '2025-12-06 13:50:28');

-- ----------------------------
-- Table structure for sys_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_menu`;
CREATE TABLE `sys_menu`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `pid` int NULL DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `href` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `spread` int NULL DEFAULT NULL COMMENT '0不展开1展开',
  `target` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `icon` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `available` int NULL DEFAULT NULL COMMENT '0不可用1可用',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 20 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of sys_menu
-- ----------------------------
INSERT INTO `sys_menu` VALUES (1, 0, '汽车出租系统', NULL, 1, NULL, '&#xe68e;', 1);
INSERT INTO `sys_menu` VALUES (2, 1, '基础管理', '', 1, '', '&#xe653;', 1);
INSERT INTO `sys_menu` VALUES (3, 1, '业务管理', '', 1, '', '&#xe663;', 1);
INSERT INTO `sys_menu` VALUES (4, 1, '系统管理', '', 0, '', '&#xe716;', 1);
INSERT INTO `sys_menu` VALUES (5, 1, '统计分析', NULL, 0, NULL, '&#xe629;', 1);
INSERT INTO `sys_menu` VALUES (6, 2, '客户管理', '../bus/toCustomerManager.action', 0, '', '&#xe770;', 1);
INSERT INTO `sys_menu` VALUES (7, 2, '车辆管理', '../bus/toCarManager.action', 0, '', '&#xe657;', 1);
INSERT INTO `sys_menu` VALUES (8, 3, '汽车出租', '../bus/toRentCarManager.action', 1, '', '&#xe65b;', 1);
INSERT INTO `sys_menu` VALUES (9, 3, '出租单管理', '../bus/toRentManager.action', 0, '', '&#xe6b2;', 1);
INSERT INTO `sys_menu` VALUES (10, 3, '汽车入库', '../bus/toCheckCarManager.action', 0, '', '&#xe65a;', 1);
INSERT INTO `sys_menu` VALUES (11, 3, '检查单管理', '../bus/toCheckManager.action', 0, '', '&#xe705;', 1);
INSERT INTO `sys_menu` VALUES (12, 4, '菜单管理', '../sys/toMenuManager.action', 0, NULL, '&#xe60f;', 1);
INSERT INTO `sys_menu` VALUES (13, 4, '角色管理', '../sys/toRoleManager.action', 0, '', '&#xe66f;', 1);
INSERT INTO `sys_menu` VALUES (14, 4, '用户管理', '../sys/toUserManager.action', 0, '', '&#xe770;', 1);
INSERT INTO `sys_menu` VALUES (15, 4, '日志管理', '../sys/toLogInfoManager.action', 0, '', '&#xe655;', 1);
INSERT INTO `sys_menu` VALUES (16, 4, '公告管理', '../sys/toNewsManager.action', 0, '', '&#xe645;', 1);
INSERT INTO `sys_menu` VALUES (17, 4, '数据源监控', '../druid/', 0, '', '&#xe857;', 1);
INSERT INTO `sys_menu` VALUES (18, 5, '客户地区统计', '../stat/toCustomerAreaStat.action', 0, '', '&#xe63c;', 1);
INSERT INTO `sys_menu` VALUES (19, 5, '公司年度月份销售额', '../stat/toCompanyYearGradeStat.action', 0, '', '&#xe62c;', 1);
INSERT INTO `sys_menu` VALUES (20, 5, '业务员年度销售额', '../stat/toOpernameYearGradeStat.action', 0, '', '&#xe62d;', 1);

-- ----------------------------
-- Table structure for sys_news
-- ----------------------------
DROP TABLE IF EXISTS `sys_news`;
CREATE TABLE `sys_news`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `content` varchar(4000) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `createtime` datetime NULL DEFAULT NULL,
  `opername` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 18 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of sys_news
-- ----------------------------
INSERT INTO `sys_news` VALUES (18, '欢迎来到汽车出租公司', '<p>汽车出租公司竭诚为您服务</p>', '2020-06-02 09:55:02', '管理员');
INSERT INTO `sys_news` VALUES (19, '新年大酬宾！！', '<p>即日起至年底</p><p>在本公司租车通通5折！</p>', '2025-12-06 12:55:07', '管理员');

-- ----------------------------
-- Table structure for sys_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_role`;
CREATE TABLE `sys_role`  (
  `roleid` int NOT NULL AUTO_INCREMENT,
  `rolename` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `roledesc` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `available` int NULL DEFAULT NULL,
  PRIMARY KEY (`roleid`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of sys_role
-- ----------------------------
INSERT INTO `sys_role` VALUES (1, '超级管理员', '拥有所有菜单权限', 1);
INSERT INTO `sys_role` VALUES (2, '业务管理员', '拥有所以业务菜单', 1);
INSERT INTO `sys_role` VALUES (3, '系统管理员', '管理系统', 1);
INSERT INTO `sys_role` VALUES (4, '数据统计管理员', '数据统计管理员', 1);

-- ----------------------------
-- Table structure for sys_role_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_menu`;
CREATE TABLE `sys_role_menu`  (
  `rid` int NOT NULL,
  `mid` int NOT NULL,
  PRIMARY KEY (`rid`, `mid`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of sys_role_menu
-- ----------------------------
INSERT INTO `sys_role_menu` VALUES (1, 1);
INSERT INTO `sys_role_menu` VALUES (1, 2);
INSERT INTO `sys_role_menu` VALUES (1, 3);
INSERT INTO `sys_role_menu` VALUES (1, 4);
INSERT INTO `sys_role_menu` VALUES (1, 5);
INSERT INTO `sys_role_menu` VALUES (1, 6);
INSERT INTO `sys_role_menu` VALUES (1, 7);
INSERT INTO `sys_role_menu` VALUES (1, 8);
INSERT INTO `sys_role_menu` VALUES (1, 9);
INSERT INTO `sys_role_menu` VALUES (1, 10);
INSERT INTO `sys_role_menu` VALUES (1, 11);
INSERT INTO `sys_role_menu` VALUES (1, 12);
INSERT INTO `sys_role_menu` VALUES (1, 13);
INSERT INTO `sys_role_menu` VALUES (1, 14);
INSERT INTO `sys_role_menu` VALUES (1, 15);
INSERT INTO `sys_role_menu` VALUES (1, 16);
INSERT INTO `sys_role_menu` VALUES (1, 17);
INSERT INTO `sys_role_menu` VALUES (1, 18);
INSERT INTO `sys_role_menu` VALUES (1, 19);
INSERT INTO `sys_role_menu` VALUES (1, 20);
INSERT INTO `sys_role_menu` VALUES (2, 1);
INSERT INTO `sys_role_menu` VALUES (2, 2);
INSERT INTO `sys_role_menu` VALUES (2, 3);
INSERT INTO `sys_role_menu` VALUES (2, 6);
INSERT INTO `sys_role_menu` VALUES (2, 7);
INSERT INTO `sys_role_menu` VALUES (2, 8);
INSERT INTO `sys_role_menu` VALUES (2, 9);
INSERT INTO `sys_role_menu` VALUES (2, 10);
INSERT INTO `sys_role_menu` VALUES (2, 11);
INSERT INTO `sys_role_menu` VALUES (3, 1);
INSERT INTO `sys_role_menu` VALUES (3, 4);
INSERT INTO `sys_role_menu` VALUES (3, 12);
INSERT INTO `sys_role_menu` VALUES (3, 13);
INSERT INTO `sys_role_menu` VALUES (3, 14);
INSERT INTO `sys_role_menu` VALUES (3, 15);
INSERT INTO `sys_role_menu` VALUES (3, 16);
INSERT INTO `sys_role_menu` VALUES (3, 17);
INSERT INTO `sys_role_menu` VALUES (4, 1);
INSERT INTO `sys_role_menu` VALUES (4, 5);
INSERT INTO `sys_role_menu` VALUES (4, 18);
INSERT INTO `sys_role_menu` VALUES (4, 19);
INSERT INTO `sys_role_menu` VALUES (4, 20);

-- ----------------------------
-- Table structure for sys_role_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_user`;
CREATE TABLE `sys_role_user`  (
  `uid` int NOT NULL,
  `rid` int NOT NULL,
  PRIMARY KEY (`uid`, `rid`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of sys_role_user
-- ----------------------------
INSERT INTO `sys_role_user` VALUES (8, 1);

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user`  (
  `userid` int NOT NULL AUTO_INCREMENT,
  `loginname` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `identity` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `realname` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `sex` int NULL DEFAULT NULL COMMENT '0女1男',
  `address` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `phone` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `pwd` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `position` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `type` int NULL DEFAULT 2 COMMENT '1，超级管理员,2，系统用户',
  `available` int NULL DEFAULT NULL,
  PRIMARY KEY (`userid`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES (8, 'admin', '123', '管理员', 1, '北京', '15111111111', 'e10adc3949ba59abbe56e057f20f883e', '系统管理员', 2, 1);
INSERT INTO `sys_user` VALUES (9, 'zhangsan', '1001', '张三', 1, '广州', '12345678910', 'e10adc3949ba59abbe56e057f20f883e', '普通职员', 2, 1);

SET FOREIGN_KEY_CHECKS = 1;
