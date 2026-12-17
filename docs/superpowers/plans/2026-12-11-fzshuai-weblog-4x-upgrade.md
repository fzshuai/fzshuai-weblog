# Fzshuai-Weblog 4.X 升级实施计划

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** 将 fzshuai-weblog 后端升级到 RuoYi-Vue-Plus 6.1.0 全量架构（JDK 21 + Boot 4.1.2），移植博客业务，并重写 admin-ui 为 Vue 3 管理端。

**Architecture:** 新底座重建 + 业务移植。以 6.1.0 源码为骨架复制到 4.X 分支并批量重命名包名/坐标，全量保留官方模块；blog 业务（14 表、12 Controller）从旧版移植适配；admin-ui 以 plus-ui 6.X 为骨架重写；前台 Vue 2 通过 API 契约保持兼容。

**Tech Stack:** JDK 21、Spring Boot 4.1.2、Jetty、MyBatis-Plus 3.5.18、Sa-Token 1.46、Redisson 4.8、SnailJob 2.0.2、Spring AI 2.0、MapStruct Plus、AWS SDK v2、Vue 3 + TS + Element Plus + Vite + Pinia。

---

## 0. 执行说明与环境事实（已核实）

**计划拆分**（设计文档覆盖多子系统，按可独立验收拆为 4 个子计划）：

- 子计划 A（M0-M1）底座重建：本文档 step 级（Task A0-A9）
- 子计划 B（M2）blog 业务移植：任务级（B1-B8），A 验收后细化为 step 级
- 子计划 C（M3）admin-ui 重写：任务级（C1-C6），B 验收后细化为 step 级
- 子计划 D（M4）联调交付：任务级（D1-D4），C 验收后细化为 step 级

**环境事实：**

| 项 | 实测结果 | 影响 |
|---|---|---|
| JDK 21 | `D:\Environment\Java\jdk-21` | 可直接用 |
| Maven | `D:\Environment\apache-maven-3.8.8` | 全局命令统一前缀 |
| Node/npm | v20.20.2 / 10.8.2 | 满足 Vite；pnpm 不可用，前端用 npm |
| Docker | 未安装 | 不使用 Testcontainers/compose，采用本地服务方式 |
| MySQL | 8.0 服务运行中（3306） | CLI 位于 `D:\Environment\MySQL\MySQL Server 8.0\bin` |
| Redis | 7.4.11（Windows Cygwin 版），6379 在跑 | 已满足 6.1.0 Redis>=6 要求（A0 已完成升级） |
| ES/RabbitMQ/SnailJob | 未运行 | 按需启用；SnailJob 由 A7 启动 |
| git | 三个仓库已从 Gitee 重新 clone，历史完整 | 可直接在本会话操作 |

**全局命令前缀**（每个 Maven 任务开头执行）：

```powershell
cd D:\Code\fzshuai-weblog
$env:JAVA_HOME='D:\Environment\Java\jdk-21'
$env:Path="$env:JAVA_HOME\bin;D:\Environment\apache-maven-3.8.8\bin;$env:Path"
```

**TDD 约定**：A 阶段为机械迁移，以编译/启动验证代替测试先行；B 阶段严格 TDD（先写测试再移植）；C 阶段先写 API 类型与接口契约再写页面；D 阶段以契约测试驱动。

**提交约定**：每 Task 至少一次提交，格式 `type: 描述`（feat/fix/refactor/docs/chore/test）。

---

## 子计划 A：底座重建（M0-M1，step 级）

### Task A0: 前置检查与分支准备

**Files:** 无代码变更（git/文件系统操作）

- [x] **Step 1: 升级本地 Redis 到 7.x（前置阻塞项）**

当前 `D:\Environment\redis-3.2` 版本过旧。下载 Windows 版 Redis 7.x（如 tporadowski/redis 7.0.x）或使用 Memurai/WSL，安装为服务或手动启动。

Run: `D:\Environment\redis-7\redis-cli.exe -p 6379 info server | Select-String redis_version`
Expected: `redis_version:7.x.x`（>= 6 即可）

- [x] **Step 2: 确认 git 干净并创建 4.X 分支**

```powershell
cd D:\Code\fzshuai-weblog
git status --short
git checkout -b 4.X
```

Expected: 切换到 `4.X`；如有未提交变更先提交或 stash，不得带病开分支。

- [x] **Step 3: 备份旧 blog 模块与 script（迁移参考）**

```powershell
New-Item -ItemType Directory -Force D:\tmp\fzshuai-3x-backup | Out-Null
Copy-Item D:\Code\fzshuai-weblog\fzshuai-modules\fzshuai-blog D:\tmp\fzshuai-3x-backup\fzshuai-blog -Recurse -Force
Copy-Item D:\Code\fzshuai-weblog\script D:\tmp\fzshuai-3x-backup\script -Recurse -Force
```

Expected: `D:\tmp\fzshuai-3x-backup` 下存在 `fzshuai-blog` 与 `script` 两个目录。

- [x] **Step 4: 提交基线空提交**

```powershell
git commit --allow-empty -m "chore: 开始 4.X 升级（基线 RuoYi-Vue-Plus 6.1.0）"
```

