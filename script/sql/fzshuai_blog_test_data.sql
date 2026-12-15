-- ----------------------------
-- 博客测试数据脚本（仅用于开发/测试环境）
-- 适用版本：RuoYi-Vue-Plus 6.1.0 / Fzshuai-Weblog 4.X
-- 固定 ID，重复执行先按 ID 清理再插入，结果一致
-- 用户密码统一为 admin123（复用 admin 的 BCrypt 密码）
-- ----------------------------

-- 清理测试数据
delete from sys_user where user_id between 1001 and 1999;
delete from blog_article_tag where article_id between 1001 and 1999;
delete from blog_comment where comment_id between 1001 and 1999;
delete from blog_message where message_id between 1001 and 1999;
delete from blog_friend_link where friend_link_id between 1001 and 1999;
delete from blog_talk where talk_id between 1001 and 1999;
delete from blog_photo where photo_id between 1001 and 1999;
delete from blog_album where album_id between 1001 and 1999;
delete from blog_article where article_id between 1001 and 1999;
delete from blog_tag where tag_id between 1001 and 1999;
delete from blog_category where category_id between 1001 and 1999;
delete from blog_unique_view where unique_view_id between 1001 and 1999;
delete from blog_page where page_id between 1001 and 1999 or page_id = 1679141068434329601;
delete from blog_website_config where website_config_id = 1 or website_config_id between 1001 and 1999;

-- 用户：admin + 5 个测试用户
INSERT INTO sys_user (user_id, dept_id, user_name, nick_name, user_type, email, phone_number, gender, avatar, password, status, del_flag, login_ip, login_date, create_dept, create_by, create_time, update_by, update_time, remark) VALUES (1001, 1761000000000000103, 'blog01', '博客用户01', 'sys_user', 'blog01@example.com', '13800000001', '0', null, '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', null, 1761000000000000103, 1761100000000000001, '2026-01-05 10:00:00', null, null, '博客测试用户');
INSERT INTO sys_user (user_id, dept_id, user_name, nick_name, user_type, email, phone_number, gender, avatar, password, status, del_flag, login_ip, login_date, create_dept, create_by, create_time, update_by, update_time, remark) VALUES (1002, 1761000000000000103, 'blog02', '博客用户02', 'sys_user', 'blog02@example.com', '13800000002', '0', null, '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', null, 1761000000000000103, 1761100000000000001, '2026-01-05 10:01:00', null, null, '博客测试用户');
INSERT INTO sys_user (user_id, dept_id, user_name, nick_name, user_type, email, phone_number, gender, avatar, password, status, del_flag, login_ip, login_date, create_dept, create_by, create_time, update_by, update_time, remark) VALUES (1003, 1761000000000000103, 'blog03', '博客用户03', 'sys_user', 'blog03@example.com', '13800000003', '1', null, '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', null, 1761000000000000103, 1761100000000000001, '2026-01-05 10:02:00', null, null, '博客测试用户');
INSERT INTO sys_user (user_id, dept_id, user_name, nick_name, user_type, email, phone_number, gender, avatar, password, status, del_flag, login_ip, login_date, create_dept, create_by, create_time, update_by, update_time, remark) VALUES (1004, 1761000000000000103, 'blog04', '博客用户04', 'sys_user', 'blog04@example.com', '13800000004', '0', null, '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', null, 1761000000000000103, 1761100000000000001, '2026-01-05 10:03:00', null, null, '博客测试用户');
INSERT INTO sys_user (user_id, dept_id, user_name, nick_name, user_type, email, phone_number, gender, avatar, password, status, del_flag, login_ip, login_date, create_dept, create_by, create_time, update_by, update_time, remark) VALUES (1005, 1761000000000000103, 'blog05', '博客用户05', 'sys_user', 'blog05@example.com', '13800000005', '1', null, '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', null, 1761000000000000103, 1761100000000000001, '2026-01-05 10:04:00', null, null, '博客测试用户');

-- 分类 6 / 标签 12
INSERT INTO blog_category (category_id, category_name, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1001, '后端开发', 1761000000000000103, 1761100000000000001, '2026-01-11 09:30:00', null, null, '0');
INSERT INTO blog_category (category_id, category_name, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1002, '前端开发', 1761000000000000103, 1761100000000000001, '2026-01-12 09:30:00', null, null, '0');
INSERT INTO blog_category (category_id, category_name, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1003, '数据库', 1761000000000000103, 1761100000000000001, '2026-01-13 09:30:00', null, null, '0');
INSERT INTO blog_category (category_id, category_name, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1004, '运维部署', 1761000000000000103, 1761100000000000001, '2026-01-14 09:30:00', null, null, '0');
INSERT INTO blog_category (category_id, category_name, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1005, '生活随笔', 1761000000000000103, 1761100000000000001, '2026-01-15 09:30:00', null, null, '0');
INSERT INTO blog_category (category_id, category_name, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1006, '读书笔记', 1761000000000000103, 1761100000000000001, '2026-01-16 09:30:00', null, null, '0');
INSERT INTO blog_tag (tag_id, tag_name, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1001, 'Java', 1761000000000000103, 1761100000000000001, '2026-01-11 09:30:00', null, null, '0');
INSERT INTO blog_tag (tag_id, tag_name, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1002, 'Spring Boot', 1761000000000000103, 1761100000000000001, '2026-01-12 09:30:00', null, null, '0');
INSERT INTO blog_tag (tag_id, tag_name, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1003, 'MySQL', 1761000000000000103, 1761100000000000001, '2026-01-13 09:30:00', null, null, '0');
INSERT INTO blog_tag (tag_id, tag_name, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1004, 'Redis', 1761000000000000103, 1761100000000000001, '2026-01-14 09:30:00', null, null, '0');
INSERT INTO blog_tag (tag_id, tag_name, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1005, 'Docker', 1761000000000000103, 1761100000000000001, '2026-01-15 09:30:00', null, null, '0');
INSERT INTO blog_tag (tag_id, tag_name, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1006, 'Linux', 1761000000000000103, 1761100000000000001, '2026-01-16 09:30:00', null, null, '0');
INSERT INTO blog_tag (tag_id, tag_name, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1007, 'Vue', 1761000000000000103, 1761100000000000001, '2026-01-17 09:30:00', null, null, '0');
INSERT INTO blog_tag (tag_id, tag_name, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1008, 'TypeScript', 1761000000000000103, 1761100000000000001, '2026-01-18 09:30:00', null, null, '0');
INSERT INTO blog_tag (tag_id, tag_name, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1009, '算法', 1761000000000000103, 1761100000000000001, '2026-01-19 09:30:00', null, null, '0');
INSERT INTO blog_tag (tag_id, tag_name, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1010, '设计模式', 1761000000000000103, 1761100000000000001, '2026-01-20 09:30:00', null, null, '0');
INSERT INTO blog_tag (tag_id, tag_name, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1011, '随笔', 1761000000000000103, 1761100000000000001, '2026-01-21 09:30:00', null, null, '0');
INSERT INTO blog_tag (tag_id, tag_name, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1012, '工具', 1761000000000000103, 1761100000000000001, '2026-01-22 09:30:00', null, null, '0');

