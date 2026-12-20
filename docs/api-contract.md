# 前台 API 契约

3.X 前台（`fzshuai-weblog-ui` 分支 `3.X`，`70b915c`）没有独立的 `src/api` 目录，49 处 `/api/**` 调用内联在 views/components 中；去重后 38 条。本文以 3.X 后端（`933c905`）与 4.X 后端的实际映射逐条核对，由 `BlogApiContractTest` 按表校验。

通用约定：

- 代理层去掉 `/api` 前缀，下表“路径”即后端映射。
- 响应统一 `R<T>`：`{code, msg, data}`，成功 `code=200`。
- 日期 `yyyy-MM-dd HH:mm:ss`；Long 超过 JS 安全整数时序列化为字符串。
- 分页 VO：`PageResultVo{recordList, count}`、`ArticlePreviewListVo{articlePreviewDtoList, name}`、`FrontPhotoDto{photoAlbumCover, isCustomCover, photoAlbumCoverUrl, photoAlbumName, photoList}`。

## 1. 冻结接口（3.X / 4.X 均有，路径方法不变）

| # | 方法 | 路径 | 鉴权 | 入参 | 响应 data | data 字段 | 前台调用处 |
|---|---|---|---|---|---|---|---|
| 1 | GET | `/blog/blogInfo` | 否 | - | `BlogHomeInfoVo` | articleCount,categoryCount,tagCount,viewsCount,websiteConfig,blogPageList[].pageLabel,blogPageList[].pageCoverUrl,blogPageList[].isCustomCover | App.vue:66 |
| 2 | GET | `/blog/blogInfo/about` | 否 | - | `String` | - | About.vue:44 |
| 3 | POST | `/blog/blogInfo/report` | 否 | - | `void` | - | App.vue:49 |
| 4 | GET | `/blog/article/articles` | 否 | - | `List<ArticleHomeVo>` | articleId,articleTitle,articleContent,articleCoverUrl,isCustomCover,createTime,isTop,categoryId,categoryName,tagDtoList | Home.vue:307 |
| 5 | GET | `/blog/article/articles/archives` | 否 | - | `PageResultVo<ArchiveVo>` | recordList[].articleId,recordList[].articleTitle,recordList[].createTime,count | Archive.vue:55 |
| 6 | GET | `/blog/article/articles/{articleId}` | 否 | path | `ArticleDetailVo` | articleId,articleTitle,articleContent,articleCoverUrl,isCustomCover,likeCount,viewsCount,createTime,updateTime,categoryId,categoryName,tagDtoList,lastArticle,nextArticle,recommendArticleList,newestArticleList | Article.vue:310 |
| 7 | GET | `/blog/article/articles/condition` | 否 | query: ConditionVo | `ArticlePreviewListVo` | articlePreviewDtoList[].articleId,articlePreviewDtoList[].articleTitle,articlePreviewDtoList[].articleCoverUrl,articlePreviewDtoList[].isCustomCover,articlePreviewDtoList[].createTime,articlePreviewDtoList[].categoryName,name | ArticleList.vue:95 |
| 8 | GET | `/blog/article/articles/search` | 否 | query: keywords | `List<ArticleSearchVo>` | articleId,articleTitle,articleContent | SearchModel.vue:79 |
| 9 | POST | `/blog/article/articles/{articleId}/like` | 否 | path | `void` | - | Article.vue:375 |
| 10 | GET | `/blog/category/categories` | 否 | - | `PageResultVo<CategoryDto>` | recordList[].categoryId,recordList[].categoryName,recordList[].articleCount,count | Category.vue:39 |
| 11 | GET | `/blog/tag/tags` | 否 | - | `PageResultVo<TagDto>` | recordList[].tagId,recordList[].tagName,count | Tag.vue:37 |
| 12 | GET | `/blog/comment/comments` | 否 | query: CommentVo | `PageResultVo<CommentDto>` | recordList[].commentId,recordList[].userId,recordList[].nickname,recordList[].avatar,recordList[].webSite,recordList[].commentContent,recordList[].likeCount,recordList[].createTime,recordList[].replyCount,recordList[].replyDtoList,count | Comment.vue:288 |
| 13 | POST | `/blog/comment/comments` | 否 | body: CommentVo | `void` | - | Comment.vue:336 |
| 14 | GET | `/blog/comment/comments/{commentId}/replies` | 否 | path | `List<ReplyDto>` | commentId,parentId,userId,nickname,avatar,webSite,replyUserId,replyNickname,replyWebSite,commentContent,likeCount,createTime | TalkComment.vue:249 |
| 15 | POST | `/blog/comment/comments/{commentId}/like` | 登录 | path | `void` | - | Comment.vue:365 |
| 16 | GET | `/blog/message/messages` | 否 | - | `List<MessageVo>` | messageId,nickname,avatar,messageContent,ipAddress,ipSource,time,isReview | Message.vue:80 |
| 17 | POST | `/blog/message/messages` | 否 | body: MessageVo | `void` | - | Message.vue:77 |
| 18 | GET | `/blog/friendLink/links` | 否 | - | `List<FriendLinkVo>` | friendLinkId,linkName,linkAvatar,linkAddress,linkIntro | FriendLink.vue:69 |
| 19 | GET | `/blog/talk/talks` | 否 | - | `PageResultVo<TalkDto>` | recordList[].talkId,recordList[].nickname,recordList[].avatar,recordList[].content,recordList[].imgList,recordList[].isTop,recordList[].likeCount,recordList[].commentCount,recordList[].createTime,count | Talk.vue:105 |
| 20 | GET | `/blog/talk/{talkId}` | 否 | path | `TalkVo` | talkId,userId,avatar,nickName,content,imgList,isTop | TalkInfo.vue:94 |

