package top.fzshuai.blog.constant;

import java.time.Duration;

/**
 * 博客模块常量
 *
 * @author fzshuai
 */
public interface BlogConstant {

    /** 默认分类/标签名 */
    String DEFAULTCATORTAG = "默认";

    /** 网站配置缓存 key */
    String WEBSITE_CONFIG = "websiteConfig";

    /** 默认网站配置 id */
    Long DEFAULT_CONFIG_ID = 1L;

    /** 关于页面缓存 key */
    String ABOUT = "about";

    /** 博客访问量缓存 key */
    String BLOG_VIEWS_COUNT = "blogViewsCount";

    /** 独立访客缓存 key */
    String UNIQUE_VISITOR = "uniqueVisitor";

    /** 访客地域缓存 key */
    String VISITOR_AREA = "visitorArea";

    /** 搜索高亮前缀 */
    String PRE_TAG = "<span class=\"highlight\">";

    /** 搜索高亮后缀 */
    String POST_TAG = "</span>";

    /** 省级后缀 */
    String PROVINCE = "省";

    /** 市级后缀 */
    String CITY = "市";

    /** 未知地域 */
    String UNKNOWN = "未知";

    /** 文章点赞用户缓存 key 前缀 */
    String ARTICLE_USER_LIKE = "articleUserLike";

    /** 文章点赞数缓存 key */
    String ARTICLE_LIKE_COUNT = "articleLikeCount";

    /** 文章浏览量缓存 key */
    String ARTICLE_VIEWS_COUNT = "articleViewsCount";

    /** 评论点赞用户缓存 key 前缀 */
    String COMMENT_USER_LIKE = "commentUserLike";

    /** 评论点赞数缓存 key */
    String COMMENT_LIKE_COUNT = "commentLikeCount";

    /** 说说点赞数缓存 key */
    String TALK_LIKE_COUNT = "talkLikeCount";

    /** 逻辑真 */
    Integer TRUE = 1;

    /** 是 */
    Integer YES = 1;

    /** 否 */
    Integer NO = 0;

    /** 评论已审核状态 */
    Integer STATE = 1;

    /** 逻辑未删除标记 */
    Boolean FALSE = false;

    /** 前台注册验证码缓存 key 前缀 */
    String USER_CODE_KEY = "code:";

    /** 前台注册验证码有效期 */
    Duration CODE_EXPIRE_TIME = Duration.ofMinutes(15);

    /** 前台用户默认头像 */
    String DEFAULT_AVATAR = "https://gitee.com/fu-zhanshuai/markdown_image/raw/master/imgs/202308201831628.jpg";

    /** 文章/页面封面翻译条件：仅用户自定义上传（OSS ID）的封面才翻译为 URL，默认封面由前端兜底 */
    String CUSTOM_COVER_CONDITION = "isCustomCover == 1";

}
