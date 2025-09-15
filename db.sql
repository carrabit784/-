DROP  DATABASE IF EXISTS CommentDataAnalysis;
CREATE DATABASE CommentDataAnalysis CHARSET utf8;
USE CommentDataAnalysis;

DROP TABLE IF EXISTS login;
DROP TABLE IF EXISTS collection;
DROP TABLE IF EXISTS rating;
DROP TABLE IF EXISTS browsing;

DROP TABLE IF EXISTS user;
DROP TABLE IF EXISTS business;
DROP TABLE IF EXISTS manager;

CREATE TABLE `user` (
                        `user_id` BigINT PRIMARY KEY AUTO_INCREMENT,
                        `userName` VARCHAR(255) NOT NULL UNIQUE,
                        `password` VARCHAR(255) NOT NULL,
                        `phoneNumber` VARCHAR(20),
                        `email` VARCHAR(255),
                        `registerDate` TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '注册时间',
                        `avater` VARCHAR(255),
                        `sex` ENUM('male', 'female','other'),
                        `birthDate` DATE
);

CREATE TABLE `login` (
                         `user_id` bigint PRIMARY KEY,
                         `registerDate` DATETIME NOT NULL,
                         `register_location` VARCHAR(255),
                         FOREIGN KEY (`user_id`) REFERENCES `user`(`user_id`)
);


CREATE TABLE  business (
                           business_id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '商家ID',
                           business_name VARCHAR(100) NOT NULL COMMENT '商家名称',
                           business_password VARCHAR(255) NOT NULL COMMENT '商家密码',
                           address VARCHAR(255) COMMENT '商家地址',
                           phone VARCHAR(20) COMMENT '联系电话',
                           tags VARCHAR(255) COMMENT '商家标签（多个用逗号分隔，如：火锅,川菜,24小时）',
                           license_image VARCHAR(255) COMMENT '营业执照图片路径/URL',
                           avatar VARCHAR(255) COMMENT '商家头像路径/URL',
                           is_frozen TINYINT  DEFAULT 0 COMMENT '是否冻结：0-正常 1-冻结',
                           is_deleted TINYINT DEFAULT 0 COMMENT '是否删除：0-正常 1-删除（逻辑删除）',
                           business_hours VARCHAR(100) COMMENT '营业时间（格式：08:00-22:00）',
                           delivery_range TEXT COMMENT '配送范围描述',
                           created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                           updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',

                           INDEX idx_phone (phone),
                           INDEX idx_status (is_frozen, is_deleted)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='商家信息表';



CREATE TABLE  manager (
                          id INT UNSIGNED PRIMARY KEY AUTO_INCREMENT COMMENT '管理员ID（主键）',
                          name VARCHAR(50) NOT NULL COMMENT '管理员姓名',
                          password VARCHAR(255) NOT NULL COMMENT '加密密码（推荐使用bcrypt）',
                          avatar VARCHAR(255) DEFAULT NULL COMMENT '头像URL地址',
                          created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                          updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                          last_login TIMESTAMP NULL DEFAULT NULL COMMENT '最后登录时间',

                          UNIQUE INDEX idx_name (name),
                          INDEX idx_created (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='管理员信息表';


CREATE TABLE `collection`(
                             collection_id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '收藏id',
                             user_id BIGINT  NOT NULL  COMMENT '用户ID',
                             business_id bigint  NOT NULL COMMENT '商家编号ID',
                             collect_date TIMESTAMP   NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '收藏时间',
                             UNIQUE KEY(user_id, business_id), -- 用户对某个商家只能收藏一次
                             FOREIGN KEY (user_id) REFERENCES user(user_id),
                             FOREIGN KEY (business_id) REFERENCES business(business_id)
);



CREATE TABLE `rating`(
                         rate_id  bigint AUTO_INCREMENT PRIMARY KEY COMMENT '评论ID',
                         user_id  bigint   NOT NULL comment '用户编号ID',
                         business_id bigint  NOT NULL comment '商家编号ID',
                         consume_date TIMESTAMP   NOT NULL DEFAULT CURRENT_TIMESTAMP comment '消费时间',
                         consume_count decimal(10,2)  NOT NULL comment '消费金额',
                         rating float CHECK (rating BETWEEN 1 AND 5) comment '用户评分',
                         comments text comment '用户评价',
                         FOREIGN KEY (user_id) REFERENCES user(user_id),
                         FOREIGN KEY (business_id) REFERENCES business(business_id)
);

CREATE TABLE `browsing` (
                            browse_id bigint AUTO_INCREMENT PRIMARY KEY COMMENT '浏览记录唯一标识',
                            user_id bigint NOT NULL COMMENT '关联用户ID',
                            business_id bigint NOT NULL COMMENT '关联商家ID',
                            browse_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '浏览时间',

    -- 外键约束
                            FOREIGN KEY (user_id) REFERENCES user(user_id),
                            FOREIGN KEY (business_id) REFERENCES business(business_id),

    -- 索引优化
                            INDEX idx_user_browse (user_id, browse_time DESC),
                            INDEX idx_business_browse (business_id, browse_time DESC)
) ENGINE=InnoDB COMMENT='用户浏览商家记录表';

