package top.fzshuai.blog.domain.bo;

import io.github.linpeilie.annotations.AutoMapper;
import top.fzshuai.blog.domain.ArticleTag;
import java.io.Serializable;
import java.io.Serial;


import top.fzshuai.common.core.validate.EditGroup;
import lombok.Data;

import jakarta.validation.constraints.*;


/**
 * 文章和文章标签关联业务对象 blog_article_tag
 *
 * @author fzshuai
 * @date 2023-05-03
 */
@Data
@AutoMapper(target = ArticleTag.class, reverseConvertGenerate = false)
public class ArticleTagBo implements Serializable {

    @Serial
    private static final long serialVersionUID = 1L;


    /**
     * 文章id
     */
    @NotNull(message = "文章id不能为空", groups = {EditGroup.class})
    private Long articleId;

    /**
     * 标签id
     */
    @NotNull(message = "标签id不能为空", groups = {EditGroup.class})
    private Long tagId;

}