Expected: 提交成功，分支上有基线记录。

### Task A1: 复制 6.1.0 骨架

**Files:**
- Delete: 工作区旧内容（保留 `.git`、`docs`）
- Create: 6.1.0 全部模块源码（来自 `D:\Code\RuoYi-Vue-Plus`）

- [x] **Step 1: 清空工作区（保留 .git 与 docs）**

执行前确认 Task A0 备份完成、git 干净。旧代码已全部在 git 历史中。

```powershell
$root = 'D:\Code\fzshuai-weblog'
Get-ChildItem $root -Force | Where-Object { $_.Name -notin @('.git', 'docs') } | Remove-Item -Recurse -Force
```

Expected: 工作区仅剩 `.git` 与 `docs`。

- [x] **Step 2: 复制 6.1.0 源码（排除官方 git/IDE/构建产物）**

```powershell
robocopy D:\Code\RuoYi-Vue-Plus D:\Code\fzshuai-weblog /E /XD .git .idea .claude .codex .gitee target /XF .gitignore /NFL /NDL /NJH /NJS /NP
if ($LASTEXITCODE -le 7) { 'robocopy ok' } else { throw "robocopy failed: $LASTEXITCODE" }
```

Expected: 输出 `robocopy ok`；根目录出现 `ruoyi-admin`、`ruoyi-common`、`ruoyi-modules`、`ruoyi-extend`、`ruoyi-api`、`script`、`pom.xml`。

- [x] **Step 3: 写入项目 .gitignore**

```powershell
Set-Content -Path D:\Code\fzshuai-weblog\.gitignore -Value 'target/','*.class','*.jar','!.mvn/wrapper/maven-wrapper.jar','.idea/','*.iml','.vscode/','node_modules/','logs/','*.log','.DS_Store' -Encoding UTF8
```

Expected: 文件存在且内容为上述条目（每行一条）。

- [x] **Step 4: 提交骨架快照**

```powershell
git add -A
git commit -m "chore: 导入 RuoYi-Vue-Plus 6.1.0 骨架"
```

Expected: `git log --oneline -1` 显示该提交。

### Task A2: 包名重命名 org.dromara -> top.fzshuai

**Files:**
- Move: 所有 `src/**/org/dromara` -> `src/**/top/fzshuai`
- Modify: 所有文本文件中的 `org.dromara` / `org/dromara`

- [x] **Step 1: 移动 Java 包目录**

```powershell
$root = 'D:\Code\fzshuai-weblog'
Get-ChildItem $root -Recurse -Directory | Where-Object { $_.FullName -match '\\org\\dromara$' } | ForEach-Object {
    $javaRoot = Split-Path (Split-Path $_.FullName -Parent) -Parent
    $dst = Join-Path $javaRoot 'top\fzshuai'
    New-Item -ItemType Directory -Force -Path $dst | Out-Null
    Get-ChildItem $_.FullName -Force | Move-Item -Destination $dst
    $orgDir = Split-Path $_.FullName -Parent
    if (-not (Get-ChildItem $orgDir -Recurse -File -ErrorAction SilentlyContinue)) {
        Remove-Item $orgDir -Recurse -Force
    }
}
```

Expected: 每个 `src/main/java` 与 `src/test/java` 下出现 `top/fzshuai`，`org` 目录被删除。

- [x] **Step 2: 替换文件内容中的包名**

```powershell
$root = 'D:\Code\fzshuai-weblog'
$exts = '.java', '.xml', '.yml', '.yaml', '.properties', '.factories', '.imports', '.txt', '.md', '.json'
Get-ChildItem $root -Recurse -File | Where-Object { $exts -contains $_.Extension.ToLower() } | ForEach-Object {
    $c = Get-Content $_.FullName -Raw
    $n = $c -replace 'org\.dromara', 'top.fzshuai' -replace 'org/dromara', 'top/fzshuai'
    if ($n -ne $c) { Set-Content $_.FullName -Value $n -Encoding UTF8 -NoNewline }
}
```

Expected: 命令执行无报错。

- [x] **Step 3: 验证无残留**

```powershell
Get-ChildItem D:\Code\fzshuai-weblog -Recurse -File | Select-String -Pattern 'org[./]dromara' | Select-Object -First 5
```

Expected: 无输出。

### Task A3: 模块目录与坐标重命名

**Files:**
- Rename: `ruoyi-*` 目录 -> `fzshuai-*`
- Modify: 全部 pom/脚本/配置中的模块坐标

- [x] **Step 1: 重命名模块目录（深层优先，先特殊后通用）**

```powershell
$root = 'D:\Code\fzshuai-weblog'
Get-ChildItem $root -Recurse -Directory | Where-Object { $_.Name -like 'ruoyi-*' } | Sort-Object { $_.FullName.Length } -Descending | ForEach-Object {
    $new = switch ($_.Name) {
        'ruoyi-gen'       { 'fzshuai-generator' }
        'ruoyi-vue-plus'  { 'fzshuai-weblog' }
        default           { $_.Name -replace '^ruoyi-', 'fzshuai-' }
    }
    Rename-Item -LiteralPath $_.FullName -NewName $new
}
```

