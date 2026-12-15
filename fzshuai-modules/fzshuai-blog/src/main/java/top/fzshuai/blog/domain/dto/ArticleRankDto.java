package top.fzshuai.blog.domain.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * 文章排行
 *
 * @author fzshuai
 * @since 2023/5/3
 */
@Data
@Builder
@AllArgsConstructor
@NoArgsConstructor
public class ArticleRankDto {

    /**
     * 标题
     */
    private String articleTitle;

    /**
     * 浏览量
     */
    private Integer viewsCount;

}
