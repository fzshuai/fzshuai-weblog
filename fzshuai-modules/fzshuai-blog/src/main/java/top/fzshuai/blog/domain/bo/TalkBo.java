package top.fzshuai.blog.domain.bo;

import io.github.linpeilie.annotations.AutoMapper;
import top.fzshuai.blog.domain.Talk;
import java.io.Serializable;
import java.io.Serial;


import top.fzshuai.common.core.validate.AddGroup;
import top.fzshuai.common.core.validate.EditGroup;
import lombok.Data;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import java.util.List;

/**
 * 说说业务对象 blog_talk
 *
 * @author fzshuai
 * @date 2023-05-03
 */
@Data
@AutoMapper(target = Talk.class, reverseConvertGenerate = false)
public class TalkBo implements Serializable {

    @Serial
    private static final long serialVersionUID = 1L;


    /**
     * 主键
     */
    @NotNull(message = "主键不能为空", groups = {EditGroup.class})
    private Long talkId;

    /**
     * 用户id
     */
    private Long userId;

    /**
     * 说说内容
     */
    @NotBlank(message = "说说内容不能为空", groups = {AddGroup.class, EditGroup.class})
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
     * 图片集合
     */
    private List<String> imgList;

}