-- 文章 20 篇（Markdown，覆盖原创/转载/翻译/置顶/草稿/私密）
INSERT INTO blog_article (article_id, user_id, category_id, article_cover, article_title, article_content, type, original_url, is_top, is_delete, status, view_count, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1001, 1761100000000000001, 1001, 'https://picsum.photos/seed/cover-1001/800/450', 'Spring Boot 3 整合 MyBatis-Plus 实战', '## Spring Boot 3 整合 MyBatis-Plus 实战

这是第 1 篇测试文章的正文内容，用于验证 Markdown 渲染与列表展示。

### 小节一

Spring Boot 3 与 MyBatis-Plus 的整合并不复杂，关键是理清依赖版本与自动配置的边界。下面给出一段示例代码：

```java
@Service
@RequiredArgsConstructor
public class ArticleServiceImpl implements IArticleService {

    private final ArticleMapper articleMapper;

    public List<ArticleVo> listArticle() {
        return articleMapper.selectVoList();
    }
}
```

### 小节二

- 第一点：保持依赖版本一致，避免自动配置冲突
- 第二点：自定义 SQL 记得过滤 `del_flag = ''0''`
- 第三点：分页查询统一使用 `PageQuery` 与 `PageResult`

> 引用：好的架构不是一蹴而就的，而是在持续演进中逐渐清晰。

### 小节三

| 项目 | 说明 |
| --- | --- |
| 框架 | RuoYi-Vue-Plus 6.1.0 |
| JDK | 21 |
| 数据库 | MySQL 8 |

![配图](https://picsum.photos/seed/article-1/800/400)

以上内容为测试数据，欢迎在评论区留言交流。
', 1, null, 1, 0, 1, 1991, 1761000000000000103, 1761100000000000001, '2026-01-11 09:30:00', null, null, '0');
INSERT INTO blog_article (article_id, user_id, category_id, article_cover, article_title, article_content, type, original_url, is_top, is_delete, status, view_count, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1002, 1761100000000000001, 1001, 'https://picsum.photos/seed/cover-1002/800/450', 'RuoYi-Vue-Plus 6.1.0 升级踩坑记', '## RuoYi-Vue-Plus 6.1.0 升级踩坑记

这是第 2 篇测试文章的正文内容，用于验证 Markdown 渲染与列表展示。

### 小节一

Spring Boot 3 与 MyBatis-Plus 的整合并不复杂，关键是理清依赖版本与自动配置的边界。下面给出一段示例代码：

```java
@Service
@RequiredArgsConstructor
public class ArticleServiceImpl implements IArticleService {

    private final ArticleMapper articleMapper;

    public List<ArticleVo> listArticle() {
        return articleMapper.selectVoList();
    }
}
```

### 小节二

- 第一点：保持依赖版本一致，避免自动配置冲突
- 第二点：自定义 SQL 记得过滤 `del_flag = ''0''`
- 第三点：分页查询统一使用 `PageQuery` 与 `PageResult`

> 引用：好的架构不是一蹴而就的，而是在持续演进中逐渐清晰。

### 小节三

| 项目 | 说明 |
| --- | --- |
| 框架 | RuoYi-Vue-Plus 6.1.0 |
| JDK | 21 |
| 数据库 | MySQL 8 |

![配图](https://picsum.photos/seed/article-2/800/400)

以上内容为测试数据，欢迎在评论区留言交流。
', 1, null, 1, 0, 1, 134, 1761000000000000103, 1761100000000000001, '2026-01-12 09:30:00', null, null, '0');
INSERT INTO blog_article (article_id, user_id, category_id, article_cover, article_title, article_content, type, original_url, is_top, is_delete, status, view_count, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1003, 1001, 1003, 'https://picsum.photos/seed/cover-1003/800/450', 'MySQL 8 索引优化实践', '## MySQL 8 索引优化实践

这是第 3 篇测试文章的正文内容，用于验证 Markdown 渲染与列表展示。

### 小节一

Spring Boot 3 与 MyBatis-Plus 的整合并不复杂，关键是理清依赖版本与自动配置的边界。下面给出一段示例代码：

```java
@Service
@RequiredArgsConstructor
public class ArticleServiceImpl implements IArticleService {

    private final ArticleMapper articleMapper;

    public List<ArticleVo> listArticle() {
        return articleMapper.selectVoList();
    }
}
```

### 小节二

- 第一点：保持依赖版本一致，避免自动配置冲突
- 第二点：自定义 SQL 记得过滤 `del_flag = ''0''`
- 第三点：分页查询统一使用 `PageQuery` 与 `PageResult`

> 引用：好的架构不是一蹴而就的，而是在持续演进中逐渐清晰。

### 小节三

| 项目 | 说明 |
| --- | --- |
| 框架 | RuoYi-Vue-Plus 6.1.0 |
| JDK | 21 |
| 数据库 | MySQL 8 |

![配图](https://picsum.photos/seed/article-3/800/400)

以上内容为测试数据，欢迎在评论区留言交流。
', 1, null, 0, 0, 1, 3330, 1761000000000000103, 1761100000000000001, '2026-01-13 09:30:00', null, null, '0');
INSERT INTO blog_article (article_id, user_id, category_id, article_cover, article_title, article_content, type, original_url, is_top, is_delete, status, view_count, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1004, 1002, 1001, 'https://picsum.photos/seed/cover-1004/800/450', 'Redis 缓存穿透与雪崩解决方案', '## Redis 缓存穿透与雪崩解决方案

这是第 4 篇测试文章的正文内容，用于验证 Markdown 渲染与列表展示。

### 小节一

Spring Boot 3 与 MyBatis-Plus 的整合并不复杂，关键是理清依赖版本与自动配置的边界。下面给出一段示例代码：

```java
@Service
@RequiredArgsConstructor
public class ArticleServiceImpl implements IArticleService {

    private final ArticleMapper articleMapper;

    public List<ArticleVo> listArticle() {
        return articleMapper.selectVoList();
    }
}
```

### 小节二

- 第一点：保持依赖版本一致，避免自动配置冲突
- 第二点：自定义 SQL 记得过滤 `del_flag = ''0''`
- 第三点：分页查询统一使用 `PageQuery` 与 `PageResult`

> 引用：好的架构不是一蹴而就的，而是在持续演进中逐渐清晰。

### 小节三

| 项目 | 说明 |
| --- | --- |
| 框架 | RuoYi-Vue-Plus 6.1.0 |
| JDK | 21 |
| 数据库 | MySQL 8 |

![配图](https://picsum.photos/seed/article-4/800/400)

以上内容为测试数据，欢迎在评论区留言交流。
', 1, null, 0, 0, 1, 4752, 1761000000000000103, 1761100000000000001, '2026-01-14 09:30:00', null, null, '0');
INSERT INTO blog_article (article_id, user_id, category_id, article_cover, article_title, article_content, type, original_url, is_top, is_delete, status, view_count, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1005, 1761100000000000001, 1004, 'https://picsum.photos/seed/cover-1005/800/450', 'Docker Compose 部署个人博客', '## Docker Compose 部署个人博客

这是第 5 篇测试文章的正文内容，用于验证 Markdown 渲染与列表展示。

### 小节一

Spring Boot 3 与 MyBatis-Plus 的整合并不复杂，关键是理清依赖版本与自动配置的边界。下面给出一段示例代码：

```java
@Service
@RequiredArgsConstructor
public class ArticleServiceImpl implements IArticleService {

    private final ArticleMapper articleMapper;

    public List<ArticleVo> listArticle() {
        return articleMapper.selectVoList();
    }
}
```

### 小节二

- 第一点：保持依赖版本一致，避免自动配置冲突
- 第二点：自定义 SQL 记得过滤 `del_flag = ''0''`
- 第三点：分页查询统一使用 `PageQuery` 与 `PageResult`

> 引用：好的架构不是一蹴而就的，而是在持续演进中逐渐清晰。

### 小节三

| 项目 | 说明 |
| --- | --- |
| 框架 | RuoYi-Vue-Plus 6.1.0 |
| JDK | 21 |
| 数据库 | MySQL 8 |

![配图](https://picsum.photos/seed/article-5/800/400)

以上内容为测试数据，欢迎在评论区留言交流。
', 1, null, 0, 0, 1, 4449, 1761000000000000103, 1761100000000000001, '2026-01-15 09:30:00', null, null, '0');
INSERT INTO blog_article (article_id, user_id, category_id, article_cover, article_title, article_content, type, original_url, is_top, is_delete, status, view_count, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1006, 1003, 1002, 'https://picsum.photos/seed/cover-1006/800/450', 'Vue 3 组合式 API 入门', '## Vue 3 组合式 API 入门

这是第 6 篇测试文章的正文内容，用于验证 Markdown 渲染与列表展示。

### 小节一

Spring Boot 3 与 MyBatis-Plus 的整合并不复杂，关键是理清依赖版本与自动配置的边界。下面给出一段示例代码：

```java
@Service
@RequiredArgsConstructor
public class ArticleServiceImpl implements IArticleService {

    private final ArticleMapper articleMapper;

    public List<ArticleVo> listArticle() {
        return articleMapper.selectVoList();
    }
}
```

### 小节二

- 第一点：保持依赖版本一致，避免自动配置冲突
- 第二点：自定义 SQL 记得过滤 `del_flag = ''0''`
- 第三点：分页查询统一使用 `PageQuery` 与 `PageResult`

> 引用：好的架构不是一蹴而就的，而是在持续演进中逐渐清晰。

### 小节三

| 项目 | 说明 |
| --- | --- |
| 框架 | RuoYi-Vue-Plus 6.1.0 |
| JDK | 21 |
| 数据库 | MySQL 8 |

![配图](https://picsum.photos/seed/article-6/800/400)

以上内容为测试数据，欢迎在评论区留言交流。
', 2, 'https://cn.vuejs.org/guide/extras/composition-api-faq.html', 0, 0, 1, 498, 1761000000000000103, 1761100000000000001, '2026-01-16 09:30:00', null, null, '0');
INSERT INTO blog_article (article_id, user_id, category_id, article_cover, article_title, article_content, type, original_url, is_top, is_delete, status, view_count, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1007, 1003, 1002, 'https://picsum.photos/seed/cover-1007/800/450', 'TypeScript 类型体操小结', '## TypeScript 类型体操小结

这是第 7 篇测试文章的正文内容，用于验证 Markdown 渲染与列表展示。

### 小节一

Spring Boot 3 与 MyBatis-Plus 的整合并不复杂，关键是理清依赖版本与自动配置的边界。下面给出一段示例代码：

```java
@Service
@RequiredArgsConstructor
public class ArticleServiceImpl implements IArticleService {

    private final ArticleMapper articleMapper;

    public List<ArticleVo> listArticle() {
        return articleMapper.selectVoList();
    }
}
```

### 小节二

- 第一点：保持依赖版本一致，避免自动配置冲突
- 第二点：自定义 SQL 记得过滤 `del_flag = ''0''`
- 第三点：分页查询统一使用 `PageQuery` 与 `PageResult`

> 引用：好的架构不是一蹴而就的，而是在持续演进中逐渐清晰。

### 小节三

| 项目 | 说明 |
| --- | --- |
| 框架 | RuoYi-Vue-Plus 6.1.0 |
| JDK | 21 |
| 数据库 | MySQL 8 |

![配图](https://picsum.photos/seed/article-7/800/400)

以上内容为测试数据，欢迎在评论区留言交流。
', 2, 'https://www.typescriptlang.org/docs/handbook/2/types-from-types.html', 0, 0, 1, 5171, 1761000000000000103, 1761100000000000001, '2026-01-17 09:30:00', null, null, '0');
INSERT INTO blog_article (article_id, user_id, category_id, article_cover, article_title, article_content, type, original_url, is_top, is_delete, status, view_count, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1008, 1004, 1004, 'https://picsum.photos/seed/cover-1008/800/450', 'Linux 常用命令清单', '## Linux 常用命令清单

这是第 8 篇测试文章的正文内容，用于验证 Markdown 渲染与列表展示。

### 小节一

Spring Boot 3 与 MyBatis-Plus 的整合并不复杂，关键是理清依赖版本与自动配置的边界。下面给出一段示例代码：

```java
@Service
@RequiredArgsConstructor
public class ArticleServiceImpl implements IArticleService {

    private final ArticleMapper articleMapper;

    public List<ArticleVo> listArticle() {
        return articleMapper.selectVoList();
    }
}
```

### 小节二

- 第一点：保持依赖版本一致，避免自动配置冲突
- 第二点：自定义 SQL 记得过滤 `del_flag = ''0''`
- 第三点：分页查询统一使用 `PageQuery` 与 `PageResult`

> 引用：好的架构不是一蹴而就的，而是在持续演进中逐渐清晰。

### 小节三

| 项目 | 说明 |
| --- | --- |
| 框架 | RuoYi-Vue-Plus 6.1.0 |
| JDK | 21 |
| 数据库 | MySQL 8 |

![配图](https://picsum.photos/seed/article-8/800/400)

以上内容为测试数据，欢迎在评论区留言交流。
', 1, null, 0, 0, 1, 817, 1761000000000000103, 1761100000000000001, '2026-01-18 09:30:00', null, null, '0');
INSERT INTO blog_article (article_id, user_id, category_id, article_cover, article_title, article_content, type, original_url, is_top, is_delete, status, view_count, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1009, 1001, 1001, 'https://picsum.photos/seed/cover-1009/800/450', '算法学习：二分查找详解', '## 算法学习：二分查找详解

这是第 9 篇测试文章的正文内容，用于验证 Markdown 渲染与列表展示。

### 小节一

Spring Boot 3 与 MyBatis-Plus 的整合并不复杂，关键是理清依赖版本与自动配置的边界。下面给出一段示例代码：

```java
@Service
@RequiredArgsConstructor
public class ArticleServiceImpl implements IArticleService {

    private final ArticleMapper articleMapper;

    public List<ArticleVo> listArticle() {
        return articleMapper.selectVoList();
    }
}
```

### 小节二

- 第一点：保持依赖版本一致，避免自动配置冲突
- 第二点：自定义 SQL 记得过滤 `del_flag = ''0''`
- 第三点：分页查询统一使用 `PageQuery` 与 `PageResult`

> 引用：好的架构不是一蹴而就的，而是在持续演进中逐渐清晰。

### 小节三

| 项目 | 说明 |
| --- | --- |
| 框架 | RuoYi-Vue-Plus 6.1.0 |
| JDK | 21 |
| 数据库 | MySQL 8 |

![配图](https://picsum.photos/seed/article-9/800/400)

以上内容为测试数据，欢迎在评论区留言交流。
', 1, null, 0, 0, 1, 1537, 1761000000000000103, 1761100000000000001, '2026-01-19 09:30:00', null, null, '0');
INSERT INTO blog_article (article_id, user_id, category_id, article_cover, article_title, article_content, type, original_url, is_top, is_delete, status, view_count, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1010, 1002, 1001, 'https://picsum.photos/seed/cover-1010/800/450', '设计模式之策略模式', '## 设计模式之策略模式

这是第 10 篇测试文章的正文内容，用于验证 Markdown 渲染与列表展示。

### 小节一

Spring Boot 3 与 MyBatis-Plus 的整合并不复杂，关键是理清依赖版本与自动配置的边界。下面给出一段示例代码：

```java
@Service
@RequiredArgsConstructor
public class ArticleServiceImpl implements IArticleService {

    private final ArticleMapper articleMapper;

    public List<ArticleVo> listArticle() {
        return articleMapper.selectVoList();
    }
}
```

### 小节二

- 第一点：保持依赖版本一致，避免自动配置冲突
- 第二点：自定义 SQL 记得过滤 `del_flag = ''0''`
- 第三点：分页查询统一使用 `PageQuery` 与 `PageResult`

> 引用：好的架构不是一蹴而就的，而是在持续演进中逐渐清晰。

### 小节三

| 项目 | 说明 |
| --- | --- |
| 框架 | RuoYi-Vue-Plus 6.1.0 |
| JDK | 21 |
| 数据库 | MySQL 8 |

![配图](https://picsum.photos/seed/article-10/800/400)

以上内容为测试数据，欢迎在评论区留言交流。
', 1, null, 0, 0, 1, 4181, 1761000000000000103, 1761100000000000001, '2026-01-20 09:30:00', null, null, '0');
INSERT INTO blog_article (article_id, user_id, category_id, article_cover, article_title, article_content, type, original_url, is_top, is_delete, status, view_count, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1011, 1005, 1005, 'https://picsum.photos/seed/cover-1011/800/450', '生活中的时间管理', '## 生活中的时间管理

这是第 11 篇测试文章的正文内容，用于验证 Markdown 渲染与列表展示。

### 小节一

Spring Boot 3 与 MyBatis-Plus 的整合并不复杂，关键是理清依赖版本与自动配置的边界。下面给出一段示例代码：

```java
@Service
@RequiredArgsConstructor
public class ArticleServiceImpl implements IArticleService {

    private final ArticleMapper articleMapper;

    public List<ArticleVo> listArticle() {
        return articleMapper.selectVoList();
    }
}
```

### 小节二

- 第一点：保持依赖版本一致，避免自动配置冲突
- 第二点：自定义 SQL 记得过滤 `del_flag = ''0''`
- 第三点：分页查询统一使用 `PageQuery` 与 `PageResult`

> 引用：好的架构不是一蹴而就的，而是在持续演进中逐渐清晰。

### 小节三

| 项目 | 说明 |
| --- | --- |
| 框架 | RuoYi-Vue-Plus 6.1.0 |
| JDK | 21 |
| 数据库 | MySQL 8 |

![配图](https://picsum.photos/seed/article-11/800/400)

以上内容为测试数据，欢迎在评论区留言交流。
', 1, null, 0, 0, 1, 190, 1761000000000000103, 1761100000000000001, '2026-01-21 09:30:00', null, null, '0');
INSERT INTO blog_article (article_id, user_id, category_id, article_cover, article_title, article_content, type, original_url, is_top, is_delete, status, view_count, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1012, 1005, 1006, 'https://picsum.photos/seed/cover-1012/800/450', '《人月神话》读书笔记', '## 《人月神话》读书笔记

这是第 12 篇测试文章的正文内容，用于验证 Markdown 渲染与列表展示。

### 小节一

Spring Boot 3 与 MyBatis-Plus 的整合并不复杂，关键是理清依赖版本与自动配置的边界。下面给出一段示例代码：

```java
@Service
@RequiredArgsConstructor
public class ArticleServiceImpl implements IArticleService {

    private final ArticleMapper articleMapper;

    public List<ArticleVo> listArticle() {
        return articleMapper.selectVoList();
    }
}
```

### 小节二

- 第一点：保持依赖版本一致，避免自动配置冲突
- 第二点：自定义 SQL 记得过滤 `del_flag = ''0''`
- 第三点：分页查询统一使用 `PageQuery` 与 `PageResult`

> 引用：好的架构不是一蹴而就的，而是在持续演进中逐渐清晰。

### 小节三

| 项目 | 说明 |
| --- | --- |
| 框架 | RuoYi-Vue-Plus 6.1.0 |
| JDK | 21 |
| 数据库 | MySQL 8 |

![配图](https://picsum.photos/seed/article-12/800/400)

以上内容为测试数据，欢迎在评论区留言交流。
', 1, null, 0, 0, 1, 389, 1761000000000000103, 1761100000000000001, '2026-01-22 09:30:00', null, null, '0');
INSERT INTO blog_article (article_id, user_id, category_id, article_cover, article_title, article_content, type, original_url, is_top, is_delete, status, view_count, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1013, 1761100000000000001, 1001, 'https://picsum.photos/seed/cover-1013/800/450', '未完成的草稿：微服务拆分思考', '## 未完成的草稿：微服务拆分思考

这是第 13 篇测试文章的正文内容，用于验证 Markdown 渲染与列表展示。

### 小节一

Spring Boot 3 与 MyBatis-Plus 的整合并不复杂，关键是理清依赖版本与自动配置的边界。下面给出一段示例代码：

```java
@Service
@RequiredArgsConstructor
public class ArticleServiceImpl implements IArticleService {

    private final ArticleMapper articleMapper;

    public List<ArticleVo> listArticle() {
        return articleMapper.selectVoList();
    }
}
```

### 小节二

- 第一点：保持依赖版本一致，避免自动配置冲突
- 第二点：自定义 SQL 记得过滤 `del_flag = ''0''`
- 第三点：分页查询统一使用 `PageQuery` 与 `PageResult`

> 引用：好的架构不是一蹴而就的，而是在持续演进中逐渐清晰。

### 小节三

| 项目 | 说明 |
| --- | --- |
| 框架 | RuoYi-Vue-Plus 6.1.0 |
| JDK | 21 |
| 数据库 | MySQL 8 |

![配图](https://picsum.photos/seed/article-13/800/400)

以上内容为测试数据，欢迎在评论区留言交流。
', 1, null, 0, 0, 3, 383, 1761000000000000103, 1761100000000000001, '2026-01-23 09:30:00', null, null, '0');
INSERT INTO blog_article (article_id, user_id, category_id, article_cover, article_title, article_content, type, original_url, is_top, is_delete, status, view_count, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1014, 1761100000000000001, 1004, 'https://picsum.photos/seed/cover-1014/800/450', '内部备忘：服务器清单', '## 内部备忘：服务器清单

这是第 14 篇测试文章的正文内容，用于验证 Markdown 渲染与列表展示。

### 小节一

Spring Boot 3 与 MyBatis-Plus 的整合并不复杂，关键是理清依赖版本与自动配置的边界。下面给出一段示例代码：

```java
@Service
@RequiredArgsConstructor
public class ArticleServiceImpl implements IArticleService {

    private final ArticleMapper articleMapper;

    public List<ArticleVo> listArticle() {
        return articleMapper.selectVoList();
    }
}
```

### 小节二

- 第一点：保持依赖版本一致，避免自动配置冲突
- 第二点：自定义 SQL 记得过滤 `del_flag = ''0''`
- 第三点：分页查询统一使用 `PageQuery` 与 `PageResult`

> 引用：好的架构不是一蹴而就的，而是在持续演进中逐渐清晰。

### 小节三

| 项目 | 说明 |
| --- | --- |
| 框架 | RuoYi-Vue-Plus 6.1.0 |
| JDK | 21 |
| 数据库 | MySQL 8 |

![配图](https://picsum.photos/seed/article-14/800/400)

以上内容为测试数据，欢迎在评论区留言交流。
', 1, null, 0, 0, 2, 2196, 1761000000000000103, 1761100000000000001, '2026-01-24 09:30:00', null, null, '0');
INSERT INTO blog_article (article_id, user_id, category_id, article_cover, article_title, article_content, type, original_url, is_top, is_delete, status, view_count, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1015, 1001, 1001, 'https://picsum.photos/seed/cover-1015/800/450', '团队协作中的 Git 规范', '## 团队协作中的 Git 规范

这是第 15 篇测试文章的正文内容，用于验证 Markdown 渲染与列表展示。

### 小节一

Spring Boot 3 与 MyBatis-Plus 的整合并不复杂，关键是理清依赖版本与自动配置的边界。下面给出一段示例代码：

```java
@Service
@RequiredArgsConstructor
public class ArticleServiceImpl implements IArticleService {

    private final ArticleMapper articleMapper;

    public List<ArticleVo> listArticle() {
        return articleMapper.selectVoList();
    }
}
```

### 小节二

- 第一点：保持依赖版本一致，避免自动配置冲突
- 第二点：自定义 SQL 记得过滤 `del_flag = ''0''`
- 第三点：分页查询统一使用 `PageQuery` 与 `PageResult`

> 引用：好的架构不是一蹴而就的，而是在持续演进中逐渐清晰。

### 小节三

| 项目 | 说明 |
| --- | --- |
| 框架 | RuoYi-Vue-Plus 6.1.0 |
| JDK | 21 |
| 数据库 | MySQL 8 |

![配图](https://picsum.photos/seed/article-15/800/400)

以上内容为测试数据，欢迎在评论区留言交流。
', 1, null, 0, 0, 1, 2541, 1761000000000000103, 1761100000000000001, '2026-01-25 09:30:00', null, null, '0');
INSERT INTO blog_article (article_id, user_id, category_id, article_cover, article_title, article_content, type, original_url, is_top, is_delete, status, view_count, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1016, 1004, 1004, 'https://picsum.photos/seed/cover-1016/800/450', 'Nginx 反向代理配置指南', '## Nginx 反向代理配置指南

这是第 16 篇测试文章的正文内容，用于验证 Markdown 渲染与列表展示。

### 小节一

Spring Boot 3 与 MyBatis-Plus 的整合并不复杂，关键是理清依赖版本与自动配置的边界。下面给出一段示例代码：

```java
@Service
@RequiredArgsConstructor
public class ArticleServiceImpl implements IArticleService {

    private final ArticleMapper articleMapper;

    public List<ArticleVo> listArticle() {
        return articleMapper.selectVoList();
    }
}
```

### 小节二

- 第一点：保持依赖版本一致，避免自动配置冲突
- 第二点：自定义 SQL 记得过滤 `del_flag = ''0''`
- 第三点：分页查询统一使用 `PageQuery` 与 `PageResult`

> 引用：好的架构不是一蹴而就的，而是在持续演进中逐渐清晰。

### 小节三

| 项目 | 说明 |
| --- | --- |
| 框架 | RuoYi-Vue-Plus 6.1.0 |
| JDK | 21 |
| 数据库 | MySQL 8 |

![配图](https://picsum.photos/seed/article-16/800/400)

以上内容为测试数据，欢迎在评论区留言交流。
', 1, null, 0, 0, 1, 1637, 1761000000000000103, 1761100000000000001, '2026-01-26 09:30:00', null, null, '0');
INSERT INTO blog_article (article_id, user_id, category_id, article_cover, article_title, article_content, type, original_url, is_top, is_delete, status, view_count, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1017, 1002, 1001, 'https://picsum.photos/seed/cover-1017/800/450', '消息队列选型对比', '## 消息队列选型对比

这是第 17 篇测试文章的正文内容，用于验证 Markdown 渲染与列表展示。

### 小节一

Spring Boot 3 与 MyBatis-Plus 的整合并不复杂，关键是理清依赖版本与自动配置的边界。下面给出一段示例代码：

```java
@Service
@RequiredArgsConstructor
public class ArticleServiceImpl implements IArticleService {

    private final ArticleMapper articleMapper;

    public List<ArticleVo> listArticle() {
        return articleMapper.selectVoList();
    }
}
```

### 小节二

- 第一点：保持依赖版本一致，避免自动配置冲突
- 第二点：自定义 SQL 记得过滤 `del_flag = ''0''`
- 第三点：分页查询统一使用 `PageQuery` 与 `PageResult`

> 引用：好的架构不是一蹴而就的，而是在持续演进中逐渐清晰。

### 小节三

| 项目 | 说明 |
| --- | --- |
| 框架 | RuoYi-Vue-Plus 6.1.0 |
| JDK | 21 |
| 数据库 | MySQL 8 |

![配图](https://picsum.photos/seed/article-17/800/400)

以上内容为测试数据，欢迎在评论区留言交流。
', 1, null, 0, 0, 1, 3724, 1761000000000000103, 1761100000000000001, '2026-01-27 09:30:00', null, null, '0');
INSERT INTO blog_article (article_id, user_id, category_id, article_cover, article_title, article_content, type, original_url, is_top, is_delete, status, view_count, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1018, 1003, 1002, 'https://picsum.photos/seed/cover-1018/800/450', '单元测试最佳实践', '## 单元测试最佳实践

这是第 18 篇测试文章的正文内容，用于验证 Markdown 渲染与列表展示。

### 小节一

Spring Boot 3 与 MyBatis-Plus 的整合并不复杂，关键是理清依赖版本与自动配置的边界。下面给出一段示例代码：

```java
@Service
@RequiredArgsConstructor
public class ArticleServiceImpl implements IArticleService {

    private final ArticleMapper articleMapper;

    public List<ArticleVo> listArticle() {
        return articleMapper.selectVoList();
    }
}
```

### 小节二

- 第一点：保持依赖版本一致，避免自动配置冲突
- 第二点：自定义 SQL 记得过滤 `del_flag = ''0''`
- 第三点：分页查询统一使用 `PageQuery` 与 `PageResult`

> 引用：好的架构不是一蹴而就的，而是在持续演进中逐渐清晰。

### 小节三

| 项目 | 说明 |
| --- | --- |
| 框架 | RuoYi-Vue-Plus 6.1.0 |
| JDK | 21 |
| 数据库 | MySQL 8 |

![配图](https://picsum.photos/seed/article-18/800/400)

以上内容为测试数据，欢迎在评论区留言交流。
', 1, null, 0, 0, 1, 4733, 1761000000000000103, 1761100000000000001, '2026-01-28 09:30:00', null, null, '0');
INSERT INTO blog_article (article_id, user_id, category_id, article_cover, article_title, article_content, type, original_url, is_top, is_delete, status, view_count, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1019, 1005, 1006, 'https://picsum.photos/seed/cover-1019/800/450', '翻译：Clean Code 读书摘要', '## 翻译：Clean Code 读书摘要

这是第 19 篇测试文章的正文内容，用于验证 Markdown 渲染与列表展示。

### 小节一

Spring Boot 3 与 MyBatis-Plus 的整合并不复杂，关键是理清依赖版本与自动配置的边界。下面给出一段示例代码：

```java
@Service
@RequiredArgsConstructor
public class ArticleServiceImpl implements IArticleService {

    private final ArticleMapper articleMapper;

    public List<ArticleVo> listArticle() {
        return articleMapper.selectVoList();
    }
}
```

### 小节二

- 第一点：保持依赖版本一致，避免自动配置冲突
- 第二点：自定义 SQL 记得过滤 `del_flag = ''0''`
- 第三点：分页查询统一使用 `PageQuery` 与 `PageResult`

> 引用：好的架构不是一蹴而就的，而是在持续演进中逐渐清晰。

### 小节三

| 项目 | 说明 |
| --- | --- |
| 框架 | RuoYi-Vue-Plus 6.1.0 |
| JDK | 21 |
| 数据库 | MySQL 8 |

![配图](https://picsum.photos/seed/article-19/800/400)

以上内容为测试数据，欢迎在评论区留言交流。
', 3, 'https://www.oreilly.com/library/view/clean-code/9780136083238/', 0, 0, 1, 3932, 1761000000000000103, 1761100000000000001, '2026-01-29 09:30:00', null, null, '0');
INSERT INTO blog_article (article_id, user_id, category_id, article_cover, article_title, article_content, type, original_url, is_top, is_delete, status, view_count, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1020, 1004, 1005, 'https://picsum.photos/seed/cover-1020/800/450', '待审核的游记：秋日登山', '## 待审核的游记：秋日登山

这是第 20 篇测试文章的正文内容，用于验证 Markdown 渲染与列表展示。

### 小节一

Spring Boot 3 与 MyBatis-Plus 的整合并不复杂，关键是理清依赖版本与自动配置的边界。下面给出一段示例代码：

```java
@Service
@RequiredArgsConstructor
public class ArticleServiceImpl implements IArticleService {

    private final ArticleMapper articleMapper;

    public List<ArticleVo> listArticle() {
        return articleMapper.selectVoList();
    }
}
```

### 小节二

- 第一点：保持依赖版本一致，避免自动配置冲突
- 第二点：自定义 SQL 记得过滤 `del_flag = ''0''`
- 第三点：分页查询统一使用 `PageQuery` 与 `PageResult`

> 引用：好的架构不是一蹴而就的，而是在持续演进中逐渐清晰。

### 小节三

| 项目 | 说明 |
| --- | --- |
| 框架 | RuoYi-Vue-Plus 6.1.0 |
| JDK | 21 |
| 数据库 | MySQL 8 |

![配图](https://picsum.photos/seed/article-20/800/400)

以上内容为测试数据，欢迎在评论区留言交流。
', 1, null, 0, 0, 2, 3283, 1761000000000000103, 1761100000000000001, '2026-01-10 09:30:00', null, null, '0');

-- 文章标签关联
INSERT INTO blog_article_tag (article_id, tag_id, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1001, 1001, 1761000000000000103, 1761100000000000001, '2026-01-11 09:30:00', null, null, '0');
INSERT INTO blog_article_tag (article_id, tag_id, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1001, 1002, 1761000000000000103, 1761100000000000001, '2026-01-11 09:30:00', null, null, '0');
INSERT INTO blog_article_tag (article_id, tag_id, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1001, 1003, 1761000000000000103, 1761100000000000001, '2026-01-11 09:30:00', null, null, '0');
INSERT INTO blog_article_tag (article_id, tag_id, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1002, 1001, 1761000000000000103, 1761100000000000001, '2026-01-12 09:30:00', null, null, '0');
INSERT INTO blog_article_tag (article_id, tag_id, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1002, 1002, 1761000000000000103, 1761100000000000001, '2026-01-12 09:30:00', null, null, '0');
INSERT INTO blog_article_tag (article_id, tag_id, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1002, 1004, 1761000000000000103, 1761100000000000001, '2026-01-12 09:30:00', null, null, '0');
INSERT INTO blog_article_tag (article_id, tag_id, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1003, 1003, 1761000000000000103, 1761100000000000001, '2026-01-13 09:30:00', null, null, '0');
INSERT INTO blog_article_tag (article_id, tag_id, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1003, 1009, 1761000000000000103, 1761100000000000001, '2026-01-13 09:30:00', null, null, '0');
INSERT INTO blog_article_tag (article_id, tag_id, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1004, 1004, 1761000000000000103, 1761100000000000001, '2026-01-14 09:30:00', null, null, '0');
INSERT INTO blog_article_tag (article_id, tag_id, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1004, 1001, 1761000000000000103, 1761100000000000001, '2026-01-14 09:30:00', null, null, '0');
INSERT INTO blog_article_tag (article_id, tag_id, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1005, 1005, 1761000000000000103, 1761100000000000001, '2026-01-15 09:30:00', null, null, '0');
INSERT INTO blog_article_tag (article_id, tag_id, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1005, 1006, 1761000000000000103, 1761100000000000001, '2026-01-15 09:30:00', null, null, '0');
INSERT INTO blog_article_tag (article_id, tag_id, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1006, 1007, 1761000000000000103, 1761100000000000001, '2026-01-16 09:30:00', null, null, '0');
INSERT INTO blog_article_tag (article_id, tag_id, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1006, 1008, 1761000000000000103, 1761100000000000001, '2026-01-16 09:30:00', null, null, '0');
INSERT INTO blog_article_tag (article_id, tag_id, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1007, 1008, 1761000000000000103, 1761100000000000001, '2026-01-17 09:30:00', null, null, '0');
INSERT INTO blog_article_tag (article_id, tag_id, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1007, 1007, 1761000000000000103, 1761100000000000001, '2026-01-17 09:30:00', null, null, '0');
INSERT INTO blog_article_tag (article_id, tag_id, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1008, 1006, 1761000000000000103, 1761100000000000001, '2026-01-18 09:30:00', null, null, '0');
INSERT INTO blog_article_tag (article_id, tag_id, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1008, 1012, 1761000000000000103, 1761100000000000001, '2026-01-18 09:30:00', null, null, '0');
INSERT INTO blog_article_tag (article_id, tag_id, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1009, 1009, 1761000000000000103, 1761100000000000001, '2026-01-19 09:30:00', null, null, '0');
INSERT INTO blog_article_tag (article_id, tag_id, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1009, 1001, 1761000000000000103, 1761100000000000001, '2026-01-19 09:30:00', null, null, '0');
INSERT INTO blog_article_tag (article_id, tag_id, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1010, 1010, 1761000000000000103, 1761100000000000001, '2026-01-20 09:30:00', null, null, '0');
INSERT INTO blog_article_tag (article_id, tag_id, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1010, 1001, 1761000000000000103, 1761100000000000001, '2026-01-20 09:30:00', null, null, '0');
INSERT INTO blog_article_tag (article_id, tag_id, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1011, 1011, 1761000000000000103, 1761100000000000001, '2026-01-21 09:30:00', null, null, '0');
INSERT INTO blog_article_tag (article_id, tag_id, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1012, 1011, 1761000000000000103, 1761100000000000001, '2026-01-22 09:30:00', null, null, '0');
INSERT INTO blog_article_tag (article_id, tag_id, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1013, 1001, 1761000000000000103, 1761100000000000001, '2026-01-23 09:30:00', null, null, '0');
INSERT INTO blog_article_tag (article_id, tag_id, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1013, 1002, 1761000000000000103, 1761100000000000001, '2026-01-23 09:30:00', null, null, '0');
INSERT INTO blog_article_tag (article_id, tag_id, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1014, 1006, 1761000000000000103, 1761100000000000001, '2026-01-24 09:30:00', null, null, '0');
INSERT INTO blog_article_tag (article_id, tag_id, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1014, 1012, 1761000000000000103, 1761100000000000001, '2026-01-24 09:30:00', null, null, '0');
INSERT INTO blog_article_tag (article_id, tag_id, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1015, 1012, 1761000000000000103, 1761100000000000001, '2026-01-25 09:30:00', null, null, '0');
INSERT INTO blog_article_tag (article_id, tag_id, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1015, 1011, 1761000000000000103, 1761100000000000001, '2026-01-25 09:30:00', null, null, '0');
INSERT INTO blog_article_tag (article_id, tag_id, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1016, 1006, 1761000000000000103, 1761100000000000001, '2026-01-26 09:30:00', null, null, '0');
INSERT INTO blog_article_tag (article_id, tag_id, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1016, 1005, 1761000000000000103, 1761100000000000001, '2026-01-26 09:30:00', null, null, '0');
INSERT INTO blog_article_tag (article_id, tag_id, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1017, 1001, 1761000000000000103, 1761100000000000001, '2026-01-27 09:30:00', null, null, '0');
INSERT INTO blog_article_tag (article_id, tag_id, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1017, 1004, 1761000000000000103, 1761100000000000001, '2026-01-27 09:30:00', null, null, '0');
INSERT INTO blog_article_tag (article_id, tag_id, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1018, 1007, 1761000000000000103, 1761100000000000001, '2026-01-28 09:30:00', null, null, '0');
INSERT INTO blog_article_tag (article_id, tag_id, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1018, 1008, 1761000000000000103, 1761100000000000001, '2026-01-28 09:30:00', null, null, '0');
INSERT INTO blog_article_tag (article_id, tag_id, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1019, 1011, 1761000000000000103, 1761100000000000001, '2026-01-29 09:30:00', null, null, '0');
INSERT INTO blog_article_tag (article_id, tag_id, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1020, 1011, 1761000000000000103, 1761100000000000001, '2026-01-10 09:30:00', null, null, '0');

-- 评论 50（含楼中楼与待审核/不通过）
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1001, 1001, 1001, '写得很好，学习了！', null, null, 1, 0, '127.0.0.1', '本地', 1, 1761000000000000103, 1761100000000000001, '2026-01-11 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1002, 1002, 1001, '请教一下分页参数怎么传？', 1001, 1001, 1, 0, '127.0.0.1', '本地', 1, 1761000000000000103, 1761100000000000001, '2026-01-12 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1003, 1761100000000000001, 1001, '这里有个坑：del_flag 记得过滤。', 1002, 1002, 1, 0, '127.0.0.1', '本地', 1, 1761000000000000103, 1761100000000000001, '2026-01-13 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1004, 1003, 1001, '已收藏，感谢分享。', null, null, 1, 0, '127.0.0.1', '本地', 2, 1761000000000000103, 1761100000000000001, '2026-01-14 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1005, 1004, 1001, '代码示例很清晰。', null, null, 1, 0, '127.0.0.1', '本地', 3, 1761000000000000103, 1761100000000000001, '2026-01-15 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1006, 1002, 1002, '请教一下分页参数怎么传？', null, null, 1, 0, '127.0.0.1', '本地', 1, 1761000000000000103, 1761100000000000001, '2026-01-16 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1007, 1003, 1002, '这里有个坑：del_flag 记得过滤。', 1002, 1006, 1, 0, '127.0.0.1', '本地', 1, 1761000000000000103, 1761100000000000001, '2026-01-17 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1008, 1761100000000000001, 1002, '已收藏，感谢分享。', 1003, 1007, 1, 0, '127.0.0.1', '本地', 1, 1761000000000000103, 1761100000000000001, '2026-01-18 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1009, 1004, 1002, '代码示例很清晰。', null, null, 1, 0, '127.0.0.1', '本地', 2, 1761000000000000103, 1761100000000000001, '2026-01-19 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1010, 1005, 1002, '期待下一篇。', null, null, 1, 0, '127.0.0.1', '本地', 3, 1761000000000000103, 1761100000000000001, '2026-01-20 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1011, 1003, 1003, '这里有个坑：del_flag 记得过滤。', null, null, 1, 0, '127.0.0.1', '本地', 1, 1761000000000000103, 1761100000000000001, '2026-01-21 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1012, 1004, 1003, '已收藏，感谢分享。', 1003, 1011, 1, 0, '127.0.0.1', '本地', 1, 1761000000000000103, 1761100000000000001, '2026-01-22 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1013, 1761100000000000001, 1003, '代码示例很清晰。', 1004, 1012, 1, 0, '127.0.0.1', '本地', 1, 1761000000000000103, 1761100000000000001, '2026-01-23 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1014, 1005, 1003, '期待下一篇。', null, null, 1, 0, '127.0.0.1', '本地', 2, 1761000000000000103, 1761100000000000001, '2026-01-24 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1015, 1001, 1003, '实测有效，赞一个。', null, null, 1, 0, '127.0.0.1', '本地', 3, 1761000000000000103, 1761100000000000001, '2026-01-25 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1016, 1004, 1004, '已收藏，感谢分享。', null, null, 1, 0, '127.0.0.1', '本地', 1, 1761000000000000103, 1761100000000000001, '2026-01-26 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1017, 1005, 1004, '代码示例很清晰。', 1004, 1016, 1, 0, '127.0.0.1', '本地', 1, 1761000000000000103, 1761100000000000001, '2026-01-27 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1018, 1761100000000000001, 1004, '期待下一篇。', 1005, 1017, 1, 0, '127.0.0.1', '本地', 1, 1761000000000000103, 1761100000000000001, '2026-01-28 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1019, 1001, 1004, '实测有效，赞一个。', null, null, 1, 0, '127.0.0.1', '本地', 2, 1761000000000000103, 1761100000000000001, '2026-01-29 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1020, 1002, 1004, '文章排版很舒服。', null, null, 1, 0, '127.0.0.1', '本地', 3, 1761000000000000103, 1761100000000000001, '2026-01-10 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1021, 1005, 1005, '代码示例很清晰。', null, null, 1, 0, '127.0.0.1', '本地', 1, 1761000000000000103, 1761100000000000001, '2026-01-11 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1022, 1001, 1005, '期待下一篇。', 1005, 1021, 1, 0, '127.0.0.1', '本地', 1, 1761000000000000103, 1761100000000000001, '2026-01-12 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1023, 1761100000000000001, 1005, '实测有效，赞一个。', 1001, 1022, 1, 0, '127.0.0.1', '本地', 1, 1761000000000000103, 1761100000000000001, '2026-01-13 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1024, 1002, 1005, '文章排版很舒服。', null, null, 1, 0, '127.0.0.1', '本地', 2, 1761000000000000103, 1761100000000000001, '2026-01-14 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1025, 1003, 1005, '有疑问：事务边界怎么划分？', null, null, 1, 0, '127.0.0.1', '本地', 3, 1761000000000000103, 1761100000000000001, '2026-01-15 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1026, 1001, 1006, '期待下一篇。', null, null, 1, 0, '127.0.0.1', '本地', 1, 1761000000000000103, 1761100000000000001, '2026-01-16 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1027, 1002, 1006, '实测有效，赞一个。', 1001, 1026, 1, 0, '127.0.0.1', '本地', 1, 1761000000000000103, 1761100000000000001, '2026-01-17 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1028, 1761100000000000001, 1006, '文章排版很舒服。', 1002, 1027, 1, 0, '127.0.0.1', '本地', 1, 1761000000000000103, 1761100000000000001, '2026-01-18 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1029, 1003, 1006, '有疑问：事务边界怎么划分？', null, null, 1, 0, '127.0.0.1', '本地', 2, 1761000000000000103, 1761100000000000001, '2026-01-19 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1030, 1004, 1006, '继续加油！', null, null, 1, 0, '127.0.0.1', '本地', 3, 1761000000000000103, 1761100000000000001, '2026-01-20 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1031, 1002, 1007, '实测有效，赞一个。', null, null, 1, 0, '127.0.0.1', '本地', 1, 1761000000000000103, 1761100000000000001, '2026-01-21 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1032, 1003, 1007, '文章排版很舒服。', 1002, 1031, 1, 0, '127.0.0.1', '本地', 1, 1761000000000000103, 1761100000000000001, '2026-01-22 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1033, 1761100000000000001, 1007, '有疑问：事务边界怎么划分？', 1003, 1032, 1, 0, '127.0.0.1', '本地', 1, 1761000000000000103, 1761100000000000001, '2026-01-23 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1034, 1004, 1007, '继续加油！', null, null, 1, 0, '127.0.0.1', '本地', 2, 1761000000000000103, 1761100000000000001, '2026-01-24 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1035, 1005, 1007, '写得很好，学习了！', null, null, 1, 0, '127.0.0.1', '本地', 3, 1761000000000000103, 1761100000000000001, '2026-01-25 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1036, 1003, 1008, '文章排版很舒服。', null, null, 1, 0, '127.0.0.1', '本地', 1, 1761000000000000103, 1761100000000000001, '2026-01-26 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1037, 1004, 1008, '有疑问：事务边界怎么划分？', 1003, 1036, 1, 0, '127.0.0.1', '本地', 1, 1761000000000000103, 1761100000000000001, '2026-01-27 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1038, 1761100000000000001, 1008, '继续加油！', 1004, 1037, 1, 0, '127.0.0.1', '本地', 1, 1761000000000000103, 1761100000000000001, '2026-01-28 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1039, 1005, 1008, '写得很好，学习了！', null, null, 1, 0, '127.0.0.1', '本地', 2, 1761000000000000103, 1761100000000000001, '2026-01-29 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1040, 1001, 1008, '请教一下分页参数怎么传？', null, null, 1, 0, '127.0.0.1', '本地', 3, 1761000000000000103, 1761100000000000001, '2026-01-10 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1041, 1004, 1009, '有疑问：事务边界怎么划分？', null, null, 1, 0, '127.0.0.1', '本地', 1, 1761000000000000103, 1761100000000000001, '2026-01-11 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1042, 1005, 1009, '继续加油！', 1004, 1041, 1, 0, '127.0.0.1', '本地', 1, 1761000000000000103, 1761100000000000001, '2026-01-12 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1043, 1761100000000000001, 1009, '写得很好，学习了！', 1005, 1042, 1, 0, '127.0.0.1', '本地', 1, 1761000000000000103, 1761100000000000001, '2026-01-13 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1044, 1001, 1009, '请教一下分页参数怎么传？', null, null, 1, 0, '127.0.0.1', '本地', 2, 1761000000000000103, 1761100000000000001, '2026-01-14 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1045, 1002, 1009, '这里有个坑：del_flag 记得过滤。', null, null, 1, 0, '127.0.0.1', '本地', 3, 1761000000000000103, 1761100000000000001, '2026-01-15 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1046, 1005, 1010, '继续加油！', null, null, 1, 0, '127.0.0.1', '本地', 1, 1761000000000000103, 1761100000000000001, '2026-01-16 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1047, 1001, 1010, '写得很好，学习了！', 1005, 1046, 1, 0, '127.0.0.1', '本地', 1, 1761000000000000103, 1761100000000000001, '2026-01-17 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1048, 1761100000000000001, 1010, '请教一下分页参数怎么传？', 1001, 1047, 1, 0, '127.0.0.1', '本地', 1, 1761000000000000103, 1761100000000000001, '2026-01-18 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1049, 1002, 1010, '这里有个坑：del_flag 记得过滤。', null, null, 1, 0, '127.0.0.1', '本地', 2, 1761000000000000103, 1761100000000000001, '2026-01-19 09:30:00', null, null, '0');
INSERT INTO blog_comment (comment_id, user_id, topic_id, comment_content, reply_user_id, parent_id, type, is_delete, ip_address, ip_source, state, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1050, 1003, 1010, '已收藏，感谢分享。', null, null, 1, 0, '127.0.0.1', '本地', 3, 1761000000000000103, 1761100000000000001, '2026-01-20 09:30:00', null, null, '0');

-- 留言 15
INSERT INTO blog_message (message_id, nickname, avatar, message_content, ip_address, ip_source, time, is_review, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1001, '访客小张', 'https://picsum.photos/seed/avatar-1001/80/80', '博客做得真不错，界面清爽。', '127.0.0.1', '辽宁沈阳', 3, '1', 1761000000000000103, 1761100000000000001, '2026-01-11 09:30:00', null, null, '0');
INSERT INTO blog_message (message_id, nickname, avatar, message_content, ip_address, ip_source, time, is_review, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1002, '访客小李', 'https://picsum.photos/seed/avatar-1002/80/80', '请问文章支持 Markdown 吗？', '127.0.0.1', '北京朝阳', 4, '1', 1761000000000000103, 1761100000000000001, '2026-01-12 09:30:00', null, null, '0');
INSERT INTO blog_message (message_id, nickname, avatar, message_content, ip_address, ip_source, time, is_review, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1003, '访客小王', 'https://picsum.photos/seed/avatar-1003/80/80', '友链已添加，期待互访。', '127.0.0.1', '上海浦东', 3, '1', 1761000000000000103, 1761100000000000001, '2026-01-13 09:30:00', null, null, '0');
INSERT INTO blog_message (message_id, nickname, avatar, message_content, ip_address, ip_source, time, is_review, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1004, '访客小赵', 'https://picsum.photos/seed/avatar-1004/80/80', '博主更新频率可以再高一点。', '127.0.0.1', '广东深圳', 5, '1', 1761000000000000103, 1761100000000000001, '2026-01-14 09:30:00', null, null, '0');
INSERT INTO blog_message (message_id, nickname, avatar, message_content, ip_address, ip_source, time, is_review, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1005, '访客小刘', 'https://picsum.photos/seed/avatar-1005/80/80', '学习到了，感谢博主。', '127.0.0.1', '浙江杭州', 3, '1', 1761000000000000103, 1761100000000000001, '2026-01-15 09:30:00', null, null, '0');
INSERT INTO blog_message (message_id, nickname, avatar, message_content, ip_address, ip_source, time, is_review, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1006, '访客小陈', 'https://picsum.photos/seed/avatar-1006/80/80', '网站加载速度很快。', '127.0.0.1', '江苏南京', 4, '1', 1761000000000000103, 1761100000000000001, '2026-01-16 09:30:00', null, null, '0');
INSERT INTO blog_message (message_id, nickname, avatar, message_content, ip_address, ip_source, time, is_review, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1007, '访客小杨', 'https://picsum.photos/seed/avatar-1007/80/80', '求教服务器配置。', '127.0.0.1', '四川成都', 3, '1', 1761000000000000103, 1761100000000000001, '2026-01-17 09:30:00', null, null, '0');
INSERT INTO blog_message (message_id, nickname, avatar, message_content, ip_address, ip_source, time, is_review, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1008, '访客小周', 'https://picsum.photos/seed/avatar-1008/80/80', '评论区体验很好。', '127.0.0.1', '湖北武汉', 5, '1', 1761000000000000103, 1761100000000000001, '2026-01-18 09:30:00', null, null, '0');
INSERT INTO blog_message (message_id, nickname, avatar, message_content, ip_address, ip_source, time, is_review, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1009, '访客小吴', 'https://picsum.photos/seed/avatar-1009/80/80', '已订阅，等待更新。', '127.0.0.1', '陕西西安', 3, '1', 1761000000000000103, 1761100000000000001, '2026-01-19 09:30:00', null, null, '0');
INSERT INTO blog_message (message_id, nickname, avatar, message_content, ip_address, ip_source, time, is_review, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1010, '访客小郑', 'https://picsum.photos/seed/avatar-1010/80/80', '文章质量很高。', '127.0.0.1', '山东青岛', 4, '1', 1761000000000000103, 1761100000000000001, '2026-01-20 09:30:00', null, null, '0');
INSERT INTO blog_message (message_id, nickname, avatar, message_content, ip_address, ip_source, time, is_review, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1011, '待审核访客1', 'https://picsum.photos/seed/avatar-1011/80/80', '这是一条待审核留言。', '127.0.0.1', '天津南开', 3, '0', 1761000000000000103, 1761100000000000001, '2026-01-21 09:30:00', null, null, '0');
INSERT INTO blog_message (message_id, nickname, avatar, message_content, ip_address, ip_source, time, is_review, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1012, '待审核访客2', 'https://picsum.photos/seed/avatar-1012/80/80', '申请交换友情链接。', '127.0.0.1', '重庆渝中', 4, '0', 1761000000000000103, 1761100000000000001, '2026-01-22 09:30:00', null, null, '0');
INSERT INTO blog_message (message_id, nickname, avatar, message_content, ip_address, ip_source, time, is_review, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1013, '待审核访客3', 'https://picsum.photos/seed/avatar-1013/80/80', '测试留言审核流程。', '127.0.0.1', '湖南长沙', 5, '0', 1761000000000000103, 1761100000000000001, '2026-01-23 09:30:00', null, null, '0');
INSERT INTO blog_message (message_id, nickname, avatar, message_content, ip_address, ip_source, time, is_review, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1014, '待审核访客4', 'https://picsum.photos/seed/avatar-1014/80/80', '博客模板可以分享吗？', '127.0.0.1', '河南郑州', 3, '0', 1761000000000000103, 1761100000000000001, '2026-01-24 09:30:00', null, null, '0');
INSERT INTO blog_message (message_id, nickname, avatar, message_content, ip_address, ip_source, time, is_review, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1015, '待审核访客5', 'https://picsum.photos/seed/avatar-1015/80/80', '留个脚印，支持一下。', '127.0.0.1', '河北石家庄', 4, '0', 1761000000000000103, 1761100000000000001, '2026-01-25 09:30:00', null, null, '0');

-- 友链 8 / 说说 8
INSERT INTO blog_friend_link (friend_link_id, link_name, link_avatar, link_address, link_intro, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1001, '张三的博客', 'https://picsum.photos/seed/link-1001/80/80', 'https://zhangsan.example.com', '专注后端技术分享', 1761000000000000103, 1761100000000000001, '2026-01-11 09:30:00', null, null, '0');
INSERT INTO blog_friend_link (friend_link_id, link_name, link_avatar, link_address, link_intro, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1002, '李四的笔记', 'https://picsum.photos/seed/link-1002/80/80', 'https://lisi.example.com', '记录学习与生活', 1761000000000000103, 1761100000000000001, '2026-01-12 09:30:00', null, null, '0');
INSERT INTO blog_friend_link (friend_link_id, link_name, link_avatar, link_address, link_intro, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1003, '王五的空间', 'https://picsum.photos/seed/link-1003/80/80', 'https://wangwu.example.com', '前端开发与设计', 1761000000000000103, 1761100000000000001, '2026-01-13 09:30:00', null, null, '0');
INSERT INTO blog_friend_link (friend_link_id, link_name, link_avatar, link_address, link_intro, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1004, '赵六的小站', 'https://picsum.photos/seed/link-1004/80/80', 'https://zhaoliu.example.com', '运维与自动化', 1761000000000000103, 1761100000000000001, '2026-01-14 09:30:00', null, null, '0');
INSERT INTO blog_friend_link (friend_link_id, link_name, link_avatar, link_address, link_intro, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1005, '钱七的专栏', 'https://picsum.photos/seed/link-1005/80/80', 'https://qianqi.example.com', '数据库调优笔记', 1761000000000000103, 1761100000000000001, '2026-01-15 09:30:00', null, null, '0');
INSERT INTO blog_friend_link (friend_link_id, link_name, link_avatar, link_address, link_intro, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1006, '孙八的日志', 'https://picsum.photos/seed/link-1006/80/80', 'https://sunba.example.com', 'Java 源码阅读', 1761000000000000103, 1761100000000000001, '2026-01-16 09:30:00', null, null, '0');
INSERT INTO blog_friend_link (friend_link_id, link_name, link_avatar, link_address, link_intro, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1007, '周九的博客', 'https://picsum.photos/seed/link-1007/80/80', 'https://zhoujiu.example.com', '云计算与架构', 1761000000000000103, 1761100000000000001, '2026-01-17 09:30:00', null, null, '0');
INSERT INTO blog_friend_link (friend_link_id, link_name, link_avatar, link_address, link_intro, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1008, '吴十的主页', 'https://picsum.photos/seed/link-1008/80/80', 'https://wushi.example.com', '开源项目实践', 1761000000000000103, 1761100000000000001, '2026-01-18 09:30:00', null, null, '0');
INSERT INTO blog_talk (talk_id, user_id, content, images, is_top, status, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1001, 1761100000000000001, '今天把博客升级到了 4.X，顺手修了几个历史遗留问题。', 'https://picsum.photos/seed/talk-1/600/400,https://picsum.photos/seed/talk-2/600/400', 1, 1, 1761000000000000103, 1761100000000000001, '2026-01-11 09:30:00', null, null, '0');
INSERT INTO blog_talk (talk_id, user_id, content, images, is_top, status, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1002, 1761100000000000001, '周末去爬山，风景不错，拍了几张照片。', 'https://picsum.photos/seed/talk-3/600/400', 0, 1, 1761000000000000103, 1761100000000000001, '2026-01-12 09:30:00', null, null, '0');
INSERT INTO blog_talk (talk_id, user_id, content, images, is_top, status, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1003, 1761100000000000001, '读完《人月神话》，对人月神话有了新的理解。', null, 0, 1, 1761000000000000103, 1761100000000000001, '2026-01-13 09:30:00', null, null, '0');
INSERT INTO blog_talk (talk_id, user_id, content, images, is_top, status, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1004, 1761100000000000001, 'Redis 7 的函数功能挺有意思，准备在项目里试用。', null, 1, 1, 1761000000000000103, 1761100000000000001, '2026-01-14 09:30:00', null, null, '0');
INSERT INTO blog_talk (talk_id, user_id, content, images, is_top, status, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1005, 1761100000000000001, '给博客加了个暗黑模式，眼睛舒服多了。', 'https://picsum.photos/seed/talk-4/600/400', 0, 1, 1761000000000000103, 1761100000000000001, '2026-01-15 09:30:00', null, null, '0');
INSERT INTO blog_talk (talk_id, user_id, content, images, is_top, status, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1006, 1761100000000000001, '今天的日落真好看。', 'https://picsum.photos/seed/talk-5/600/400', 0, 2, 1761000000000000103, 1761100000000000001, '2026-01-16 09:30:00', null, null, '0');
INSERT INTO blog_talk (talk_id, user_id, content, images, is_top, status, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1007, 1761100000000000001, '测试私密说说：仅自己可见。', null, 0, 2, 1761000000000000103, 1761100000000000001, '2026-01-17 09:30:00', null, null, '0');
INSERT INTO blog_talk (talk_id, user_id, content, images, is_top, status, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1008, 1761100000000000001, '换了新键盘，敲代码更有感觉了。', null, 0, 1, 1761000000000000103, 1761100000000000001, '2026-01-18 09:30:00', null, null, '0');

-- 相册 3 / 照片 12
INSERT INTO blog_album (album_id, album_name, album_desc, album_cover, is_delete, status, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1001, '2026 春季出行', '记录春天的脚步', 'https://picsum.photos/seed/album-1/600/400', 0, 1, 1761000000000000103, 1761100000000000001, '2026-01-11 09:30:00', null, null, '0');
INSERT INTO blog_album (album_id, album_name, album_desc, album_cover, is_delete, status, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1002, '城市夜景', '霓虹灯下的城市', 'https://picsum.photos/seed/album-2/600/400', 0, 1, 1761000000000000103, 1761100000000000001, '2026-01-12 09:30:00', null, null, '0');
INSERT INTO blog_album (album_id, album_name, album_desc, album_cover, is_delete, status, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1003, '私密相册', '仅自己可见的照片', 'https://picsum.photos/seed/album-3/600/400', 0, 2, 1761000000000000103, 1761100000000000001, '2026-01-13 09:30:00', null, null, '0');
INSERT INTO blog_photo (photo_id, album_id, photo_name, photo_desc, photo_src, is_delete, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1001, 1001, '照片 1001-1', '测试照片 1', 'https://picsum.photos/seed/photo-1001/800/600', 0, 1761000000000000103, 1761100000000000001, '2026-01-11 09:30:00', null, null, '0');
INSERT INTO blog_photo (photo_id, album_id, photo_name, photo_desc, photo_src, is_delete, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1002, 1001, '照片 1001-2', '测试照片 2', 'https://picsum.photos/seed/photo-1002/800/600', 0, 1761000000000000103, 1761100000000000001, '2026-01-12 09:30:00', null, null, '0');
INSERT INTO blog_photo (photo_id, album_id, photo_name, photo_desc, photo_src, is_delete, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1003, 1001, '照片 1001-3', '测试照片 3', 'https://picsum.photos/seed/photo-1003/800/600', 0, 1761000000000000103, 1761100000000000001, '2026-01-13 09:30:00', null, null, '0');
INSERT INTO blog_photo (photo_id, album_id, photo_name, photo_desc, photo_src, is_delete, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1004, 1001, '照片 1001-4', '测试照片 4', 'https://picsum.photos/seed/photo-1004/800/600', 0, 1761000000000000103, 1761100000000000001, '2026-01-14 09:30:00', null, null, '0');
INSERT INTO blog_photo (photo_id, album_id, photo_name, photo_desc, photo_src, is_delete, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1005, 1002, '照片 1002-1', '测试照片 1', 'https://picsum.photos/seed/photo-1005/800/600', 0, 1761000000000000103, 1761100000000000001, '2026-01-15 09:30:00', null, null, '0');
INSERT INTO blog_photo (photo_id, album_id, photo_name, photo_desc, photo_src, is_delete, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1006, 1002, '照片 1002-2', '测试照片 2', 'https://picsum.photos/seed/photo-1006/800/600', 0, 1761000000000000103, 1761100000000000001, '2026-01-16 09:30:00', null, null, '0');
INSERT INTO blog_photo (photo_id, album_id, photo_name, photo_desc, photo_src, is_delete, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1007, 1002, '照片 1002-3', '测试照片 3', 'https://picsum.photos/seed/photo-1007/800/600', 0, 1761000000000000103, 1761100000000000001, '2026-01-17 09:30:00', null, null, '0');
INSERT INTO blog_photo (photo_id, album_id, photo_name, photo_desc, photo_src, is_delete, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1008, 1002, '照片 1002-4', '测试照片 4', 'https://picsum.photos/seed/photo-1008/800/600', 0, 1761000000000000103, 1761100000000000001, '2026-01-18 09:30:00', null, null, '0');
INSERT INTO blog_photo (photo_id, album_id, photo_name, photo_desc, photo_src, is_delete, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1009, 1003, '照片 1003-1', '测试照片 1', 'https://picsum.photos/seed/photo-1009/800/600', 0, 1761000000000000103, 1761100000000000001, '2026-01-19 09:30:00', null, null, '0');
INSERT INTO blog_photo (photo_id, album_id, photo_name, photo_desc, photo_src, is_delete, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1010, 1003, '照片 1003-2', '测试照片 2', 'https://picsum.photos/seed/photo-1010/800/600', 0, 1761000000000000103, 1761100000000000001, '2026-01-20 09:30:00', null, null, '0');
INSERT INTO blog_photo (photo_id, album_id, photo_name, photo_desc, photo_src, is_delete, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1011, 1003, '照片 1003-3', '测试照片 3', 'https://picsum.photos/seed/photo-1011/800/600', 0, 1761000000000000103, 1761100000000000001, '2026-01-21 09:30:00', null, null, '0');
INSERT INTO blog_photo (photo_id, album_id, photo_name, photo_desc, photo_src, is_delete, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1012, 1003, '照片 1003-4', '测试照片 4', 'https://picsum.photos/seed/photo-1012/800/600', 0, 1761000000000000103, 1761100000000000001, '2026-01-22 09:30:00', null, null, '0');

-- 页面 3 / 网站配置 1 / 访问统计 1
INSERT INTO blog_page (page_id, page_name, page_label, page_cover, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1001, '首页', 'home', 'https://picsum.photos/seed/page-home/800/400', 1761000000000000103, 1761100000000000001, '2026-01-11 09:30:00', null, null, '0');
INSERT INTO blog_page (page_id, page_name, page_label, page_cover, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1002, '关于我', 'about', 'https://picsum.photos/seed/page-about/800/400', 1761000000000000103, 1761100000000000001, '2026-01-12 09:30:00', null, null, '0');
INSERT INTO blog_page (page_id, page_name, page_label, page_cover, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1003, '留言板', 'message', 'https://picsum.photos/seed/page-message/800/400', 1761000000000000103, 1761100000000000001, '2026-01-13 09:30:00', null, null, '0');
INSERT INTO blog_website_config (website_config_id, config, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1, '{"alipayQRCode":"","gitee":"https://gitee.com/fzshuai","github":"https://github.com/fzshuai","isChatRoom":0,"isCommentReview":1,"isEmailNotice":0,"isMessageReview":1,"isMusicPlayer":0,"isReward":1,"qq":"156117106","socialLoginList":[],"socialUrlList":[],"touristAvatar":"https://picsum.photos/seed/tourist/100/100","userAvatar":"https://picsum.photos/seed/user/100/100","websiteAuthor":"fzshuai","websiteAvatar":"https://picsum.photos/seed/avatar/200/200","websiteCreateTime":"2023-05-03","websiteIntro":"记录技术与生活","websiteName":"Fzshuai-Weblog","websiteNotice":"欢迎访问 Fzshuai-Weblog","websiteRecordNo":"辽ICP备00000000号","websocketUrl":"","weiXinQRCode":""}', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '0');
INSERT INTO blog_unique_view (unique_view_id, views_count, create_dept, create_by, create_time, update_by, update_time, del_flag) VALUES (1001, 10240, 1761000000000000103, 1761100000000000001, sysdate(), null, null, '0');

-- ----------------------------
-- 测试数据初始化完成
-- ----------------------------
