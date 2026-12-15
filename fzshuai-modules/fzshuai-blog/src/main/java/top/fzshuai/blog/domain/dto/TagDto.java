package top.fzshuai.blog.domain.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * 标签
 *
 * @author fzshuai
 * @since 2023/5/3
 */
@Data
@Builder
@AllArgsConstructor
@NoArgsConstructor
public class TagDto {

    /**
     * id
     */
    private Long tagId;

    /**
     * 标签名
     */
    private String tagName;

}
