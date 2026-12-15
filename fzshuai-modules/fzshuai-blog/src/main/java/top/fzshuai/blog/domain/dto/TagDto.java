package top.fzshuai.blog.domain.dto;

import io.github.linpeilie.annotations.AutoMapper;
import top.fzshuai.blog.domain.Tag;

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
@AutoMapper(target = Tag.class)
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