## 2. 4.X 补齐的接口（3.X 有、4.X 基线缺，admin 模块 `BlogAuthController`）

| # | 方法 | 路径 | 鉴权 | 入参 | 响应 data | data 字段 | 说明 |
|---|---|---|---|---|---|---|---|
| 21 | POST | `/blogLogin` | 否 | form: username,password | `BlogLoginUser` | userId,username,nickname,avatar,email | 只校验密码，不创建 Sa-Token 会话；复用 `SysLoginService.checkLogin` 的错误次数限制 |
| 22 | GET | `/blogLogout` | 否 | - | `void` | - | 前台自行清 store，后端直接返回成功 |
| 23 | GET | `/blogRegister/code` | 否 | query: email | `void` | - | 邮件改走 `fzshuai-common-mail`；验证码 Redis 15 分钟（3.X 误用 `Duration.ofMillis(15*60)`，实际 0.9 秒过期） |
| 24 | POST | `/blogRegister` | 否 | body: username,password,email,code | `void` | - | 校验验证码与用户名唯一；新增 `sys.account.registerUser` 开关校验，与 `/auth/register` 一致 |
| 25 | GET | `/system/social/binding/{source}` | 否 | path | `String` | - | 三方授权地址，放在 `msg` 字段（沿用 3.X 约定，前台读取后跳转）；4.X 原生为 `/auth/binding/{source}`，此处沿用 3.X 路径 |
| 26 | POST | `/system/social/blog/callback` | 否 | body: source,code,state | `BlogLoginUser` | userId,username,nickname,avatar,email | 兼容 3.X 前台的尾斜杠写法 `.../callback/`；社交记录已绑定用户时回查真实 userId（3.X 一直为 null） |
| 27 | PUT | `/system/user/info` | 否 | body: userId,nickname,intro,webSite | `void` | - | 只更新昵称：6.1.0 基线 `sys_user` 无 `intro`/`web_site` 列，与评论 `web_site` 的处理一致 |

## 3. 路径别名（3.X 前台写错、后端从未有，blog 模块 `BlogCompatController`）

