-- ----------------------------
-- 博客业务模块表结构（Fzshuai-Weblog 4.X，基线 RuoYi-Vue-Plus 6.1.0）
--
-- 说明：
--   1. 仅包含 14 张 blog_* 表；sys_* 基线表请先导入 ry_vue.sql
--   2. 审计字段对齐官方 BaseEntity：create_dept / create_by / create_time / update_by / update_time
--   3. 新增 del_flag 供 MyBatis-Plus 逻辑删除使用（0 存在 / 1 删除）；保留旧业务字段 is_delete
--   4. 主键由 MyBatis-Plus ASSIGN_ID（雪花算法）生成，故移除 AUTO_INCREMENT
--   5. blog_page / blog_website_config 附带初始化数据
-- ----------------------------

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for blog_album
-- ----------------------------
DROP TABLE IF EXISTS `blog_album`;
CREATE TABLE `blog_album`
(
    `album_id`    bigint(20) NOT NULL COMMENT '主键',
    `album_name`  varchar(20)  NOT NULL COMMENT '相册名',
    `album_desc`  varchar(50)  NOT NULL COMMENT '相册描述',
    `album_cover` varchar(255) NOT NULL COMMENT '相册封面',
    `is_custom_cover` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否自定义封面 0否 1是',
    `is_delete`   tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否删除',
    `status`      tinyint(1) NOT NULL DEFAULT 1 COMMENT '状态值 1公开 2私密',
    `create_dept`      bigint(20)      default null               comment '创建部门',
    `create_by`        bigint(20)      default null               comment '创建者',
    `create_time`      datetime                                   comment '创建时间',
    `update_by`        bigint(20)      default null               comment '更新者',
    `update_time`      datetime                                   comment '更新时间',
    `del_flag`         char(1)         default '0'                comment '删除标志（0代表存在 1代表删除）',
    PRIMARY KEY (`album_id`)
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '相册表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for blog_article
-- ----------------------------
DROP TABLE IF EXISTS `blog_article`;
CREATE TABLE `blog_article`
(
    `article_id`      bigint(20) NOT NULL COMMENT '主键',
    `user_id`         bigint(20) NOT NULL COMMENT '作者id',
    `category_id`     bigint(20) NULL DEFAULT NULL COMMENT '文章分类',
    `article_cover`   varchar(1024) NULL DEFAULT NULL COMMENT '文章缩略图',
    `is_custom_cover` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否自定义封面 0否 1是（1时 article_cover 为OSS ID）',
    `article_title`   varchar(50) NOT NULL COMMENT '标题',
    `article_content` longtext NOT NULL COMMENT '内容',
    `type`            tinyint(1) NOT NULL DEFAULT 0 COMMENT '文章类型 1原创 2转载 3翻译',
    `original_url`    varchar(255) NULL DEFAULT NULL COMMENT '原文链接',
    `is_top`          tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否置顶 0否 1是',
    `is_delete`       tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否删除  0否 1是',
    `status`          tinyint(1) NOT NULL DEFAULT 1 COMMENT '状态值 1公开 2私密 3评论可见',
    `view_count`      int(0) NULL DEFAULT NULL COMMENT '浏览量',
    `create_dept`      bigint(20)      default null               comment '创建部门',
    `create_by`        bigint(20)      default null               comment '创建者',
    `create_time`      datetime                                   comment '创建时间',
    `update_by`        bigint(20)      default null               comment '更新者',
    `update_time`      datetime                                   comment '更新时间',
    `del_flag`         char(1)         default '0'                comment '删除标志（0代表存在 1代表删除）',
    PRIMARY KEY (`article_id`)
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '文章表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for blog_article_tag
-- ----------------------------
DROP TABLE IF EXISTS `blog_article_tag`;
CREATE TABLE `blog_article_tag`
(
    `article_id`  bigint(20) NOT NULL COMMENT '文章id',
    `tag_id`      bigint(20) NOT NULL COMMENT '标签id',
    `create_dept`      bigint(20)      default null               comment '创建部门',
    `create_by`        bigint(20)      default null               comment '创建者',
    `create_time`      datetime                                   comment '创建时间',
    `update_by`        bigint(20)      default null               comment '更新者',
    `update_time`      datetime                                   comment '更新时间',
    `del_flag`         char(1)         default '0'                comment '删除标志（0代表存在 1代表删除）',
    PRIMARY KEY (`article_id`, `tag_id`)
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '文章和文章标签关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for blog_category
-- ----------------------------
DROP TABLE IF EXISTS `blog_category`;
CREATE TABLE `blog_category`
(
    `category_id`   bigint(20) NOT NULL COMMENT '主键',
    `category_name` varchar(20) NOT NULL COMMENT '分类名',
    `create_dept`      bigint(20)      default null               comment '创建部门',
    `create_by`        bigint(20)      default null               comment '创建者',
    `create_time`      datetime                                   comment '创建时间',
    `update_by`        bigint(20)      default null               comment '更新者',
    `update_time`      datetime                                   comment '更新时间',
    `del_flag`         char(1)         default '0'                comment '删除标志（0代表存在 1代表删除）',
    PRIMARY KEY (`category_id`)
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '文章分类表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for blog_chat_record
-- ----------------------------
DROP TABLE IF EXISTS `blog_chat_record`;
CREATE TABLE `blog_chat_record`
(
    `chat_record_id` bigint(20) NOT NULL COMMENT '主键',
    `user_id`        bigint(20) NULL DEFAULT NULL COMMENT '用户id',
    `nickname`       varchar(50)   NOT NULL COMMENT '昵称',
    `avatar`         varchar(255)  NOT NULL COMMENT '头像',
    `content`        varchar(1000) NOT NULL COMMENT '聊天内容',
    `ip_address`     varchar(50)   NOT NULL COMMENT 'ip地址',
    `ip_source`      varchar(255)  NOT NULL COMMENT 'ip来源',
    `type`           tinyint(0) NOT NULL COMMENT '类型',
    `create_dept`      bigint(20)      default null               comment '创建部门',
    `create_by`        bigint(20)      default null               comment '创建者',
    `create_time`      datetime                                   comment '创建时间',
    `update_by`        bigint(20)      default null               comment '更新者',
    `update_time`      datetime                                   comment '更新时间',
    `del_flag`         char(1)         default '0'                comment '删除标志（0代表存在 1代表删除）',
    PRIMARY KEY (`chat_record_id`)
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '聊天记录表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for blog_comment
-- ----------------------------
DROP TABLE IF EXISTS `blog_comment`;
CREATE TABLE `blog_comment`
(
    `comment_id`      bigint(20) NOT NULL COMMENT '主键',
    `user_id`         bigint(20) NOT NULL COMMENT '评论用户Id',
    `topic_id`        bigint(20) NULL DEFAULT NULL COMMENT '评论主题id',
    `comment_content` text NOT NULL COMMENT '评论内容',
    `reply_user_id`   int(0) NULL DEFAULT NULL COMMENT '回复用户id',
    `parent_id`       bigint(20) NULL DEFAULT NULL COMMENT '父评论id',
    `type`            tinyint(0) NOT NULL COMMENT '评论类型 1.文章 2.友链 3.说说',
    `is_delete`       tinyint(0) NOT NULL DEFAULT 0 COMMENT '是否删除  0否 1是',
    `ip_address`      varchar(50) NULL DEFAULT NULL COMMENT '评论IP地址',
    `ip_source`       varchar(50) NULL DEFAULT NULL COMMENT '真实地址',
    `state`           int(0) NULL DEFAULT NULL COMMENT '评论状态',
    `create_dept`      bigint(20)      default null               comment '创建部门',
    `create_by`        bigint(20)      default null               comment '创建者',
    `create_time`      datetime                                   comment '创建时间',
    `update_by`        bigint(20)      default null               comment '更新者',
    `update_time`      datetime                                   comment '更新时间',
    `del_flag`         char(1)         default '0'                comment '删除标志（0代表存在 1代表删除）',
    PRIMARY KEY (`comment_id`)
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '文章评论表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for blog_friend_link
-- ----------------------------
DROP TABLE IF EXISTS `blog_friend_link`;
CREATE TABLE `blog_friend_link`
(
    `friend_link_id` bigint(20) NOT NULL COMMENT '主键',
    `link_name`      varchar(20)  NOT NULL COMMENT '链接名',
    `link_avatar`    varchar(255) NOT NULL COMMENT '链接头像',
    `link_address`   varchar(50)  NOT NULL COMMENT '链接地址',
    `link_intro`     varchar(100) NOT NULL COMMENT '链接介绍',
    `create_dept`      bigint(20)      default null               comment '创建部门',
    `create_by`        bigint(20)      default null               comment '创建者',
    `create_time`      datetime                                   comment '创建时间',
    `update_by`        bigint(20)      default null               comment '更新者',
    `update_time`      datetime                                   comment '更新时间',
    `del_flag`         char(1)         default '0'                comment '删除标志（0代表存在 1代表删除）',
    PRIMARY KEY (`friend_link_id`)
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '友人链接表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for blog_message
-- ----------------------------
DROP TABLE IF EXISTS `blog_message`;
CREATE TABLE `blog_message`
(
    `message_id`      bigint(20) NOT NULL COMMENT '主键',
    `nickname`        varchar(50)  NOT NULL COMMENT '昵称',
    `avatar`          varchar(255) NOT NULL COMMENT '头像',
    `message_content` varchar(255) NOT NULL COMMENT '留言内容',
    `ip_address`      varchar(50)  NOT NULL COMMENT '用户ip',
    `ip_source`       varchar(255) NOT NULL COMMENT '用户地址',
    `time`            tinyint(1) NULL DEFAULT NULL COMMENT '弹幕速度',
    `is_review`       varchar(4)   NOT NULL DEFAULT '1' COMMENT '是否审核',
    `create_dept`      bigint(20)      default null               comment '创建部门',
    `create_by`        bigint(20)      default null               comment '创建者',
    `create_time`      datetime                                   comment '创建时间',
    `update_by`        bigint(20)      default null               comment '更新者',
    `update_time`      datetime                                   comment '更新时间',
    `del_flag`         char(1)         default '0'                comment '删除标志（0代表存在 1代表删除）',
    PRIMARY KEY (`message_id`)
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '留言表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for blog_page
-- ----------------------------
DROP TABLE IF EXISTS `blog_page`;
CREATE TABLE `blog_page`
(
    `page_id`     bigint(20) NOT NULL COMMENT '主键',
    `page_name`   varchar(10)  NOT NULL COMMENT '页面名',
    `page_label`  varchar(20) NULL DEFAULT NULL COMMENT '页面标签',
    `page_cover`  varchar(255) NOT NULL COMMENT '页面封面',
    `is_custom_cover` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否自定义封面 0否 1是（1时 page_cover 为OSS ID）',
    `create_dept`      bigint(20)      default null               comment '创建部门',
    `create_by`        bigint(20)      default null               comment '创建者',
    `create_time`      datetime                                   comment '创建时间',
    `update_by`        bigint(20)      default null               comment '更新者',
    `update_time`      datetime                                   comment '更新时间',
    `del_flag`         char(1)         default '0'                comment '删除标志（0代表存在 1代表删除）',
    PRIMARY KEY (`page_id`)
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '页面表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for blog_photo
-- ----------------------------
DROP TABLE IF EXISTS `blog_photo`;
CREATE TABLE `blog_photo`
(
    `photo_id`    bigint(20) NOT NULL COMMENT '主键',
    `album_id`    bigint(20) NOT NULL COMMENT '相册id',
    `photo_name`  varchar(50)  NOT NULL COMMENT '照片名',
    `photo_desc`  varchar(50) NULL DEFAULT NULL COMMENT '照片描述',
    `photo_src`   varchar(255) NOT NULL COMMENT '照片地址',
    `is_delete`   tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否删除',
    `create_dept`      bigint(20)      default null               comment '创建部门',
    `create_by`        bigint(20)      default null               comment '创建者',
    `create_time`      datetime                                   comment '创建时间',
    `update_by`        bigint(20)      default null               comment '更新者',
    `update_time`      datetime                                   comment '更新时间',
    `del_flag`         char(1)         default '0'                comment '删除标志（0代表存在 1代表删除）',
    PRIMARY KEY (`photo_id`)
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '照片表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for blog_tag
-- ----------------------------
DROP TABLE IF EXISTS `blog_tag`;
CREATE TABLE `blog_tag`
(
    `tag_id`      bigint(20) NOT NULL COMMENT '主键',
    `tag_name`    varchar(20) NOT NULL COMMENT '标签名',
    `create_dept`      bigint(20)      default null               comment '创建部门',
    `create_by`        bigint(20)      default null               comment '创建者',
    `create_time`      datetime                                   comment '创建时间',
    `update_by`        bigint(20)      default null               comment '更新者',
    `update_time`      datetime                                   comment '更新时间',
    `del_flag`         char(1)         default '0'                comment '删除标志（0代表存在 1代表删除）',
    PRIMARY KEY (`tag_id`)
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '文章标签表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for blog_talk
-- ----------------------------
DROP TABLE IF EXISTS `blog_talk`;
CREATE TABLE `blog_talk`
(
    `talk_id`     bigint(20) NOT NULL COMMENT '主键',
    `user_id`     bigint(20) NOT NULL COMMENT '用户id',
    `content`     varchar(2000) NOT NULL COMMENT '说说内容',
    `images`      varchar(2500) NULL DEFAULT NULL COMMENT '图片',
    `is_top`      tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否置顶',
    `status`      tinyint(1) NOT NULL DEFAULT 1 COMMENT '状态 1.公开 2.私密',
    `create_dept`      bigint(20)      default null               comment '创建部门',
    `create_by`        bigint(20)      default null               comment '创建者',
    `create_time`      datetime                                   comment '创建时间',
    `update_by`        bigint(20)      default null               comment '更新者',
    `update_time`      datetime                                   comment '更新时间',
    `del_flag`         char(1)         default '0'                comment '删除标志（0代表存在 1代表删除）',
    PRIMARY KEY (`talk_id`)
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '说说表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for blog_unique_view
-- ----------------------------
DROP TABLE IF EXISTS `blog_unique_view`;
CREATE TABLE `blog_unique_view`
(
    `unique_view_id` bigint(20) NOT NULL COMMENT '主键',
    `views_count`    bigint(20) NOT NULL COMMENT '访问量',
    `create_dept`      bigint(20)      default null               comment '创建部门',
    `create_by`        bigint(20)      default null               comment '创建者',
    `create_time`      datetime                                   comment '创建时间',
    `update_by`        bigint(20)      default null               comment '更新者',
    `update_time`      datetime                                   comment '更新时间',
    `del_flag`         char(1)         default '0'                comment '删除标志（0代表存在 1代表删除）',
    PRIMARY KEY (`unique_view_id`)
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '访问量表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for blog_website_config
-- ----------------------------
DROP TABLE IF EXISTS `blog_website_config`;
CREATE TABLE `blog_website_config`
(
    `website_config_id` bigint(20) NOT NULL COMMENT '主键',
    `config`            varchar(2000) NULL DEFAULT NULL COMMENT '配置信息',
    `create_dept`      bigint(20)      default null               comment '创建部门',
    `create_by`        bigint(20)      default null               comment '创建者',
    `create_time`      datetime                                   comment '创建时间',
    `update_by`        bigint(20)      default null               comment '更新者',
    `update_time`      datetime                                   comment '更新时间',
    `del_flag`         char(1)         default '0'                comment '删除标志（0代表存在 1代表删除）',
    PRIMARY KEY (`website_config_id`)
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '网站配置表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- 初始化数据：博客自定义页面
-- ----------------------------
INSERT INTO `blog_page` (`page_id`, `page_name`, `page_label`, `page_cover`, `is_custom_cover`, `create_dept`, `create_by`, `create_time`, `update_by`, `update_time`, `del_flag`)
VALUES (1679141068434329601, '首页', 'home', '1679140170198962177', 1, 103, 1, '2023-07-12 22:50:02', 1, '2023-07-12 22:50:02', '0');

-- ----------------------------
-- 初始化数据：网站配置（config 为 JSON，其中的 OSS id 需按环境替换）
-- ----------------------------
INSERT INTO `blog_website_config` (`website_config_id`, `config`, `create_dept`, `create_by`, `create_time`, `update_by`, `update_time`, `del_flag`)
VALUES (1,
        '{"alipayQRCode":"1677923605801598977","gitee":"111","github":"111","isChatRoom":0,"isCommentReview":0,"isEmailNotice":0,"isMessageReview":0,"isMusicPlayer":0,"isReward":1,"qq":"111","socialLoginList":["qq"],"socialUrlList":[],"touristAvatar":"1677923546934542337","userAvatar":"1677923536952098817","websiteAuthor":"111","websiteAvatar":"1677923328549715969","websiteCreateTime":"2023-06-12","websiteIntro":"111","websiteName":"111","websiteNotice":"111","websiteRecordNo":"111","websocketUrl":"","weiXinQRCode":"1677923596922257410"}',
        103, 1, '2021-08-09 19:37:30', 1, '2023-07-09 14:12:39', '0');

SET FOREIGN_KEY_CHECKS = 1;
