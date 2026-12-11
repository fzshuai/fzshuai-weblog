# Fzshuai-Weblog 4.X 升级设计方案

> 参考基线：RuoYi-Vue-Plus 6.1.0（JDK 21 + Spring Boot 4.1.2）
> 日期：2026-12-11
> 状态：已评审确认，待转入实施计划
> 适用项目：fzshuai-weblog（原 fzshuai-weblog-3.X，后端）、fzshuai-admin-ui（管理端）

## 1. 背景与目标

fzshuai-weblog-3.X 是基于 RuoYi-Vue-Plus 早期架构开发的博客系统，当前技术栈为 JDK 1.8 + Spring Boot 2.7.18，已落后官方基线多个大版本。本次升级目标：**一步到位对齐 RuoYi-Vue-Plus 6.1.0 全量模块与架构**，同时重写管理端前端，并保证博客前台（fzshuai-weblog-ui-3.X，Vue 2）在不动代码的前提下继续可用。

## 2. 已确认的关键决策

| 决策点 | 结论 |
|---|---|
| 目标基线 | RuoYi-Vue-Plus 6.1.0，一步到位（JDK 21 + Boot 4.1.2），不分阶段 |
| 模块范围 | 全量对齐 6.1.0 所有模块（含 AI、工作流、MCP、MQTT、LiteFlow 等） |
| 前端范围 | 重写 fzshuai-admin-ui（Vue 3 + TS + Element Plus + Vite，对齐 plus-ui）；博客前台本期不动，仅保证 API 兼容 |
| 数据策略 | 开发环境数据可弃：导入 6.1.0 基线 SQL + 博客业务表，不做数据迁移；后期生成测试数据 |
| 工程策略 | 后端在 fzshuai-weblog 仓库（原 fzshuai-weblog-3.X）新建 `4.X` 分支；前端在 fzshuai-admin-ui 仓库新建分支；均不新建仓库，旧分支保留归档 |
| 升级路线 | 路线 1：新底座重建 + 业务移植（否决原地升级与双轨渐进） |

## 3. 现状与差距分析

### 3.1 现状

- 后端：594 个 Java 文件；模块 admin/framework/common/extend(monitor-admin、xxl-job-admin)/modules(blog、demo、generator、job、oss、sms、system)；14 张博客业务表（blog_*）
- 博客业务：12 个 Controller（文章、分类、标签、评论、留言、友链、说说、相册、照片、网站配置、博客信息、博客页面）
- 管理端：Vue 2.7 + Element UI 2.15 + Vue CLI 4 + Vuex 3 + Router 3，纯 JS
- Web 容器：Undertow；任务调度：XXL-JOB 2.4.0（自带 admin）

### 3.2 目标基线（RuoYi-Vue-Plus 6.1.0）

- JDK 21、Spring Boot 4.1.2、Jetty（支持虚拟线程）
- MyBatis-Plus 3.5.18（+ mybatis-plus-join 1.5.9）、Sa-Token 1.46.0、Redisson 4.8.0、Lock4j 2.2.7
- SnailJob 2.0.2（替代 XXL-JOB）、Spring AI 2.0.2、Fesod 工作流、MCP、MQTT（mica-mqtt）、LiteFlow 2.16.3.1
- MapStruct Plus 1.5.3、AWS SDK v2 2.55.4、springdoc 3.1.1、Hutool 5.8.47、Lombok 1.18.48、Fury、AnyLine、Easy-ES 3.0.2
- 官方配套前端：plus-ui（Vue 3 + TS + Element Plus + Vite + Pinia）

### 3.3 核心差距

JDK 8→21、Boot 2.7→4.1（跨三个大版本）、javax→jakarta、Jackson 2→3、Undertow→Jetty、XXL-JOB→SnailJob、AWS SDK v1→v2、springdoc 1→3，以及全量新模块引入。

## 4. 升级路线选择

| 路线 | 结论 |
|---|---|
| 1. 新底座重建 + 业务移植 | **选定**。以 6.1.0 源码为骨架复制到新分支，批量重命名包名/坐标，保留全部官方模块，再移植 blog 业务。优点：底座与官方 100% 一致，可持续同步官方更新，无历史包袱 |
| 2. 原地升级 | 否决。Boot 2.7→4.1 配置属性/Security/Actuator/Jakarta 全变，common 等于重写；新模块还得再引入，工作量不低于路线 1 且长期背旧结构 |
| 3. 双轨渐进（Strangler） | 否决。单人项目 + 数据可弃，双轨维护成本大于收益 |

