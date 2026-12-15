package top.fzshuai.blog.domain.dto;

import io.github.linpeilie.annotations.AutoMapper;
import top.fzshuai.blog.domain.vo.ArticleSearchVo;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.dromara.easyes.annotation.HighLight;
import org.dromara.easyes.annotation.IndexField;
import org.dromara.easyes.annotation.IndexId;
import org.dromara.easyes.annotation.IndexName;
import org.dromara.easyes.annotation.rely.FieldType;

/**
 * 搜索文章（Easy-ES 文档）
 *
 * @author fzshuai
 */
@Data
@Builder
@AllArgsConstructor
@NoArgsConstructor
@IndexName("article")
@AutoMapper(target = ArticleSearchVo.class)
public class ArticleSearchDto {

    /**
     * 文章id
     */
    @IndexId
    private Long articleId;

    /**
     * 文章标题
     */
    @HighLight(mappingField = "articleTitle", preTag = "<span class=\"highlight\">", postTag = "</span>")
    @IndexField(fieldType = FieldType.TEXT, analyzer = "ik_max_word")
    private String articleTitle;

    /**
     * 文章内容
     */
    @HighLight(mappingField = "articleContent", preTag = "<span class=\"highlight\">", postTag = "</span>", fragmentSize = 200)
    @IndexField(fieldType = FieldType.TEXT, analyzer = "ik_max_word")
    private String articleContent;

    /**
     * 是否删除
     */
    @IndexField(fieldType = FieldType.INTEGER)
    private Integer isDelete;

    /**
     * 文章状态
     */
    @IndexField(fieldType = FieldType.INTEGER)
    private Integer status;

}