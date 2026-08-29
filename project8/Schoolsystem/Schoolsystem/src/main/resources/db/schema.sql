-- 创建数据库
CREATE DATABASE IF NOT EXISTS schoolsystem DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE schoolsystem;

-- 课程介绍信息表
CREATE TABLE IF NOT EXISTS `test` (
  `tid` int(11) NOT NULL AUTO_INCREMENT,
  `ttitle` varchar(255) NOT NULL,
  `tcontent` text,
  PRIMARY KEY (`tid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 班级信息表
CREATE TABLE IF NOT EXISTS `classes` (
  `cid` int(11) NOT NULL AUTO_INCREMENT,
  `cname` varchar(100) NOT NULL,
  `cdescript` text,
  PRIMARY KEY (`cid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 教师用户信息表
CREATE TABLE IF NOT EXISTS `teacher` (
  `tid` int(11) NOT NULL AUTO_INCREMENT,
  `tname` varchar(50) NOT NULL,
  `tpassword` varchar(255) NOT NULL,
  `tdate` date DEFAULT NULL,
  `tpic` varchar(255) DEFAULT NULL,
  `tdescript` text,
  `tno` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`tid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 学生用户信息表
CREATE TABLE IF NOT EXISTS `user` (
  `uid` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `userpassword` varchar(255) NOT NULL,
  `usersex` varchar(10) DEFAULT NULL,
  `userno` varchar(50) DEFAULT NULL,
  `userdescript` text,
  `class_id` int(11) DEFAULT NULL,
  `upic` varchar(255) DEFAULT NULL,
  `youxiuok` tinyint(1) DEFAULT '0',
  `checkedok` tinyint(1) DEFAULT '0',
  `classname` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 教学内容信息表
CREATE TABLE IF NOT EXISTS `course` (
  `cid` int(11) NOT NULL AUTO_INCREMENT,
  `ctitle` varchar(255) NOT NULL,
  `ccontent` text,
  `efile` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`cid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 实验内容信息表
CREATE TABLE IF NOT EXISTS `experiment` (
  `eid` int(11) NOT NULL AUTO_INCREMENT,
  `etitle` varchar(255) NOT NULL,
  `econtent` text,
  `efile` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`eid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 互动交流信息表
CREATE TABLE IF NOT EXISTS `com` (
  `comid` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `classname` varchar(100) DEFAULT NULL,
  `comask` text,
  `asktime` datetime DEFAULT NULL,
  `comrepl` text,
  `repltime` datetime DEFAULT NULL,
  `replname` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`comid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 技术动态信息表
CREATE TABLE IF NOT EXISTS `news` (
  `nid` int(11) NOT NULL AUTO_INCREMENT,
  `newstitle` varchar(255) NOT NULL,
  `newscontent` text,
  `newsdate` datetime DEFAULT NULL,
  PRIMARY KEY (`nid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;