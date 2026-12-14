package top.fzshuai.blog.domain;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import lombok.EqualsAndHashCode;

import top.fzshuai.common.mybatis.core.domain.BaseEntity;

/**
 * 说说对象 blog_talk
 *
 * @author fzshuai
 * @date 2023-05-03
 */
@Data
@EqualsAndHashCode(callSuper = true)
@TableName("blog_talk")
public class Talk extends BaseEntity {

    private static final long serialVersionUID=1L;

    /**
     * 主键
     */
    @TableId(value = "talk_id", type = IdType.ASSIGN_ID)
    private Long talkId;
    /**
     * 用户id
     */
    private Long userId;
    /**
     * 说说内容
     */
    private String content;
    /**
     * 图片
     */
    private String images;
    /**
     * 是否置顶
     */
    private Integer isTop;
    /**
     * 状态 1.公开 2.私密
     */
    private Integer status;


    /**
     * 删除标志（0代表存在 1代表删除）
     */
    @TableLogic
    private String delFlag;
}
