package top.fzshuai.blog.domain.dto;

import top.fzshuai.blog.domain.ChatRecord;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

/**
 * 聊天记录
 *
 * @author fzshuai
 * @since 2023/5/3
 */
@Data
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class ChatRecordDto {

    /**
     * 聊天记录
     */
    private List<ChatRecord> chatRecordList;

    /**
     * ip地址
     */
    private String ipAddress;

    /**
     * ip来源
     */
    private String ipSource;

}
