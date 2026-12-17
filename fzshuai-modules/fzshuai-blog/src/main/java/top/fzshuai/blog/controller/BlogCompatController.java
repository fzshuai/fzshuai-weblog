package top.fzshuai.blog.controller;

import cn.dev33.satoken.annotation.SaIgnore;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RestController;
import top.fzshuai.blog.domain.dto.FrontPhotoDto;
import top.fzshuai.blog.domain.dto.ReplyDto;
import top.fzshuai.blog.domain.vo.AlbumVo;
import top.fzshuai.blog.domain.vo.ArchiveVo;
import top.fzshuai.blog.domain.vo.PageResultVo;
import top.fzshuai.blog.service.IAlbumService;
import top.fzshuai.blog.service.IArticleService;
import top.fzshuai.blog.service.ICommentService;
import top.fzshuai.blog.service.IPhotoService;
import top.fzshuai.common.core.domain.R;
import top.fzshuai.common.mybatis.core.page.PageQuery;

import java.util.List;

/**
 * 3.X 前台遗留路径兼容
 *
 * @author fzshuai
 * @since 2026/12/17
 */
@RequiredArgsConstructor
@RestController
public class BlogCompatController {

    private final IArticleService articleService;
    private final IAlbumService albumService;
    private final IPhotoService photoService;
    private final ICommentService commentService;

    /**
     * 文章归档（原路径 /articles/archives）
     */
    @SaIgnore
    @GetMapping("/articles/archives")
    public R<PageResultVo<ArchiveVo>> listArchives() {
        return R.ok(articleService.queryArticleArchiveList());
    }

    /**
     * 相册列表（原路径 /blog/photos/albums）
     */
    @SaIgnore
    @GetMapping("/blog/photos/albums")
    public R<List<AlbumVo>> listPhotoAlbums() {
        return R.ok(albumService.queryAlbumList());
    }

    /**
     * 相册照片（原路径 /blog/albums/{albumId}/photos）
     */
    @SaIgnore
    @GetMapping("/blog/albums/{albumId}/photos")
    public R<FrontPhotoDto> listPhotos(@PathVariable("albumId") Long albumId, PageQuery pageQuery) {
        return R.ok(photoService.queryPhotoByAlbumId(albumId, pageQuery));
    }

    /**
     * 评论回复（原路径 /blog/article/comments/{commentId}/replies、/blog/comments/{commentId}/replies）
     */
    @SaIgnore
    @GetMapping({"/blog/article/comments/{commentId}/replies", "/blog/comments/{commentId}/replies"})
    public R<List<ReplyDto>> listReplies(@PathVariable("commentId") Long commentId) {
        return R.ok(commentService.queryReplieListByCommentId(commentId));
    }

}
