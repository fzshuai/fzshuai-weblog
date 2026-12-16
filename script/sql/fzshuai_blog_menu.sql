-- ----------------------------
-- 博客管理菜单与按钮权限
-- 适用版本：RuoYi-Vue-Plus 6.1.0 / Fzshuai-Weblog 4.X
-- menu_id 使用 2000-2999 段，避开官方菜单雪花 ID
-- 附带博客字典 article_type / article_status，以及隐藏菜单「发布文章」（/blog/publish）
-- 脚本可重复执行：先清理本段菜单及角色关联，再重新插入
-- ----------------------------

delete from sys_role_menu where menu_id between 2000 and 2999;
delete from sys_menu where menu_id between 2000 and 2999;
delete from sys_dict_data where dict_type in ('article_type', 'article_status');
delete from sys_dict_type where dict_type in ('article_type', 'article_status');

insert into sys_menu values(2000, '博客管理', 0, 2, 'blog', null, '', 'N', 'Y', 'M', '0', '0', '', 'excel', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '博客管理目录');
insert into sys_menu values(2001, '文章管理', 2000, 1, 'article', 'blog/article/index', '', 'N', 'Y', 'C', '0', '0', 'blog:article:list', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '文章管理菜单');
insert into sys_menu values(2002, '分类管理', 2000, 2, 'category', 'blog/category/index', '', 'N', 'Y', 'C', '0', '0', 'blog:category:list', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '文章分类菜单');
insert into sys_menu values(2003, '标签管理', 2000, 3, 'tag', 'blog/tag/index', '', 'N', 'Y', 'C', '0', '0', 'blog:tag:list', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '文章标签菜单');
insert into sys_menu values(2004, '评论管理', 2000, 4, 'comment', 'blog/comment/index', '', 'N', 'Y', 'C', '0', '0', 'blog:comment:list', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '文章评论菜单');
insert into sys_menu values(2005, '留言管理', 2000, 5, 'message', 'blog/message/index', '', 'N', 'Y', 'C', '0', '0', 'blog:message:list', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '留言管理菜单');
insert into sys_menu values(2006, '说说管理', 2000, 6, 'talk', 'blog/talk/index', '', 'N', 'Y', 'C', '0', '0', 'blog:talk:list', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '说说管理菜单');
insert into sys_menu values(2007, '友人链接', 2000, 7, 'friendLink', 'blog/friendLink/index', '', 'N', 'Y', 'C', '0', '0', 'blog:friendLink:list', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '友人链接菜单');
insert into sys_menu values(2008, '相册管理', 2000, 8, 'album', 'blog/album/index', '', 'N', 'Y', 'C', '0', '0', 'blog:album:list', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '相册管理菜单');
insert into sys_menu values(2009, '照片管理', 2000, 9, 'photo', 'blog/photo/index', '', 'N', 'Y', 'C', '0', '0', 'blog:photo:list', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '照片管理菜单');
insert into sys_menu values(2010, '页面管理', 2000, 10, 'page', 'blog/page/index', '', 'N', 'Y', 'C', '0', '0', 'blog:page:list', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '页面管理菜单');
insert into sys_menu values(2011, '网站配置', 2000, 11, 'website', 'blog/websiteConfig/index', '', 'N', 'Y', 'C', '0', '0', '', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '网站配置菜单');
insert into sys_menu values(2012, '关于我', 2000, 12, 'about', 'blog/about/index', '', 'N', 'Y', 'C', '0', '0', '', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '关于我菜单');
insert into sys_menu values(2013, '文章查询', 2001, 1, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:article:query', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2014, '文章新增', 2001, 2, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:article:add', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2015, '文章修改', 2001, 3, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:article:edit', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2016, '文章删除', 2001, 4, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:article:remove', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2017, '文章导出', 2001, 5, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:article:export', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2018, '分类查询', 2002, 1, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:category:query', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2019, '分类新增', 2002, 2, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:category:add', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2020, '分类修改', 2002, 3, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:category:edit', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2021, '分类删除', 2002, 4, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:category:remove', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2022, '分类导出', 2002, 5, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:category:export', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2023, '标签查询', 2003, 1, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:tag:query', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2024, '标签新增', 2003, 2, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:tag:add', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2025, '标签修改', 2003, 3, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:tag:edit', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2026, '标签删除', 2003, 4, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:tag:remove', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2027, '标签导出', 2003, 5, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:tag:export', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2028, '评论查询', 2004, 1, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:comment:query', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2029, '评论新增', 2004, 2, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:comment:add', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2030, '评论修改', 2004, 3, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:comment:edit', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2031, '评论删除', 2004, 4, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:comment:remove', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2032, '评论导出', 2004, 5, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:comment:export', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2033, '留言查询', 2005, 1, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:message:query', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2034, '留言新增', 2005, 2, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:message:add', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2035, '留言修改', 2005, 3, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:message:edit', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2036, '留言删除', 2005, 4, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:message:remove', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2037, '留言导出', 2005, 5, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:message:export', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2038, '说说查询', 2006, 1, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:talk:query', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2039, '说说新增', 2006, 2, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:talk:add', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2040, '说说修改', 2006, 3, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:talk:edit', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2041, '说说删除', 2006, 4, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:talk:remove', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2042, '说说导出', 2006, 5, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:talk:export', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2043, '友人链接查询', 2007, 1, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:friendLink:query', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2044, '友人链接新增', 2007, 2, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:friendLink:add', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2045, '友人链接修改', 2007, 3, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:friendLink:edit', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2046, '友人链接删除', 2007, 4, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:friendLink:remove', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2047, '友人链接导出', 2007, 5, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:friendLink:export', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2048, '相册查询', 2008, 1, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:album:query', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2049, '相册新增', 2008, 2, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:album:add', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2050, '相册修改', 2008, 3, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:album:edit', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2051, '相册删除', 2008, 4, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:album:remove', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2052, '相册导出', 2008, 5, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:album:export', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2053, '照片查询', 2009, 1, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:photo:query', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2054, '照片新增', 2009, 2, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:photo:add', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2055, '照片修改', 2009, 3, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:photo:edit', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2056, '照片删除', 2009, 4, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:photo:remove', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2057, '照片导出', 2009, 5, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:photo:export', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2058, '页面查询', 2010, 1, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:page:query', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2059, '页面新增', 2010, 2, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:page:add', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2060, '页面修改', 2010, 3, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:page:edit', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2061, '页面删除', 2010, 4, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:page:remove', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');
insert into sys_menu values(2062, '页面导出', 2010, 5, '', '', '', 'N', 'Y', 'F', '0', '0', 'blog:page:export', '#', '', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '');