Expected: `ruoyi-admin`->`fzshuai-admin`、`ruoyi-gen`->`fzshuai-generator`、`ruoyi-common-*`->`fzshuai-common-*` 等。

- [x] **Step 2: 替换文件内容中的坐标（顺序关键）**

```powershell
$root = 'D:\Code\fzshuai-weblog'
$exts = '.xml', '.java', '.yml', '.yaml', '.properties', '.factories', '.imports', '.bat', '.sh', '.md', '.txt'
Get-ChildItem $root -Recurse -File | Where-Object { $exts -contains $_.Extension.ToLower() } | ForEach-Object {
    $c = Get-Content $_.FullName -Raw
    $n = $c -replace 'ruoyi-vue-plus', 'fzshuai-weblog' -replace 'ruoyi-gen', 'fzshuai-generator' -replace 'ruoyi-', 'fzshuai-'
    if ($n -ne $c) { Set-Content $_.FullName -Value $n -Encoding UTF8 -NoNewline }
}
```

注意：`ruoyi-gen` 必须先于 `ruoyi-` 替换，否则会产生错误的 `fzshuai-gen`。

- [x] **Step 3: 修改根 pom 版本与品牌**

文件：`D:\Code\fzshuai-weblog\pom.xml`

- `<revision>6.1.0</revision>` -> `<revision>4.0.0</revision>`
- `<name>` -> `Fzshuai-Weblog`
- `<url>` -> `https://gitee.com/fu-zhanshuai/fzshuai-weblog`
- `<description>` -> `Fzshuai-Weblog 博客系统（基于 RuoYi-Vue-Plus 6.1.0）`

- [x] **Step 4: 验证无 ruoyi 坐标残留**

```powershell
Get-ChildItem D:\Code\fzshuai-weblog -Recurse -Filter pom.xml | Select-String -Pattern 'ruoyi' | Select-Object -First 5
```

Expected: 无输出（`ry_*.sql` 文件名不属于坐标，允许保留）。

- [x] **Step 5: 提交**

```powershell
git add -A
git commit -m "refactor: 重命名包名与模块坐标为 top.fzshuai / fzshuai-*"
```

### Task A4: 启动类与品牌配置

**Files:**
- Rename/Modify: `fzshuai-admin/src/main/java/top/fzshuai/FzshuaiWeblogApplication.java`
- Modify: `fzshuai-admin/src/main/resources/application.yml`、`banner.txt`

- [x] **Step 1: 重命名启动类**

```powershell
$app = Get-ChildItem D:\Code\fzshuai-weblog\fzshuai-admin\src\main\java -Recurse -Filter DromaraApplication.java
Rename-Item -LiteralPath $app.FullName -NewName FzshuaiWeblogApplication.java
$newPath = Join-Path $app.DirectoryName 'FzshuaiWeblogApplication.java'
(Get-Content $newPath -Raw) -replace 'DromaraApplication', 'FzshuaiWeblogApplication' | Set-Content $newPath -Encoding UTF8 -NoNewline
```

Expected: 文件与类名均为 `FzshuaiWeblogApplication`。

- [x] **Step 2: 品牌配置**

修改 `fzshuai-admin/src/main/resources/application.yml`：

- `ruoyi.name`（如存在）-> `Fzshuai-Weblog`
- `spring.application.name`（如存在）-> `Fzshuai-Weblog`
- 日志包名已由 Task A2 自动替换，无需手改

- [x] **Step 3: 替换 banner**

```powershell
Set-Content -Path D:\Code\fzshuai-weblog\fzshuai-admin\src\main\resources\banner.txt -Value 'Fzshuai-Weblog 4.0.0 (based on RuoYi-Vue-Plus 6.1.0)' -Encoding UTF8
```

- [x] **Step 4: 提交**

```powershell
git add -A
git commit -m "feat: 启动类与品牌配置改为 Fzshuai-Weblog"
```

### Task A5: JDK 21 全量编译

**Files:** 无新增；修复编译错误涉及的文件

- [x] **Step 1: 全量构建**

```powershell
cd D:\Code\fzshuai-weblog
$env:JAVA_HOME='D:\Environment\Java\jdk-21'
$env:Path="$env:JAVA_HOME\bin;D:\Environment\apache-maven-3.8.8\bin;$env:Path"
mvn clean install -DskipTests -T 1C
```

Expected: `BUILD SUCCESS`。首次构建需从华为云仓库下载 Boot 4.1.2 等依赖，网络受限时按沙箱提示申请放行。

- [x] **Step 2: 修复编译问题（如有）并重跑**

常见问题：注解处理器顺序（lombok + mapstruct-plus）、模块依赖缺失、Windows 路径长度。逐个修复后重跑 Step 1 直至 `BUILD SUCCESS`。

- [x] **Step 3: 提交修复**

```powershell
git add -A
git commit -m "fix: 修复 JDK21/Boot4 编译问题"
```

无修改则跳过本步。

### Task A6: 数据库基线与本地连接

