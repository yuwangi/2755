CREATE DATABASE IF NOT EXISTS book_system CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE book_system;

DROP TABLE IF EXISTS `books`;
CREATE TABLE `books` (
  `id` BIGINT NOT NULL AUTO_INCREMENT,
  `title` VARCHAR(255) NOT NULL COMMENT '书名',
  `author` VARCHAR(255) NOT NULL COMMENT '作者',
  `isbn` VARCHAR(20) DEFAULT NULL COMMENT 'ISBN',
  `category` VARCHAR(100) DEFAULT NULL COMMENT '分类',
  `description` TEXT COMMENT '描述',
  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
  `id` BIGINT NOT NULL AUTO_INCREMENT,
  `username` VARCHAR(50) NOT NULL UNIQUE COMMENT '用户名',
  `password` VARCHAR(100) NOT NULL COMMENT '密码',
  `role` VARCHAR(20) DEFAULT 'USER' COMMENT '角色',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 初始数据
INSERT INTO `users` (`username`, `password`, `role`) VALUES ('admin', '$2a$10$etFGjK0JBcdAkW0F5T.90epI/J0MCs9CySmK//33WkMSD.STmjbai', 'ADMIN');

INSERT INTO `books` (`title`, `author`, `isbn`, `category`, `description`) VALUES 
('西游记', '吴承恩', '9787020008735', '名著', '中国古典四大名著之一。'),
('三体', '刘慈欣', '9787536692930', '科幻', '中国当代长篇科幻小说。'),
('活着', '余华', '9787544258975', '文学', '讲述了一个人一生的苦难。'),
('百年孤独', '加西亚·马尔克斯', '9787544253994', '文学', '魔幻现实主义文学的代表作。'),
('解忧杂货店', '东野圭吾', '9787544270878', '推理', '关于秘密、梦想、关怀的故事。');
