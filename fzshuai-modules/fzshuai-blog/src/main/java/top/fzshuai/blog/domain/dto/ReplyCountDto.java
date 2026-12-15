package top.fzshuai.blog.domain.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;


/**
 * 回复数量
 *
 * @author fzshuai
 * @since 2023/5/3
 */
@Data
@Builder
@AllArgsConstructor
@NoArgsConstructor
public class ReplyCountDto {

    /**
     * 评论id
     */
    private Long commentId;

    /**
     * 回复数量
     */
    private Integer replyCount;

}
