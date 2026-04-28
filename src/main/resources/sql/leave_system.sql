/*
 * 学生线上请假审批系统 - 数据库设计
 * 数据库名: leave_system
 * 字符集: utf8mb4
 */

-- 创建数据库
CREATE DATABASE IF NOT EXISTS leave_system DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE leave_system;

-- ============================================
-- 1. 角色表
-- 定义系统中的角色类型：学生、班主任、管理员
-- ============================================
DROP TABLE IF EXISTS `role`;
CREATE TABLE `role` (
    `id` INT PRIMARY KEY AUTO_INCREMENT COMMENT '角色ID，主键',
    `role_name` VARCHAR(20) NOT NULL UNIQUE COMMENT '角色名称',
    `role_code` VARCHAR(20) NOT NULL UNIQUE COMMENT '角色代码：student-学生，teacher-班主任，admin-管理员',
    `description` VARCHAR(100) COMMENT '角色描述',
    `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='角色表';

-- 初始化角色数据
INSERT INTO `role` (`role_name`, `role_code`, `description`) VALUES
('学生', 'student', '普通学生用户，可以提交请假申请'),
('班主任', 'teacher', '班主任用户，负责审核本班学生的请假申请'),
('管理员', 'admin', '系统管理员，管理所有用户和请假记录');

-- ============================================
-- 2. 班级表
-- 存储班级信息，每个班级对应一个班主任
-- ============================================
DROP TABLE IF EXISTS `class_info`;
CREATE TABLE `class_info` (
    `id` INT PRIMARY KEY AUTO_INCREMENT COMMENT '班级ID，主键',
    `class_name` VARCHAR(50) NOT NULL UNIQUE COMMENT '班级名称，如：计算机科学与技术2023级1班',
    `class_code` VARCHAR(20) NOT NULL UNIQUE COMMENT '班级代码，如：CS202301',
    `grade` VARCHAR(10) NOT NULL COMMENT '年级，如：2023级',
    `major` VARCHAR(50) NOT NULL COMMENT '专业',
    `student_count` INT DEFAULT 0 COMMENT '学生人数',
    `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='班级表';

-- 初始化班级数据
INSERT INTO `class_info` (`class_name`, `class_code`, `grade`, `major`) VALUES
('计算机科学与技术2023级1班', 'CS202301', '2023级', '计算机科学与技术'),
('计算机科学与技术2023级2班', 'CS202302', '2023级', '计算机科学与技术'),
('软件工程2023级1班', 'SE202301', '2023级', '软件工程');

-- ============================================
-- 3. 用户表
-- 存储系统用户信息，包括学生、班主任、管理员
-- ============================================
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user` (
    `id` INT PRIMARY KEY AUTO_INCREMENT COMMENT '用户ID，主键',
    `username` VARCHAR(50) NOT NULL UNIQUE COMMENT '用户名（账号），用于登录',
    `password` VARCHAR(255) NOT NULL COMMENT '密码，使用MD5加密存储',
    `real_name` VARCHAR(20) NOT NULL COMMENT '真实姓名',
    `gender` TINYINT DEFAULT 0 COMMENT '性别：0-未知，1-男，2-女',
    `phone` VARCHAR(11) COMMENT '联系电话',
    `email` VARCHAR(100) COMMENT '邮箱',
    `role_id` INT NOT NULL COMMENT '角色ID，外键关联role表',
    `class_id` INT DEFAULT NULL COMMENT '班级ID，学生和班主任关联班级，管理员可为空',
    `status` TINYINT DEFAULT 1 COMMENT '状态：0-禁用，1-启用',
    `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    FOREIGN KEY (`role_id`) REFERENCES `role`(`id`) ON DELETE RESTRICT,
    FOREIGN KEY (`class_id`) REFERENCES `class_info`(`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- 为常用查询字段创建索引
CREATE INDEX idx_username ON `user`(`username`);
CREATE INDEX idx_role_id ON `user`(`role_id`);
CREATE INDEX idx_class_id ON `user`(`class_id`);

-- 初始化用户数据（密码使用MD5加密，默认密码为123456）
-- 管理员账号：admin / 123456
INSERT INTO `user` (`username`, `password`, `real_name`, `gender`, `phone`, `email`, `role_id`, `class_id`, `status`) VALUES
('admin', 'e10adc3949ba59abbe56e057f20f883e', '系统管理员', 1, '13800138000', 'admin@school.edu', 3, NULL, 1),
('teacher01', 'e10adc3949ba59abbe56e057f20f883e', '张老师', 1, '13800138001', 'teacher01@school.edu', 2, 1, 1),
('teacher02', 'e10adc3949ba59abbe56e057f20f883e', '李老师', 2, '13800138002', 'teacher02@school.edu', 2, 2, 1),
('student01', 'e10adc3949ba59abbe56e057f20f883e', '张三', 1, '13800138003', 'student01@school.edu', 1, 1, 1),
('student02', 'e10adc3949ba59abbe56e057f20f883e', '李四', 2, '13800138004', 'student02@school.edu', 1, 1, 1),
('student03', 'e10adc3949ba59abbe56e057f20f883e', '王五', 1, '13800138005', 'student03@school.edu', 1, 2, 1);

-- ============================================
-- 4. 请假类型表
-- 定义请假类型：事假、病假、公假等
-- ============================================
DROP TABLE IF EXISTS `leave_type`;
CREATE TABLE `leave_type` (
    `id` INT PRIMARY KEY AUTO_INCREMENT COMMENT '请假类型ID，主键',
    `type_name` VARCHAR(20) NOT NULL UNIQUE COMMENT '类型名称：事假、病假、公假、婚假、产假等',
    `type_code` VARCHAR(20) NOT NULL UNIQUE COMMENT '类型代码',
    `max_days` INT DEFAULT NULL COMMENT '最大请假天数，NULL表示无限制',
    `description` VARCHAR(100) COMMENT '类型描述',
    `sort` INT DEFAULT 0 COMMENT '排序号',
    `status` TINYINT DEFAULT 1 COMMENT '状态：0-禁用，1-启用',
    `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='请假类型表';

-- 初始化请假类型数据
INSERT INTO `leave_type` (`type_name`, `type_code`, `max_days`, `description`, `sort`) VALUES
('事假', 'personal', NULL, '个人私事请假', 1),
('病假', 'sick', NULL, '因病请假', 2),
('公假', 'official', NULL, '因公请假', 3),
('婚假', 'marriage', 3, '结婚请假', 4),
('产假', 'maternity', 90, '女性生育请假', 5);

-- ============================================
-- 5. 请假申请表
-- 存储学生的请假申请信息
-- ============================================
DROP TABLE IF EXISTS `leave_application`;
CREATE TABLE `leave_application` (
    `id` INT PRIMARY KEY AUTO_INCREMENT COMMENT '请假申请ID，主键',
    `leave_no` VARCHAR(30) NOT NULL UNIQUE COMMENT '请假单号，唯一标识',
    `student_id` INT NOT NULL COMMENT '学生ID，外键关联user表',
    `type_id` INT NOT NULL COMMENT '请假类型ID，外键关联leave_type表',
    `title` VARCHAR(100) NOT NULL COMMENT '请假标题',
    `reason` TEXT NOT NULL COMMENT '请假原因详情',
    `start_date` DATE NOT NULL COMMENT '开始日期',
    `start_time` TIME DEFAULT '08:00:00' COMMENT '开始时间',
    `end_date` DATE NOT NULL COMMENT '结束日期',
    `end_time` TIME DEFAULT '18:00:00' COMMENT '结束时间',
    `total_days` DECIMAL(5,1) NOT NULL COMMENT '请假总天数（支持半天）',
    `status` TINYINT DEFAULT 0 COMMENT '状态：0-待审核，1-已通过，2-已驳回',
    `teacher_id` INT DEFAULT NULL COMMENT '审批班主任ID，外键关联user表',
    `teacher_remark` VARCHAR(200) DEFAULT NULL COMMENT '班主任审批意见',
    `approve_time` DATETIME DEFAULT NULL COMMENT '审批时间',
    `attachment_url` VARCHAR(255) DEFAULT NULL COMMENT '附件URL，如病假证明图片',
    `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    FOREIGN KEY (`student_id`) REFERENCES `user`(`id`) ON DELETE RESTRICT,
    FOREIGN KEY (`type_id`) REFERENCES `leave_type`(`id`) ON DELETE RESTRICT,
    FOREIGN KEY (`teacher_id`) REFERENCES `user`(`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='请假申请表';

-- 为常用查询字段创建索引
CREATE INDEX idx_student_id ON `leave_application`(`student_id`);
CREATE INDEX idx_teacher_id ON `leave_application`(`teacher_id`);
CREATE INDEX idx_status ON `leave_application`(`status`);
CREATE INDEX idx_start_date ON `leave_application`(`start_date`);
CREATE INDEX idx_create_time ON `leave_application`(`create_time`);

-- 初始化一些示例请假数据
INSERT INTO `leave_application` (`leave_no`, `student_id`, `type_id`, `title`, `reason`, `start_date`, `start_time`, `end_date`, `end_time`, `total_days`, `status`, `teacher_id`, `teacher_remark`, `approve_time`) VALUES
('LEAVE202604010001', 4, 2, '感冒请假一天', '因感冒发烧，需要在家休息一天。', '2026-04-28', '08:00:00', '2026-04-28', '18:00:00', 1.0, 1, 2, '同意请假，请好好休息。', '2026-04-27 14:30:00'),
('LEAVE202604010002', 5, 1, '家里有事请假半天', '家里有急事，需要请假半天处理。', '2026-04-29', '14:00:00', '2026-04-29', '18:00:00', 0.5, 0, NULL, NULL, NULL),
('LEAVE202604010003', 6, 2, '发烧请假两天', '身体不适，发烧38.5度，需要休息两天。', '2026-04-28', '08:00:00', '2026-04-29', '18:00:00', 2.0, 2, 3, '建议去医院检查，暂时不批准。', '2026-04-27 16:00:00');

-- ============================================
-- 6. 操作日志表
-- 记录系统中的重要操作，便于审计
-- ============================================
DROP TABLE IF EXISTS `operation_log`;
CREATE TABLE `operation_log` (
    `id` BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '日志ID，主键',
    `user_id` INT COMMENT '操作用户ID',
    `username` VARCHAR(50) COMMENT '操作用户名',
    `operation` VARCHAR(50) NOT NULL COMMENT '操作类型',
    `method` VARCHAR(100) COMMENT '操作方法',
    `params` TEXT COMMENT '请求参数',
    `ip` VARCHAR(50) COMMENT '请求IP',
    `status` TINYINT DEFAULT 1 COMMENT '状态：0-失败，1-成功',
    `error_msg` VARCHAR(500) COMMENT '错误信息',
    `execute_time` BIGINT COMMENT '执行时长（毫秒）',
    `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='操作日志表';

-- 为常用查询字段创建索引
CREATE INDEX idx_user_id ON `operation_log`(`user_id`);
CREATE INDEX idx_create_time ON `operation_log`(`create_time`);

-- ============================================
-- 视图：请假申请详情视图
-- 关联用户、班级、请假类型等信息，方便查询
-- ============================================
DROP VIEW IF EXISTS `v_leave_application`;
CREATE VIEW `v_leave_application` AS
SELECT 
    la.`id`,
    la.`leave_no`,
    la.`student_id`,
    su.`real_name` AS `student_name`,
    su.`username` AS `student_username`,
    su.`phone` AS `student_phone`,
    su.`class_id`,
    ci.`class_name`,
    la.`type_id`,
    lt.`type_name`,
    la.`title`,
    la.`reason`,
    la.`start_date`,
    la.`start_time`,
    la.`end_date`,
    la.`end_time`,
    la.`total_days`,
    la.`status`,
    la.`teacher_id`,
    tu.`real_name` AS `teacher_name`,
    la.`teacher_remark`,
    la.`approve_time`,
    la.`attachment_url`,
    la.`create_time`,
    la.`update_time`
FROM `leave_application` la
LEFT JOIN `user` su ON la.`student_id` = su.`id`
LEFT JOIN `class_info` ci ON su.`class_id` = ci.`id`
LEFT JOIN `leave_type` lt ON la.`type_id` = lt.`id`
LEFT JOIN `user` tu ON la.`teacher_id` = tu.`id`;

-- ============================================
-- 视图：用户详情视图
-- 关联角色和班级信息
-- ============================================
DROP VIEW IF EXISTS `v_user`;
CREATE VIEW `v_user` AS
SELECT 
    u.`id`,
    u.`username`,
    u.`real_name`,
    u.`gender`,
    u.`phone`,
    u.`email`,
    u.`role_id`,
    r.`role_name`,
    r.`role_code`,
    u.`class_id`,
    ci.`class_name`,
    ci.`class_code`,
    ci.`grade`,
    ci.`major`,
    u.`status`,
    u.`create_time`,
    u.`update_time`
FROM `user` u
LEFT JOIN `role` r ON u.`role_id` = r.`id`
LEFT JOIN `class_info` ci ON u.`class_id` = ci.`id`;
