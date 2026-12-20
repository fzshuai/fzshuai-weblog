package top.fzshuai.blog.domain.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;
import java.util.List;


/**
 * 文章
 *
 * @author fzshuai
 * @since 2023/5/3
 */
@Data
@Builder
@AllArgsConstructor
@NoArgsConstructor
public class ArticleDetailDto {

    /**
     * id
     */
    private Long articleId;

    /**
     * 文章缩略图
     */
    private String articleCover;

    /**
     * 是否自定义封面 0否 1是（透传给 ArticleDetailVo 作为翻译条件）
     */
    private Integer isCustomCover;

    /**
     * 标题
     */
    private String articleTitle;

    /**
     * 内容
     */
    private String articleContent;

    /**
     * 点赞量
     */
    private Integer likeCount;

    /**
     * 浏览量
     */
    private Integer viewsCount;

    /**
     * 文章类型
     */
    private Integer type;

    /**
     * 原文链接
     */
    private String originalUrl;

    /**
     * 发表时间
     */
    private LocalDateTime createTime;

    /**
     * 更新时间
     */
    private LocalDateTime updateTime;

    /**
     * 文章分类id
     */
    private Long categoryId;

    /**
     * 文章分类名
     */
    private String categoryName;

    /**
     * 文章标签
     */
    private List<TagDto> tagDtoList;

    /**
     * 上一篇文章
     */
    private ArticlePaginationDto lastArticle;

    /**
     * 下一篇文章
     */
    private ArticlePaginationDto nextArticle;

    /**
     * 推荐文章列表
     */
    private List<ArticleRecommendDto> recommendArticleList;

    /**
     * 最新文章列表
     */
    private List<ArticleRecommendDto> newestArticleList;

}