## 5. 目标架构与工程结构

分支策略：`fzshuai-weblog` 仓库（原 `fzshuai-weblog-3.X`）切 `4.X` 分支；`fzshuai-admin-ui` 仓库切新分支（建议 `vue3`）。旧 master/3.X 分支保留归档。

模块映射（官方 → 新工程，包名统一 `top.fzshuai`，结构/类名/注解与官方一致）：

| 6.1.0 官方 | 新工程 | 处理方式 |
|---|---|---|
| ruoyi-admin | fzshuai-admin | 骨架直接用，改启动类/配置/品牌 |
| ruoyi-api | fzshuai-api | 直接用 |
| ruoyi-common-*（24 个） | fzshuai-common-* | 全量保留，只改包名 |
| ruoyi-extend（monitor-admin/snailjob-server/snailai-server） | fzshuai-extend | 全量保留；xxl-job-admin 废弃，由 snailjob-server 替代 |
| ruoyi-system | fzshuai-system | 直接用官方，旧 fzshuai-system 退役 |
| ruoyi-gen / ruoyi-job / ruoyi-demo | fzshuai-generator / fzshuai-job / fzshuai-demo | 直接用官方 |
| ruoyi-ai / ruoyi-workflow | fzshuai-ai / fzshuai-workflow | 直接用官方（全量对齐） |
| — | fzshuai-blog（新） | 从 3.X 移植 12 个 Controller 及 service/mapper/domain，适配新底座 |
| fzshuai-oss / fzshuai-sms | 并入 common-oss / common-sms | 官方已内置，旧模块退役 |
| fzshuai-xxl-job-admin | — | 删除 |

## 6. 技术迁移清单

原则：以 6.1.0 依赖树为唯一事实源，不自行选型、不混用旧版本。

### 6.1 依赖版本对照

| 组件 | 现状 3.X | 目标 6.1.0 | 迁移影响 |
|---|---|---|---|
| JDK | 1.8 | 21 | 语法/字节码升级，检查反序列化与反射用法 |
| Spring Boot | 2.7.18 | 4.1.2 | 配置属性、Actuator、starter 模块化、Jackson 3 |
| Web 容器 | Undertow | Jetty（+虚拟线程开关） | SSE/长连接行为需回归 |
| MyBatis-Plus | 3.5.4 | 3.5.18（+join 1.5.9） | Mapper 基本兼容，插件链按官方 common-mybatis 重配 |
| Sa-Token | 1.37.0 | 1.46.0 | 登录/权限接口按官方 common-satoken 重写 |
| Redisson | 3.20.1 | 4.8.0 | 客户端/锁 API 有变化 |
| 任务调度 | XXL-JOB 2.4.0 | SnailJob 2.0.2 | @XxlJob → @JobExecutor，调度中心换部署 |
| OSS | AWS SDK v1 | AWS SDK v2 2.55.4 | S3 客户端/预签名 URL 重写 |
| springdoc | 1.6.15 | 3.1.1 | 注解与分组配置按官方 common-doc |
| 短信 | sms4j 2.2.0 | 3.3.5 | 配置结构与 API 变化 |
| 三方登录 | JustAuth 1.16.5 | 3.0.1 | 回调/源配置变化 |
| JSON | Jackson 2 | Jackson 3（tools.jackson） | 高风险项：工具类、序列化配置专项验证 |
| 新增 | — | Spring AI 2.0、工作流、MCP、MQTT、LiteFlow、MapStruct Plus、Fury、AnyLine | 全量引入，未用能力靠配置开关关闭 |

### 6.2 代码级迁移检查项（按优先级）

1. javax.* → jakarta.*（servlet/validation/annotation 全量替换，编译期暴露）
2. Jackson 2 → 3：JsonUtils、ObjectMapper 注入、日期/Long 序列化策略逐项验证（单独 spike）
3. Spring Security 5 → 7：以 Sa-Token 为主，Security 仅过滤链，按官方 common-security 对齐
4. 配置属性迁移：spring.redis → spring.data.redis、server.undertow → server.jetty、spring.elasticsearch.*、Actuator 暴露端点
5. 自动配置注册：spring.factories → META-INF/spring/…AutoConfiguration.imports（common 模块逐个检查）
6. URL 匹配：Spring 6 起尾斜杠不再默认匹配，逐接口核对前台契约
7. 博客业务适配：Controller 注解（@SaCheckPermission 等）、BO/VO 改用 MapStruct Plus @AutoMapper、分页/多租户插件接入
8. 旧模块退役：fzshuai-oss/fzshuai-sms（并入 common）、fzshuai-xxl-job-admin（SnailJob 替代）、旧 fzshuai-system（官方替代）

