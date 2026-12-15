package top.fzshuai.blog.domain.vo;

import top.fzshuai.blog.domain.dto.ArticlePreviewDto;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.io.Serializable;
import java.util.List;

/**
 * 文章预览列表
 *
 * @author fzshuai
 * @since 2023/5/3
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ArticlePreviewListVo implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 文章列表
     */
    private List<ArticlePreviewDto> articlePreviewDtoList;

    /**
     * 条件名
     */
    private String name;

}