**Files:**
- Modify: `fzshuai-admin/src/main/resources/application-dev.yml`
- Create: 数据库 `fzshuai_blog_4x`（导入官方 4 个 SQL）

- [x] **Step 1: 创建数据库并导入基线 SQL**

```powershell
$mysql = 'D:\Environment\MySQL\MySQL Server 8.0\bin\mysql.exe'
& $mysql -uroot -p -e "CREATE DATABASE IF NOT EXISTS fzshuai_blog_4x DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;"
& $mysql -uroot -p fzshuai_blog_4x < D:\Code\fzshuai-weblog\script\sql\ry_vue.sql
& $mysql -uroot -p fzshuai_blog_4x < D:\Code\fzshuai-weblog\script\sql\ry_job.sql
& $mysql -uroot -p fzshuai_blog_4x < D:\Code\fzshuai-weblog\script\sql\ry_ai.sql
& $mysql -uroot -p fzshuai_blog_4x < D:\Code\fzshuai-weblog\script\sql\ry_workflow.sql
```

按提示输入本地 MySQL root 密码；如密码含特殊字符，改用 Navicat/DataGrip 执行同序脚本。
Expected: 无 ERROR；`SHOW TABLES` 可见 `sys_*`、`sj_*`、AI 与工作流相关表。

- [x] **Step 2: 配置本地连接**

修改 `fzshuai-admin/src/main/resources/application-dev.yml`：

- `spring.datasource.dynamic.datasource.master.url` -> `jdbc:mysql://127.0.0.1:3306/fzshuai_blog_4x?...`（沿用官方参数）
- `username` / `password` -> 本地 MySQL 账号
- `spring.data.redis.host` -> `127.0.0.1`，`port` -> `6379`
- 未启用组件（RabbitMQ/ES/MinIO/AI key）保持官方默认关闭或占位值，以启动不报错为准

- [x] **Step 3: 启动后端**

```powershell
mvn -pl fzshuai-admin -am spring-boot:run
```

Expected: 日志出现 `Started FzshuaiWeblogApplication`，无 ERROR。

- [x] **Step 4: 登录冒烟**

浏览器访问 `http://localhost:8080`，使用 `admin / admin123` 登录。
Expected: 登录成功，进入首页，系统管理 -> 用户管理可正常查询。

- [x] **Step 5: 提交**

```powershell
git add -A
git commit -m "feat: 本地环境配置与数据库基线导入"
```

### Task A7: SnailJob 调度接入

**Files:**
- Modify: `fzshuai-extend/fzshuai-snailjob-server/src/main/resources/application*.yml`
- Modify: `fzshuai-job` 相关客户端配置（如需）

- [x] **Step 1: 配置 SnailJob server**

修改 `fzshuai-extend/fzshuai-snailjob-server/src/main/resources/application-dev.yml`：

- 数据库 -> `fzshuai_blog_4x`（`sj_*` 表已由 ry_job.sql 导入）
- `server.port` -> `8800`（确认本地未占用）

- [x] **Step 2: 启动 SnailJob server**

```powershell
mvn -pl fzshuai-extend/fzshuai-snailjob-server -am spring-boot:run
```

Expected: 日志 `Started ...SnailJobServer`；`http://localhost:8800` 可访问控制台。

- [x] **Step 3: 验证客户端注册**

重启 fzshuai-admin，观察日志中 SnailJob 客户端注册成功、无连接拒绝。
Expected: 控制台可见应用分组与内置 demo 任务。

- [x] **Step 4: 提交**

```powershell
git add -A
git commit -m "feat: 接入 SnailJob 调度服务"
```

### Task A8: AI 与工作流模块冒烟

**Files:** 无代码变更（配置开关验证）

- [x] **Step 1: 无 AI key 启动验证**

保持 AI 相关配置为空/关闭，启动后端。
Expected: 应用正常启动，AI 模块不报致命错误（允许告警）。

- [x] **Step 2: 工作流模块启动验证**

确认工作流相关表已导入（ry_workflow.sql），启动后访问工作流相关接口/页面无 500。
Expected: 模块可用或按开关降级。

- [x] **Step 3: 提交（如有配置调整）**

```powershell
git add -A
git commit -m "chore: AI/工作流模块本地开关配置"
```

### Task A9: 底座验收（M1 出口）

**Files:** 无

- [x] **Step 1: 执行验收清单**

全部满足：

- `mvn clean install -DskipTests` -> BUILD SUCCESS
- 后端启动无 ERROR
- admin/admin123 登录成功；用户/角色/菜单/部门增删改查正常
- SnailJob 控制台可访问且任务可见
- AI/工作流模块启动不报致命错误

- [x] **Step 2: 打里程碑 tag**

```powershell
git tag v4.0.0-M1
```

Expected: tag 创建成功。

---

## 子计划 B：blog 业务移植（M2，任务级；A 验收后细化为 step 级）

### Task B1: blog 模块骨架

**Files:**
- Create: `fzshuai-modules/fzshuai-blog/pom.xml`
- Modify: `fzshuai-modules/pom.xml`（增加 `<module>fzshuai-blog</module>`）
- Create: `fzshuai-modules/fzshuai-blog/src/main/java/top/fzshuai/blog/`（包根）