### 6.3 配置文件策略

- application.yml 以 6.1.0 官方为基线，合并博客特有配置（search.mode、oss-url-translation、博客前台展示配置等），不照搬旧文件
- application-dev.yml 按官方结构重写：MySQL 8 / Redis 7 / RabbitMQ / ES / MinIO / SnailJob / 邮件
- 多租户默认关闭（tenant.enable=false），保留开关
- 虚拟线程先关后开（spring.threads.virtual.enabled=false 起步，压测后评估）

## 7. 数据库基线与测试数据

### 7.1 导入顺序（MySQL 8）

1. ry_vue.sql（系统表）
2. ry_job.sql（SnailJob 调度表）
3. ry_ai.sql（AI 模块表，全量对齐）
4. ry_workflow.sql（工作流表，全量对齐）
5. fzshuai_blog.sql（博客业务表，从旧脚本剔除 18 张 sys_* 与 2 张 gen_* 旧系统表后，保留 14 张 blog_* 业务表）
6. fzshuai_blog_menu.sql（博客模块菜单/按钮权限，新写，独立于官方基线）
7. fzshuai_blog_test_data.sql（测试数据，新写）

### 7.2 业务表适配原则（最小改动）

- 表名保持不变，避免 mapper/XML 全量重写
- 补齐 6.1.0 规范字段：del_flag、create_by/create_time/update_by/update_time；主键统一雪花 ID（IdType.ASSIGN_ID，与官方一致）
- 不加多租户字段（tenant.enable=false）
- ES 可选：先跑 search.mode=mysql，ES 模式（easy-es 3.0.2）二期验证

### 7.3 测试数据方案

新建 script/sql/fzshuai_blog_test_data.sql，纯 SQL、幂等可重复执行（固定 ID，先删后插）：

| 数据 | 规模 | 说明 |
|---|---|---|
| 用户 | admin + 5 个测试用户 | 含头像（picsum 占位图） |
| 分类 / 标签 | 6 / 12 | 技术、生活、随笔等 |
| 文章 | 20 篇 | Markdown 正文（代码块/图片/引用），覆盖原创、转载、置顶、草稿、已发布、加密状态 |
| 评论 | 50 条 | 含楼中楼回复、待审核/已通过 |
| 留言 / 友链 / 说说 | 15 / 8 / 8 条 | — |
| 相册 / 照片 | 3 / 12 张 | picsum 占位图，不依赖本地文件 |
| 网站配置 / 博客页面 | 1 / 若干 | 首页轮播、公告、页脚等 |
| 访问统计 | 样例数据 | 用于 dashboard 图表 |

AI/工作流/SnailJob 演示数据使用官方 ry_ai.sql / ry_workflow.sql / ry_job.sql 自带内容。

## 8. API 兼容契约（前台 Vue 2 不动，硬约束）

