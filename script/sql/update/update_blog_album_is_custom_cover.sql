-- ============================================================
-- blog_album 新增 is_custom_cover（是否自定义封面）升级脚本（MySQL）
-- 背景：未上传自定义封面时，后台会把默认图片路径写入 album_cover；
--       相册封面存的是 URL（不是 OSS ID），不走 OSS 翻译，
--       前台改用 albumCoverUrl（仅自定义封面返回 URL），非自定义封面由默认封面兜底
-- 方案：用 is_custom_cover 标记 album_cover 是否为用户上传的封面，为 0 时
--       albumCoverUrl / photoAlbumCoverUrl 返回 null，由前台统一使用默认封面兜底（$img(..., 'cover')）
-- 注意：本脚本只新增列并回填标记，不修改、不清理历史 album_cover 的值
-- 只给存量库执行；全新建库直接用 script/sql/fzshuai_blog.sql，无需本脚本
-- ============================================================

-- 1. 新增是否自定义封面标记，默认 0（使用默认封面）
ALTER TABLE `blog_album`
    ADD COLUMN `is_custom_cover` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否自定义封面 0否 1是（1时 album_cover 为用户上传的URL）' AFTER `album_cover`;

-- 2. 回填：相册封面存的是完整 URL，无法用正则区分“默认图片路径”与“用户上传的 URL”，
--    因此存量非空封面一律标记为自定义，保持现有展示不变；后续在后台保存时由后台按“是否真的上传”准确标记
UPDATE `blog_album`
SET `is_custom_cover` = 1
WHERE `album_cover` IS NOT NULL AND `album_cover` <> '';