**验收:** `mvn -pl fzshuai-modules/fzshuai-blog -am clean compile` -> BUILD SUCCESS
**提交:** `feat(blog): 初始化 blog 业务模块`

### Task B2: 领域层迁移（14 实体）

**Files:**
- Create: `.../blog/domain/*.java`（14 个实体，源自备份 `D:\tmp\fzshuai-3x-backup\fzshuai-blog\...\domain`）
- Create: `.../blog/domain/bo/*.java`、`.../blog/domain/vo/*.java`

**适配要点:**

- `javax.*` -> `jakarta.*`
- bo/vo 增加 MapStruct Plus `@AutoMapper(target = Xxx.class)`
- 实体继承官方 `BaseEntity`，主键 `@TableId(value = "id", type = IdType.ASSIGN_ID)`
- 逻辑删除 `@TableLogic`、审计字段对齐官方规范

**验收:** 编译通过；实体字段与 14 张 `blog_*` 表列一一对应（对照 `D:\tmp\fzshuai-3x-backup\script\sql\fzshuai_blog.sql` 人工核对）
**提交:** `feat(blog): 迁移领域模型（14 实体 + BO/VO）`

### Task B3: Mapper 层迁移

**Files:**
- Create: `.../blog/mapper/*.java`
- Create: `fzshuai-modules/fzshuai-blog/src/main/resources/mapper/blog/*.xml`

**适配要点:** 继承官方 `BaseMapperPlus`；XML `namespace` 改为 `top.fzshuai.blog.mapper.*`；resultMap/SQL 与 14 表对齐。
**验收:** 启动无 mapper 绑定错误；任选 2 个 mapper 做 CRUD 冒烟。
**提交:** `feat(blog): 迁移 Mapper 层`

### Task B4: Service 层迁移（TDD 起点）

**Files:**
- Create: `.../blog/service/*.java`、`.../blog/service/impl/*.java`
- Test: `.../blog/src/test/java/top/fzshuai/blog/service/ArticleServiceTest.java`（先写）

**TDD 步骤（细化时展开）:**

1. 先写 ArticleService 新增/查询/删除的失败测试（直连本地测试库 `fzshuai_blog_4x_test`）
2. 迁移 service 实现，注入官方 `RedisUtils`/`CacheUtils`/OSS 客户端
3. 跑绿

**验收:** `mvn -pl fzshuai-modules/fzshuai-blog test` 全绿
**提交:** `feat(blog): 迁移 Service 层（含单元/集成测试）`

### Task B5: Controller 层迁移（12 个，路径不变）

**Files:** Create `.../blog/controller/*.java`（Album/Article/BlogInfo/BlogPage/Category/Comment/FriendLink/Message/Photo/Tag/Talk/WebsiteConfig）

**适配要点:** `@SaCheckPermission` 权限标识沿用旧值（如 `blog:article:list`）；分页用官方 `PageQuery`/`TableDataInfo`；保留旧 URL 与响应结构。
**验收:** 12 组接口 `/blog/**` 可访问；Swagger 分组可见 blog 接口。
**提交:** `feat(blog): 迁移 12 个 Controller（API 路径保持不变）`

### Task B6: 菜单与按钮权限 SQL

**Files:** Create `script/sql/fzshuai_blog_menu.sql`

**内容:** `sys_menu` 插入脚本——"博客管理"目录 + 12 个菜单 + 每模块列表/查询/新增/修改/删除/导出按钮；`menu_id` 从 2000 起避开官方；`perms` 与 B5 权限标识一致。
**验收:** 导入后 admin 可见"博客管理"菜单；按钮权限随角色生效。
**提交:** `feat(blog): 博客模块菜单与按钮权限脚本`

### Task B7: 测试数据 SQL

**Files:** Create `script/sql/fzshuai_blog_test_data.sql`

**内容（幂等，固定 ID，先 DELETE 后 INSERT）:**

| 数据 | 规模 |
|---|---|
| 用户 | admin + 5 |
| 分类/标签 | 6/12 |
| 文章 | 20 篇 Markdown（覆盖原创/转载/置顶/草稿/加密） |
| 评论 | 50（含楼中楼、待审核） |
| 留言/友链/说说 | 15/8/8 |
| 相册/照片 | 3/12（picsum 占位图） |
| 网站配置/博客页面 | 1/若干 |
| 访问统计 | dashboard 样例 |

**验收:** 连续执行两次结果一致；文章/评论列表数据展示正常。
**提交:** `feat(blog): 博客测试数据脚本`

### Task B8: 业务验收（M2 出口）

**验收清单:**

- 12 个 Controller 管理端全链路可用（文章发布含 Markdown + 图片上传 OSS）
- 菜单权限与按钮权限生效
- 集成测试全绿
- 测试数据脚本幂等

**提交:** `git tag v4.0.0-M2`

---

## 子计划 C：admin-ui 重写（M3，任务级；B 验收后细化为 step 级）

### Task C1: 新分支与 plus-ui 骨架

**操作:**

