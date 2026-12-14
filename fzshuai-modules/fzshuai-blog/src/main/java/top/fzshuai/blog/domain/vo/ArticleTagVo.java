package top.fzshuai.blog.domain.vo;

import io.github.linpeilie.annotations.AutoMapper;
import top.fzshuai.blog.domain.ArticleTag;


import org.apache.fesod.sheet.annotation.ExcelIgnoreUnannotated;
import org.apache.fesod.sheet.annotation.ExcelProperty;
import lombok.Data;

import java.io.Serializable;

/**
 * 文章和文章标签关联视图对象 blog_article_tag
 *
 * @author fzshuai
 * @date 2023-05-03
 */
@Data
@ExcelIgnoreUnannotated
@AutoMapper(target = ArticleTag.class)
public class ArticleTagVo implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 文章id
     */
    @ExcelProperty(value = "文章id")
    private Long articleId;

    /**
     * 标签id
     */
    @ExcelProperty(value = "标签id")
    private Long tagId;

}
