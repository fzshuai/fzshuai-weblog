package top.fzshuai.blog.domain.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * 文章统计
 *
 * @author fzshuai
 * @since 2023/5/3
 */
@Data
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class ArticleStatisticsDto {

    /**
     * 日期
     */
    private String date;

    /**
     * 数量
     */
    private Integer count;

}