```powershell
cd D:\Code\fzshuai-admin-ui
git checkout -b vue3
git clone -b 6.X https://gitee.com/JavaLionLi/plus-ui.git D:\tmp\plus-ui-6x
```

clone 需网络，按沙箱提示授权。

复制 plus-ui 内容到 `D:\Code\fzshuai-admin-ui`（保留 `.git`），修改 `package.json`：`name` -> `fzshuai-admin-ui`，`version` -> `4.0.0`。
安装依赖：`npm install`（pnpm 不可用）。
**验收:** `npm run dev` 启动，登录页可访问并对接本地后端。
**提交:** `feat(ui): 导入 plus-ui 6.X 骨架`

### Task C2: 品牌与布局定制

**Files:** 登录页、标题、logo、页脚、浏览器 title 等品牌资源
**验收:** 全站品牌信息为 Fzshuai-Weblog，无 RuoYi 残留文案（保留开源协议声明）。
**提交:** `feat(ui): 品牌与布局定制`

### Task C3: 官方页面联调（system/monitor/tool）

**范围:** 用户/角色/菜单/部门/岗位/字典/参数/公告/日志/在线用户/定时任务/缓存监控/代码生成/接口文档
**验收:** 上述页面与 6.1.0 后端联调无报错，核心 CRUD 可用。
**提交:** `feat(ui): 官方页面联调通过`

### Task C4: blog 页面重写（12 模块）

**Files:** `src/views/blog/{article,category,tag,comment,message,friendLink,talk,album,photo,websiteConfig,blogInfo,blogPage}/index.vue` + `src/api/blog/*.ts`

**技术要点:** md-editor-v3（文章）、el-tree-select（分类树）、vuedraggable@next（排序）、vue-cropper@next（裁剪）。
**优先级:** article/category/tag/comment -> message/friendLink/talk/album/photo/websiteConfig -> blogInfo/blogPage。
**验收:** 12 模块列表/新增/编辑/删除全流程可用。
**提交:** 每 2-3 个模块提交一次，`feat(ui): blog xxx 页面`。

### Task C5: 权限与路由

**要点:** 动态路由由后端菜单驱动；按钮权限 `v-hasPermi` 对齐 B6 的 perms。
**验收:** 不同角色（admin/普通用户）菜单与按钮可见性正确。
**提交:** `feat(ui): 博客权限与路由接入`

### Task C6: 构建与联调（M3 出口）

**验收:** `npm run build:prod` 成功；dist 由 Nginx 托管可访问；登录->文章发布->评论审核全流程通过。
**提交:** `git tag v4.0.0-M3`

---

## 子计划 D：联调与交付（M4，任务级；C 验收后细化为 step 级）

### Task D1: 前台 API 契约表与契约测试

**Files:**
- Create: `docs/api-contract.md`（从 `D:\Code\fzshuai-weblog-ui-3.X\src\api` 提取，20~30 接口）
- Create: `fzshuai-admin/src/test/java/top/fzshuai/contract/BlogApiContractTest.java`

**验收:** 契约测试全绿（路径/方法/响应结构 code/msg/data、rows/total 与旧版一致）。
**提交:** `test: 前台 API 契约测试`

### Task D2: 前台兼容验证

**操作:** 启动 `fzshuai-weblog-ui-3.X`（Vue 2）对接新后端
**回归清单:** 首页/归档/分类/标签/文章详情/评论/留言/友链/说说/相册/关于
**验收:** 前台零代码改动，功能正常。
**提交:** `docs: 前台兼容验证记录`

### Task D3: 部署文档

**Files:** Create `docs/deploy.md`；更新 `script/bin/fzshuai-weblog.bat`、`fzshuai-weblog.sh`
**内容:** JDK21/MySQL8/Redis7/SnailJob/Nginx 部署步骤、环境变量清单、启动顺序、回滚步骤。
**验收:** 按文档从零启动成功一次。
**提交:** `docs: 部署文档`

### Task D4: 总验收与发版

**验收:** 设计文档第 15 节 7 条验收标准全部通过。
**提交:** `git tag v4.0.0`；输出升级总结（迁移点/开关/遗留项）。

---

## 执行记录

### A 阶段（M0-M1，已完成）

| Task | 状态 | 提交/证据 | 验收结论 |
|---|---|---|---|
| A0 | ✅ | `0948df9` | Redis 已升级至 7.4.11（6379 实测）；4.X 分支建立；3.X 备份位于 `D:\tmp\fzshuai-3x-backup` |
| A1 | ✅ | `8106824` | 6.1.0 骨架导入并提交快照 |
| A2 | ✅ | `f099412` | 包名统一 `top.fzshuai`，业务代码无 `org.dromara` 残留 |
| A3 | ✅ | `34477f0` | 模块坐标统一 `fzshuai-*`，根 pom 版本 4.0.0 |
| A4 | ✅ | `e5da8a2` | 启动类 `FzshuaiWeblogApplication`，品牌配置完成 |
| A5 | ✅ | `eb7806d` | `mvn clean install -DskipTests` BUILD SUCCESS |
| A6 | ✅ | `b024c0b` | 基线库导入，admin/admin123 登录成功 |
| A7 | ✅ | `95efa9c` | SnailJob 客户端接入；server 未常驻时客户端注册为 UNAVAILABLE 属预期 |
| A8 | ✅ | — | 无 AI key 启动无致命错误，工作流模块随应用启动正常（B5-B8 多次启动验证） |
| A9 | ✅ | tag `v4.0.0-M1` | M1 出口达成 |

