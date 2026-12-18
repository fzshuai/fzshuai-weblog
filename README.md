## 系统简介

[![使用IntelliJ IDEA开发维护](https://img.shields.io/badge/IntelliJ%20IDEA-提供支持-blue.svg)]()
[![Spring Boot](https://img.shields.io/badge/Spring%20Boot-4.1-blue.svg)]()
[![JDK-21+](https://img.shields.io/badge/JDK-21-green.svg)]()
[![RuoYi-Vue-Plus](https://img.shields.io/badge/RuoYi_Vue_Plus-6.1.0-success.svg)](https://gitee.com/JavaLionLi/RuoYi-Vue-Plus)
[![License](https://img.shields.io/badge/License-MIT-blue.svg)](https://gitee.com/fu-zhanshuai/fzshuai-weblog/blob/4.X/LICENSE)

> Fzshuai-Weblog 是一个基于 RuoYi-Vue-Plus 框架开发的博客系统，主要实现博客的编写、发布、展示、修改、删除、搜索、分类、归档。前台展示博客等，后台管理系统维护数据，支持权限配置，数据权限，文件存储

> 4.X 分支以 RuoYi-Vue-Plus 6.1.0（Spring Boot 4.x / JDK 21）为新底座重建：包名统一为 `top.fzshuai`，模块坐标统一为 `fzshuai-*`；前台 UI 已升级至 4.X（Vue 3 + Vite + Vuetify 3），后台管理 UI 基于 plus-ui 6.X（Vue 3 + TypeScript + Element Plus）重写

> 涉及技术：Spring Boot、MyBatis-Plus、Sa-Token、Redis、MySQL、SnailJob、Warm-Flow、S3/MinIO（AWS SDK v2）、Elasticsearch（可选）、Vue 3、Vite、Vuetify 3、Element Plus、Nginx、Docker 等

> 项目遵循开源协议，项目代码开源免费、可商用，在项目中保留开源协议文件即可
> 项目处于开发阶段，仅推荐用于学习、毕业设计等个人使用

> 前台 UI 工程: [fzshuai-weblog-ui](https://gitee.com/fu-zhanshuai/fzshuai-weblog-ui)（4.X 分支）

> 后台管理系统 UI 工程: [fzshuai-admin-ui](https://gitee.com/fu-zhanshuai/fzshuai-admin-ui)（4.X 分支）

> 系统演示：后续更新...

## 系统模块

| 前台业务 | 功能说明                                                   |
| :------- | :--------------------------------------------------------- |
| 首页     | 博客系统的首页，主要展示文章信息、用户信息、公告、网站资讯 |
| 归档     | 展示归档，按照文章发布时间顺序查看文章                     |
| 分类     | 展示分类列表，按照文章分类查看文章                         |
| 标签     | 展示标签列表，按照文章标签查看文章                         |
| 相册     | 展示发布的图片                                             |
| 说说     | 展示分享的说说                                             |
| 友链     | 展示朋友的博客网站链接                                     |
| 关于     | 展示作者信息                                               |
| 留言     | 展示留言看板                                               |

| 后台业务     | 功能说明                                                     |
| :----------- | :----------------------------------------------------------- |
| 文章管理     | 查询文章列表、Markdown 发布/编辑文章（图片上传 OSS）、修改文章信息、删除、导出 |
| 分类管理     | 查询分类列表、新增分类、编辑分类、删除分类                   |
| 标签管理     | 查询标签列表、新增标签、编辑标签、删除标签                   |
| 评论管理     | 查询评论列表、新增评论、编辑评论、审核评论（通过/拒绝）、删除 |
| 留言管理     | 查询留言列表、新增留言、编辑留言、审核留言、删除             |
| 说说管理     | 查询说说列表、新增说说、编辑说说、删除说说                   |
| 友人链接     | 查询友链列表、新增友链、编辑友链、删除友链                   |
| 相册管理     | 查询相册列表、新建相册、编辑相册、删除相册、回收站            |
| 照片管理     | 查询照片列表、上传照片、移动照片、批量删除照片               |
| 页面管理     | 自定义页面（关于、友链等）列表、新增、编辑、删除             |
| 网站配置     | 网站信息、社交信息、其他设置等配置维护（头像/收款码走 OSS）  |
| 关于我       | 关于我内容维护（Markdown 编辑器）                            |
| 系统管理     | 用户、角色、菜单、部门、岗位、字典、参数、通知公告、日志、文件（OSS）、文件配置、客户端管理 |
| 系统监控     | 在线用户、Admin 监控、缓存监控、任务调度中心、AI 控制台      |
| 系统工具     | 代码生成                                                     |
| 工作流       | 流程分类/表达式/定义/监控、流程设计、我的任务（Warm-Flow）    |
| 测试菜单     | 测试单表、测试树表、请假申请（演示用，可按需移除）           |

## 项目结构

```
fzshuai-weblog
├── fzshuai-admin                 启动模块（Spring Boot 入口，聚合所有业务模块）
├── fzshuai-api                   模块间 API 契约
├── fzshuai-common                通用组件（core / redis / mybatis / oss / satoken / translation / …）
├── fzshuai-modules
│   ├── fzshuai-blog              博客业务（14 张表、12 个 Controller，菜单与权限脚本见 script/sql）
│   ├── fzshuai-system            系统管理（用户 / 角色 / 菜单 / 字典 / OSS …）
│   ├── fzshuai-generator         代码生成
│   ├── fzshuai-job               定时任务客户端（SnailJob）
│   ├── fzshuai-workflow          工作流（Warm-Flow）
│   ├── fzshuai-ai                AI 模块
│   └── fzshuai-demo              演示案例
├── fzshuai-extend                扩展服务（monitor-admin / snailjob-server / snailai-server）
├── script                        SQL 脚本、启动脚本、docker 与 nginx 配置
│   └── sql                       fzshuai_blog.sql / fzshuai_blog_menu.sql / fzshuai_blog_test_data.sql + 官方 ry_*.sql
└── docs                          文档（4.X 升级计划与执行记录等）
```

## 快速开始

环境要求：JDK 21+、MySQL 8、Redis 7（>= 6）、Maven 3.8+

1. 创建数据库并按顺序导入脚本（以 `fzshuai_blog_4x` 为例）：

   ```sql
   CREATE DATABASE fzshuai_blog_4x DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
   ```

   `script/sql/ry_vue.sql` -> `ry_job.sql` -> `ry_ai.sql` -> `ry_workflow.sql` -> `fzshuai_blog.sql` -> `fzshuai_blog_menu.sql`（可选 `fzshuai_blog_test_data.sql` 测试数据）

2. 修改 `fzshuai-admin/src/main/resources/application-dev.yml` 中的 MySQL、Redis 连接信息
3. 启动后端：`mvn -pl fzshuai-admin -am spring-boot:run`，访问 `http://localhost:8080`，默认账号 `admin / admin123`
4. 启动前台 UI：`fzshuai-weblog-ui` 4.X 分支执行 `npm install && npm run dev`；启动后台 UI：`fzshuai-admin-ui` 4.X 分支执行 `npm install && npm run dev`
5. 生产部署：前后台 UI 均执行 `npm run build`，`dist` 交由 Nginx 托管，`/prod-api/` 反向代理到后端 8080（配置参考 `script/docker/nginx/conf/nginx.conf`）
6. 文件上传：`sys_oss_config` 默认指向 MinIO（`127.0.0.1:9000`），部署时改为实际的 S3/MinIO 配置

## 4.X 升级说明

- 基线：RuoYi-Vue-Plus 6.1.0（Spring Boot 4.1、JDK 21、Sa-Token、MyBatis-Plus、SnailJob、Warm-Flow）
- 品牌：启动类 `FzshuaiWeblogApplication`，包名 `top.fzshuai`，坐标 `fzshuai-*`，站点 / 登录页品牌为 Fzshuai-Weblog
- 博客模块：14 张表、12 个 Controller 从 3.X 移植，菜单与按钮权限见 `script/sql/fzshuai_blog_menu.sql`，新增隐藏菜单「发布文章」（`/blog/publish`）
- 前台 UI：由 Vue 2 + Vuetify 2 迁移到 Vue 3 + Vite + Vuetify 3，首页默认幕布与前台接口契约保持 3.X 使用习惯
- 后台 UI：基于 plus-ui 6.X 重写 12 个博客页面（src/views/blog），文章编辑器使用 md-editor-v3
- 3.X 数据升级注意：`blog_message.is_review` 的 `Y/N` 需归一化为 `1/0`（与 4.X 审核状态一致）；网站配置头像 / 收款码可沿用 URL 值，重新上传后存 OSS ID
- 升级计划与执行记录：`docs/superpowers/plans/2026-12-11-fzshuai-weblog-4x-upgrade.md`

## 参照文档

- RuoYi-Vue-Plus 官方文档：[plus-doc](https://plus-doc.dromara.org)（国内加速 [plus-doc.top](https://plus-doc.top)）
- 4.X 升级计划与执行记录：`docs/superpowers/plans/2026-12-11-fzshuai-weblog-4x-upgrade.md`

## 整体架构

![整体架构图](https://oss.fzshuai.top/blog/2024/04/09/aa0056d9a61340de88792c3922e2bd23.png)

（架构图绘制于 3.X，4.X 以 Spring Boot 4 + SnailJob 基座为准，消息队列与任务调度组件已调整）

## 加群与捐献

后续更新...


## 捐献作者

如果项目对你有帮助，请给项目点个 Star，是对我最大的支持。也可以通过下方二维码请作者喝一杯奶茶！

| <img src="https://oss.fzshuai.top/blog/2024/04/27/3687f8a2ab0242c892b5c8bf9e0be80d.jpg" style="zoom: 25%;" /> | <img src="https://oss.fzshuai.top/blog/2024/04/27/69cbdd936b92492c8dddec3c40870de9.jpg" style="zoom: 25%;" /> |
| ------------------------------------------------------------ | ------------------------------------------------------------ |



## 演示图例

（4.X 前台运行截图，图片位于 `images/` 目录）

| <img src="images/home.png" style="zoom: 33%;" /> | <img src="images/article.png" style="zoom: 33%;" /> |
| ------------------------------------------------------------ | ------------------------------------------------------------ |
| 首页 | 文章详情 |
| <img src="images/album.png" style="zoom: 33%;" /> | <img src="images/talks.png" style="zoom: 33%;" /> |
| 相册 | 说说 |
| <img src="images/links.png" style="zoom: 33%;" /> | <img src="images/message.png" style="zoom: 33%;" /> |
| 友链 | 留言 |
| <img src="images/about.png" style="zoom: 33%;" /> |                                                              |
| 关于 |                                                              |
| <img src="images/dark.png" style="zoom: 33%;" /> | <img src="images/mobile.png" width="200" /> |
| 深色模式（归档） | 移动端首页 |

## 特别鸣谢

疯狂的狮子Li：[RuoYi-Vue-Plus](https://gitee.com/JavaLionLi/RuoYi-Vue-Plus)

风丶宇： [blog](https://gitee.com/feng_meiyu/blog)