1. 从 fzshuai-weblog-ui-3.X 的 src/api/** 提取全部调用，产出《前台 API 契约表》（路径、方法、入参、响应结构），预计 20~30 个接口
2. 路径与方法一律不变；响应结构 R<T>（code/msg/data）与 TableDataInfo（code/msg/rows/total）字段与旧版对齐
3. 全局序列化行为对齐旧版：日期 yyyy-MM-dd HH:mm:ss、Long 转 String（防 JS 精度丢失）——Jackson 3 下专项验证
4. 差异项在 blog 模块做兼容适配，不改动前台一行代码
5. 每个冻结接口写一条契约冒烟测试（集成测试），升级后全量跑通即视为前台兼容达标
6. 评论如涉及登录态，核对 Authorization: Bearer 传递链路
7. 管理端 API：admin-ui 重写后直接按 6.1.0 新契约对接，不做旧版兼容

## 9. admin-ui 重写方案

技术栈：Vue 3 + TypeScript + Element Plus + Vite + Pinia + Vue Router 4。新分支以 plus-ui 6.X 为骨架。

| 区块 | 处理方式 |
|---|---|
| system（用户/角色/菜单/部门/岗位/字典/参数/公告/日志） | plus-ui 自带，直接用，仅改品牌名/布局 |
| monitor（在线用户/定时任务/服务监控/缓存） | plus-ui 自带 + SnailJob 任务页适配 |
| tool（代码生成/表单构建/接口文档） | plus-ui 自带 |
| dashboard | plus-ui 自带 + 博客统计卡片定制（文章数/评论数/访问量） |
| blog（核心移植） | 12 个模块全部用 TS + Element Plus 重写 |

组件替换对照：element-ui→element-plus；vuex→pinia；vue-router 3→4；v-md-editor/mavon-editor→md-editor-v3；@riophae/vue-treeselect→el-tree-select；vuedraggable（Vue2）→vuedraggable@next；vue-cropper→vue-cropper@next。

优先级：文章/分类/标签/评论先行；留言/友链/说说/相册/照片/网站配置次之；博客信息/博客页面收尾。

## 10. 测试策略

- 单元测试：JUnit 5 + Mockito，覆盖 service 层核心逻辑（文章发布、评论审核、权限校验）
- 集成测试：直连本地 MySQL 测试库（fzshuai_blog_4x_test；本机无 Docker，不使用 Testcontainers），覆盖登录、文章 CRUD、评论全流程
- 契约测试：前台 20~30 个冻结接口冒烟，全绿即前台兼容达标
- 回归清单：登录/权限、文章发布（Markdown + OSS 图片上传）、评论审核、SnailJob 任务、缓存、AI/工作流冒烟

## 11. 部署方案

- Docker Compose：MySQL 8、Redis 7、SnailJob Server、（可选）RabbitMQ / Elasticsearch / MinIO
- 后端镜像 eclipse-temurin:21-jre；前端 Nginx
- dev/prod 配置分离，密钥（AI key、OSS、短信）全部环境变量化
- 回滚：旧 3.X 分支与镜像保留，可随时切回（开发数据可弃，回滚成本低）

## 12. 里程碑与工作量（单人全职估算）

| 阶段 | 内容 | 工期 |
|---|---|---|
| M0 | 建分支、复制骨架、批量重命名、全模块编译通过 | 0.5 周 |
| M1 | 底座跑通：MySQL/Redis/SnailJob/登录/权限/系统管理 | 1 周 |
| M2 | blog 业务移植：12 Controller 全链路 + 菜单权限 + 测试数据 | 1.5~2 周 |
| M3 | admin-ui 重写：plus-ui 骨架 + system/monitor/tool + blog 页面 | 2~3 周 |
| M4 | 联调回归：契约测试、前台兼容、AI/工作流冒烟 | 1 周 |
| 合计 | — | 约 6~7.5 周 |

## 13. 风险清单

| 风险 | 等级 | 缓解措施 |
|---|---|---|
| Boot 4.1 / Jackson 3 生态兼容（第三方库无适配版） | 高 | 骨架先全模块编译；每模块独立开关；锁定官方依赖树 |
| plus-ui 6.X 与后端契约不完全匹配 | 中 | 以官方配套版本为准，逐页面联调 |
| 前台 API 兼容遗漏 | 中 | 契约表 + 冒烟测试全量跑 |
| Jetty 与 Undertow 行为差异（SSE/长连接/静态资源） | 中 | 专项回归；配置级可切回 Tomcat |
| 全量模块配置复杂（AI key/MQTT/工作流） | 中 | 模块开关化，未用模块不部署 server |
| 工作量超预期 | 中 | 按里程碑交付，低频页面允许二期 |
| 旧表结构与新框架字段冲突 | 低 | 开发数据可弃，测试数据重建 |

## 14. 交付物清单

1. 后端 4.X 分支：可编译运行的完整工程（全量模块）
2. admin-ui 新分支：Vue 3 重写版管理端
3. SQL：官方基线 + 博客表 + 菜单权限 + 测试数据脚本
4. 《前台 API 契约表》+ 契约测试代码
5. 部署文档（docker-compose + 环境变量清单）
6. 升级说明（迁移点、开关、回滚步骤）

## 15. 验收标准

1. 后端全模块编译通过，docker-compose 一键启动无报错
2. 登录、权限、系统管理（用户/角色/菜单/部门等）全可用
3. 12 个博客 Controller 管理端全链路可用（文章发布含 Markdown + 图片上传）
4. 前台 API 契约测试全绿，fzshuai-weblog-ui-3.X 无需改动即可访问
5. SnailJob 任务注册并执行成功；AI/工作流模块冒烟通过
6. admin-ui Vue 3 版本可完成登录、权限、文章发布、评论审核完整流程
7. 测试数据脚本幂等可重复执行，数据规模符合 7.3 约定




