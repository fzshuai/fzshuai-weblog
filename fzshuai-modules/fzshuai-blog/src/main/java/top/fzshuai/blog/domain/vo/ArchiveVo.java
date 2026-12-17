package top.fzshuai.blog.domain.vo;

import io.github.linpeilie.annotations.AutoMapper;
import top.fzshuai.blog.domain.Article;

import lombok.Data;

import java.io.Serializable;
import java.time.LocalDateTime;

/**
 * 归档文章
 *
 * @author fzshuai
 * @since 2023/5/3
 */
@Data
@AutoMapper(target = Article.class)
public class ArchiveVo implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * id
     */
    private Long articleId;

    /**
     * 标题
     */
    private String articleTitle;

    /**
     * 发表时间
     */
    private LocalDateTime createTime;

}