-- ----------------------------
-- 隐藏菜单：发布/修改文章页（由文章列表「新增」「编辑」跳转进入，不在侧边栏显示）
-- ----------------------------
insert into sys_menu values(2063, '发布文章', 2000, 13, 'publish', 'blog/article/publish/index', '', 'N', 'N', 'C', '1', '0', 'blog:article:add', '#', '/blog/article', '', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '发布/修改文章页面（隐藏菜单）');

-- ----------------------------
-- 博客字典：文章类型 / 文章状态（沿用 3.X 的字典定义）
-- ----------------------------
insert into sys_dict_type values(1761500000000000016, '文章类型', 'article_type', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '文章类型列表');
insert into sys_dict_type values(1761500000000000017, '文章状态', 'article_status', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '文章状态列表');

insert into sys_dict_data values(1761600000000000069, 1, '原创', '1', 'article_type', '', 'success', 'N', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '原创');
insert into sys_dict_data values(1761600000000000070, 2, '转载', '2', 'article_type', '', 'danger', 'N', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '转载');
insert into sys_dict_data values(1761600000000000071, 3, '翻译', '3', 'article_type', '', 'warning', 'N', 1761000000000000103, 1761100000000000001, sysdate(), null, null, '翻译');
insert into sys_dict_data values(1761600000000000072, 1, '公开', '1', 'article_status', '', 'success', 'N', 1761000000000000103, 1761100000000000001, sysdate(), null, null, null);
insert into sys_dict_data values(1761600000000000073, 2, '私密', '2', 'article_status', '', 'warning', 'N', 1761000000000000103, 1761100000000000001, sysdate(), null, null, null);
insert into sys_dict_data values(1761600000000000074, 3, '评论可见', '3', 'article_status', '', 'primary', 'N', 1761000000000000103, 1761100000000000001, sysdate(), null, null, null);

-- ----------------------------
-- 初始化完成：博客管理目录 + 12 个菜单 + 50 个按钮 + 1 个隐藏菜单 + 2 组字典
-- ----------------------------
