package top.fzshuai.blog.domain.bo;

import io.github.linpeilie.annotations.AutoMapper;
import top.fzshuai.blog.domain.Category;
import java.io.Serializable;
import java.io.Serial;


import top.fzshuai.common.core.validate.AddGroup;
import top.fzshuai.common.core.validate.EditGroup;
import lombok.Data;

import jakarta.validation.constraints.*;


/**
 * 文章分类业务对象 blog_category
 *
 * @author fzshuai
 * @date 2023-05-03
 */
@Data
@AutoMapper(target = Category.class, reverseConvertGenerate = false)
public class CategoryBo implements Serializable {

    @Serial
    private static final long serialVersionUID = 1L;


    /**
     * 主键
     */
    @NotNull(message = "主键不能为空", groups = {EditGroup.class})
    private Long categoryId;

    /**
     * 分类名
     */
    @NotBlank(message = "分类名不能为空", groups = {AddGroup.class, EditGroup.class})
    private String categoryName;

}