### B 阶段（M2，已完成）

| Task | 提交 | 验收结论 |
|---|---|---|
| B1 | `ae51e1e` | blog 模块骨架编译通过 |
| B2 | `71510e1`、`0607cf5` | 14 实体 + BO/VO 编译通过；7 个 DTO/VO 补齐 `@AutoMapper` |
| B3 | `20af6cb` | 启动无 mapper 绑定错误 |
| B4 | `ea4852d` | `ArticleServiceImplTest` 3/3 全绿（直连本地测试库） |
| B5 | `a133af4`、`653af71`、`7606b0e` | 12 个 Controller 迁移，7 个公开接口 HTTP 200；修正照片/分类权限标识；类注释 `@date`→`@since` |
| B6 | `2c05830` | admin 可见 `/blog` + 12 子菜单；文章 5 个按钮 perms 齐全；角色菜单树半选语义正常 |
| B7 | `7e76613` | 测试数据脚本连跑两次 RC=0、各表计数一致（幂等） |
| B8 | `5a66fcb`、`5b3889a` 等 | 验收脚本 30/30 通过（未登录 401、登录、10 个管理端列表、配置、关于我、文章/分类 CRUD、评论审核、导出）；tag `v4.0.0-M2` |

**B 阶段修复记录：**

- `653af71`：`PhotoController` 权限 `photo:photo:edit`→`blog:photo:edit`，`CategoryController.add` 恢复 `blog:category:add`。
- `0607cf5`：7 个 DTO/VO 补 `@AutoMapper`，修复转换缺失。
- `5a66fcb`：说说图片非数字按 URL 处理；`CommentMapper.xml` 的 `web_site` 映射为 null（6.1.0 基线无此列）。
- `5b3889a`：`ArticleTag.delFlag` 去掉 `@TableLogic`，改用物理删除，避免复合主键重新绑定冲突。

**遗留与说明：**

- MinIO 未运行，OSS 图片上传未本地实测（文章 Markdown 增删改已验证）。
- SnailJob server 未常驻，应用日志 `JobExecutorRegistrar UNAVAILABLE` 属预期噪音。
- 正式集成/契约测试规划在 D1（`docs/api-contract.md` + `BlogApiContractTest`）。

### C 阶段（M3，已完成）

| Task | 状态 | 提交 | 验收结论 |
|---|---|---|---|
| C1 | ✅ | `874a5c9`（admin-ui 4.X） | plus-ui 6.X-Vue 骨架导入；`npm install --legacy-peer-deps` 成功（356 包）；`npm run dev` 登录页 200，`/dev-api/auth/code` 经代理返回验证码 |
| C2 | ✅ | `6b85b9e`（admin-ui）、`3f8e384`（后端 SQL） | 站点标题/logo/登录页/注册页/首页/导航栏品牌化为 Fzshuai-Weblog；移除 RuoYiGit/RuoYiDoc；替换 logo/favicon；admin 昵称改为 fzshuai；登录页截图验收通过；`npm run build:prod` 成功 |
| C3 | ✅ | `3ddf214`（admin-ui） | 18 个官方页面（system/monitor/tool）无控制台/接口错误；公告新增-查询-删除闭环通过；`/v3/api-docs` 与 `/swagger-ui/index.html` 返回 200 |
| C4 | ✅ | `f9983bb`、`2c17f79`（admin-ui）；`1a6696a`、`9833bbe`（后端） | 12 模块 API/页面 + 发布文章页（隐藏菜单 2063）+ 字典 `article_type`/`article_status`；Playwright 冒烟 24/24（13 路由、分类/标签/友链/说说/页面 CRUD、评论/留言审核、相册→照片上传/批删、发布文章、网站配置、关于我）；`vue-tsc`/`oxlint`/`oxfmt`/`build:prod` 全部通过 |
| C5 | ✅ | 无代码改动（页面已用 `v-hasPermi`，路由由后端菜单驱动） | 权限对账：页面 perms ⊆ 菜单 SQL = Controller `@SaCheckPermission`；Playwright 13/13（普通角色仅见 文章/分类/标签 且按钮按 perms 隐藏、未授权路由 404、发布文章隐藏菜单可访问、接口鉴权 403/200、admin 全量菜单且隐藏菜单不显示）；夹具 `logs/pw/c5-fixture.sql`，验证 `logs/c5-verify-run5.log` |
| C6 | ✅ | `git tag v4.0.0-M3`（admin-ui `2c17f79`） | `npm run build:prod` 成功；Nginx 1.28 托管 `dist`（SPA 回退、gzip_static、`/prod-api/` 反代 8080）可访问；Playwright 对生产包冒烟 29/29（登录、13 路由、5 个 CRUD、评论/留言审核、相册→照片、发布文章、网站配置、关于我、SSE 消息通道），Nginx 无 4xx/5xx；脚本 `logs/c6-verify.ps1`，日志 `logs/c6-verify-run4.log` |

