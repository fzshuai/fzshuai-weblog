package top.fzshuai.blog.domain.bo;

import io.github.linpeilie.annotations.AutoMapper;
import top.fzshuai.blog.domain.Tag;
import java.io.Serializable;
import java.io.Serial;


import top.fzshuai.common.core.validate.AddGroup;
import top.fzshuai.common.core.validate.EditGroup;
import lombok.Data;

import jakarta.validation.constraints.*;


/**
 * 文章标签业务对象 blog_tag
 *
 * @author fzshuai
 * @date 2023-05-03
 */
@Data
@AutoMapper(target = Tag.class, reverseConvertGenerate = false)
public class TagBo implements Serializable {

    @Serial
    private static final long serialVersionUID = 1L;


    /**
     * 主键
     */
    @NotNull(message = "主键不能为空", groups = {EditGroup.class})
    private Long tagId;

    /**
     * 标签名
     */
    @NotBlank(message = "标签名不能为空", groups = {AddGroup.class, EditGroup.class})
    private String tagName;

}
