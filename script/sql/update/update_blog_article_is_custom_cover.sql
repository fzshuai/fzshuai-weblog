-- ============================================================
-- blog_article 新增 is_custom_cover（是否自定义封面）升级脚本（MySQL）
-- 背景：未上传自定义封面时，后台会把默认图片路径写入 article_cover；
--       OSS_ID_TO_URL 翻译对非 OSS ID 取不到 URL，导致 articleCoverUrl 为空
-- 方案：用 is_custom_cover 标记 article_cover 是否为 OSS ID，为 0 时跳过翻译，
--       由前台统一使用默认封面兜底（$img(..., 'cover')）
-- 注意：本脚本只新增列并回填标记，不修改、不清理历史 article_cover 的值
-- 只给存量库执行；全新建库直接用 script/sql/fzshuai_blog.sql，无需本脚本
-- ============================================================

-- 1. 新增是否自定义封面标记，默认 0（使用默认封面）
ALTER TABLE `blog_article`
    ADD COLUMN `is_custom_cover` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否自定义封面 0否 1是（1时 article_cover 为OSS ID）' AFTER `article_cover`;

-- 2. 回填：仅当 article_cover 本身就是 OSS ID（单个或逗号分隔的多个数字）时标记为自定义封面
--    默认图片路径、空值、普通 URL 等一律保持 0，交由前台默认封面兜底
UPDATE `blog_article`
SET `is_custom_cover` = 1
WHERE `article_cover` REGEXP '^[0-9]+(,[0-9]+)*$';