**C 阶段修复记录（冒烟中发现）：**

- `f9983bb`：发布页设置弹窗改用 `showDialog`，避免 `resetForm` 清空已输入的标题/正文；相册封面去掉 `@click.stop`，点击卡片可进入照片页。
- `2c17f79`：`ImageUpload` 对非 ossId 字符串按 URL 回显（兼容 3.X 网站配置头像等 URL 值）；`uploadOss` 关闭前端重复提交守卫（`FormData` 序列化后无法区分，多文件并发上传被误拦）。
- `9833bbe`：留言 `auditMessage` 原写 `"Y"/"N"`，与 `BlogConstant.YES/NO`（1/0）及列表 MapStruct `Integer` 转换冲突导致 500，统一为 `String.valueOf(YES/NO)`；查询条件同步转为字符串。
- 冒烟脚本：`logs/c4-verify.ps1`（启动 S3 mock + 后端 + Vite 后执行 `logs/pw/c4-verify.mjs`），最近一轮 `logs/c4-verify-run4.log` PASS=24 FAIL=0。

**C 阶段遗留与说明：**

- 本机无 MinIO，OSS 上传通过零依赖 S3 mock（`logs/s3mock/server.mjs`，`127.0.0.1:9000`）验证；真实 MinIO 联调留到 D2/D3。
- 3.X 旧库 `blog_message.is_review` 可能存在 `'Y'/'N'` 历史值，升级时需归一化为 `'1'/'0'`（D3 部署文档补充 `UPDATE` 语句）。
- 网站配置头像/收款码在 3.X 为 URL 语义，4.X 界面可回显；重新上传后存 ossId（`@Translation` 翻译为 URL）。
- 角色需分配隐藏菜单「发布文章」(2063) 才能从文章列表进入发布页；C5 验证用的「博客编辑」角色/用户为临时夹具，运行后已清理。

### D 阶段（M4，进行中）

| Task | 状态 | 提交 | 验收结论 |
|---|---|---|---|
| D1 | ✅ | 本次提交 | 盘点 3.X 前台 38 处调用，冻结 20 条契约；补齐 `/blogLogin`、`/blogLogout`、`/blogRegister/code`、`/blogRegister`、`/system/social/binding/{source}`、`/system/social/blog/callback`、`/system/user/info` 7 条账号接口；为 3.X 写错的 5 条路径加别名；`BlogApiContractTest` 4/4 通过（映射核对、逐行响应结构、回调尾斜杠、Long/日期序列化） |

**D 阶段遗留与说明：**

- 3.X 前台 `/api/logout`、`/api/users/*`、`/api/voice`、说说点赞、头像上传在 3.X 后端即不存在或语义不同，无法零改动兼容，见 `docs/api-contract.md` 第 4 节，D2 评估是否改前台。

---

## 设计文档覆盖映射（自审用）

| 设计文档章节 | 对应任务 |
|---|---|
| 5 目标架构与工程结构 | A1-A4 |
| 6 技术迁移清单 | A2-A5、B2-B5 |
| 7 数据库基线与测试数据 | A6、B6-B7 |
| 8 API 兼容契约 | D1-D2 |
| 9 admin-ui 重写 | C1-C5 |
| 10 测试策略 | A5/A6 验证、B4/B8、D1 |
| 11 部署方案 | A6/A7、D3 |
| 12 里程碑 | A=M0/M1、B=M2、C=M3、D=M4 |
| 13 风险清单 | 各任务验证点、A0 Redis 升级、A8 模块开关 |
| 14 交付物 | A/B/C/D 全部任务 |
| 15 验收标准 | A9、B8、C6、D4 |

## 偏差与说明

1. **Testcontainers -> 本地测试库**：本机无 Docker，B 阶段集成测试直连本地 MySQL 测试库（`fzshuai_blog_4x_test`），设计文档第 10 节已同步修订。
2. **Redis 版本前置**：本地 Redis 3.2 不满足 6.1.0 要求（Redis >= 6），A0 增加强制升级步骤（已升级至 7.4.11）。
3. **git 已恢复**：三个仓库均已从 Gitee 重新 clone，分支与历史完整，可直接操作。

## 自审记录

- **Spec coverage**：设计文档 15 节全部有对应任务（见覆盖映射表），无缺口。
- **Placeholder scan**：无 TBD/TODO；B/C/D 为任务级分解并明确细化时点（A/B/C 验收后），非占位符。
- **Type consistency**：模块坐标统一 `fzshuai-*`（A3 后全局一致）；启动类 `FzshuaiWeblogApplication` 全文一致；权限标识 `blog:*:*` 在 B5/B6/C5 一致。

## 执行方式

计划已就绪，两种执行方式：

1. **Subagent-Driven（推荐）**：每个 Task 派发独立子代理，任务间评审，快速迭代。
2. **Inline Execution**：在本会话按批次执行，检查点评审。