| # | 方法 | 路径 | 鉴权 | 入参 | 响应 data | data 字段 | 等价于 |
|---|---|---|---|---|---|---|---|
| 28 | GET | `/articles/archives` | 否 | - | `PageResultVo<ArchiveVo>` | recordList[].articleId,recordList[].articleTitle,recordList[].createTime,count | `/blog/article/articles/archives`（Archive.vue:78 的分页 watch） |
| 29 | GET | `/blog/photos/albums` | 否 | - | `List<AlbumVo>` | albumId,albumName,albumDesc,albumCover,isCustomCover,albumCoverUrl,photoCount,status | `/blog/album/photos/albums`（Album.vue:36） |
| 30 | GET | `/blog/albums/{albumId}/photos` | 否 | path, query: current,size | `FrontPhotoDto` | photoAlbumCover,isCustomCover,photoAlbumCoverUrl,photoAlbumName,photoList | `/blog/photo/albums/{albumId}/photos`（Photo.vue:47） |
| 31 | GET | `/blog/article/comments/{commentId}/replies` | 否 | path | `List<ReplyDto>` | commentId,parentId,userId,nickname,avatar,webSite,replyUserId,replyNickname,replyWebSite,commentContent,likeCount,createTime | `/blog/comment/comments/{commentId}/replies`（Comment.vue:249） |
| 32 | GET | `/blog/comments/{commentId}/replies` | 否 | path | `List<ReplyDto>` | commentId,parentId,userId,nickname,avatar,webSite,replyUserId,replyNickname,replyWebSite,commentContent,likeCount,createTime | 同上（Comment.vue:264） |

## 4. 3.X 前台遗留（后端从未实现，不算 4.X 回归）

| 前台调用 | 位置 | 现状 | 处理 |
|---|---|---|---|
| `GET /api/logout` | SideNavBar.vue:176 | 3.X 后端只有 `POST /logout`，前台按 `data.flag` 判断（旧接口格式），移动端侧栏退出从未对接成功；桌面端 TopNavBar 用的是 `/blogLogout` | D2 改为 `/api/blogLogout` |
| `GET /api/users/code`、`POST /api/users/email`、`PUT /api/users/password` | EmailModel.vue、ForgetModel.vue | 旧版独立博客的接口（`flag/message` 格式），3.X RuoYi 后端从未实现 | D2 下线或重做 |
| `POST /api/voice` | ChatRoom.vue:386 | 3.X 语音走 WebSocket（`WebSocketService.sendVoice`），无 HTTP `/voice` | D2 确认聊天室语音是否保留 |
| `POST /api/blog/talk/talks/{talkId}/like` | Talk.vue:140、TalkInfo.vue:117 | 3.X 后端无说说点赞接口 | 新功能，D2 评估 |
| `upload-url="/api/system/user/profile/userAvatar"` | User.vue:20 | 3.X 只有 `POST /system/user/profile/avatar`（字段 `avatarfile`、需登录态、返回 `{imgUrl}`），路径/字段/响应都对不上，3.X 即不可用 | D2 评估是否接到 `/resource/oss/upload` |
| 评论点赞 `POST /blog/comment/comments/{id}/like` | Comment.vue:365 | 3.X/4.X 均需登录态，前台无 token 会 401 | 保持一致，D2 记录 |

## 5. 与 3.X 的行为差异

- `/blogRegister/code` 验证码有效期从实际 0.9 秒修正为 15 分钟。
- `/blogRegister` 受 `sys.account.registerUser` 开关控制（默认开启）。
- `/blogLogin` 的 `avatar` 由 OSS ID 解析为 URL；无头像时返回 `BlogConstant.DEFAULT_AVATAR`。
- `/system/social/blog/callback` 在社交记录已绑定用户时返回真实 `userId`，其余情况与 3.X 相同（取三方平台资料）。
- `/system/user/info` 不再落库 `intro`/`webSite`。
