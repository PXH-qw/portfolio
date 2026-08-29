# 学校管理系统

这是一个基于Spring Boot + MyBatis Plus + Bootstrap开发的学校管理系统，支持教师和学生用户。

## 技术栈

- 后端：Spring Boot + MyBatis Plus
- 前端：Bootstrap + Thymeleaf
- 数据库：MySQL 8.0

## 功能模块

### 数据表设计

1. 课程介绍信息表(test)
2. 班级信息表(classes)
3. 教师用户信息表(teacher)
4. 学生用户信息表(user)
5. 教学内容信息表(course)
6. 实验内容信息表(experiment)
7. 互动交流信息表(com)
8. 技术动态信息表(news)

### 系统角色

#### 学生用户
1. 注册（需要教师批准）
2. 登录
3. 浏览平台所有页面
4. 与教师互动交流

#### 教师用户
1. 登录
2. 浏览后台所有页面
3. 课程基本信息管理
4. 技术动态信息管理
5. 教师信息管理
6. 学生信息管理
7. 教学内容管理
8. 实验内容管理
9. 互动交流管理

## 数据库配置

- 数据库：MySQL 8.0
- 用户名：root
- 密码：123456

## 项目结构

```
src/
├── main/
│   ├── java/
│   │   └── org/example/schoolsystem/
│   │       ├── SchoolsystemApplication.java
│   │       ├── config/
│   │       ├── controller/
│   │       ├── entity/
│   │       ├── mapper/
│   │       ├── service/
│   │       │   └── impl/
│   │       └── resources/
│   │           ├── application.properties
│   │           ├── db/
│   │           │   ├── schema.sql
│   │           │   └── data.sql
│   │           ├── static/
│   │           │   ├── css/
│   │           │   ├── js/
│   │           │   └── images/
│   │           └── templates/
│   │               ├── index.html
│   │               ├── login.html
│   │               ├── student/
│   │               └── teacher/
│   └── test/
└── resources/
```

## 如何运行

1. 确保已安装MySQL 8.0，并创建数据库：
   ```sql
   CREATE DATABASE schoolsystem DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
   ```

2. 执行 `src/main/resources/db/schema.sql` 和 `src/main/resources/db/data.sql` 中的SQL脚本创建表和插入测试数据。

3. 修改 `application.properties` 中的数据库配置（如果需要）。

4. 使用Maven运行项目：
   ```bash
   mvn spring-boot:run
   ```

5. 访问 `http://localhost:8080` 查看应用。

## 测试账户

### 教师账户
- 用户名：张老师
- 密码：123456
- 用户类型：教师

### 学生账户
- 用户名：学生001
- 密码：123456
- 用户类型：学生

注意：学生账户需要通过审核（checkedok=1）才能登录。

## API接口

系统提供以下RESTful API接口：

- `/api/test` - 课程介绍信息管理
- `/api/teacher` - 教师信息管理
- `/api/user` - 学生信息管理
- `/api/classes` - 班级信息管理
- `/api/course` - 教学内容管理
- `/api/experiment` - 实验内容管理
- `/api/com` - 互动交流管理
- `/api/news` - 技术动态管理

每个接口支持增删改查操作。