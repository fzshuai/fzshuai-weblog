package top.fzshuai.blog.domain.bo;

import io.github.linpeilie.annotations.AutoMapper;
import top.fzshuai.blog.domain.BlogPage;
import java.io.Serializable;
import java.io.Serial;


import lombok.Data;
import top.fzshuai.common.core.validate.AddGroup;
import top.fzshuai.common.core.validate.EditGroup;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;

/**
 * 页面业务对象 blog_page
 *
 * @author fzshuai
 * @since 2023/5/3
 */
@Data
@AutoMapper(target = BlogPage.class, reverseConvertGenerate = false)
public class BlogPageBo implements Serializable {

    @Serial
    private static final long serialVersionUID = 1L;


    /**
     * 主键
     */
    @NotNull(message = "主键不能为空", groups = {EditGroup.class})
    private Long pageId;

    /**
     * 页面名
     */
    @NotBlank(message = "页面名不能为空", groups = {AddGroup.class, EditGroup.class})
    private String pageName;

    /**
     * 页面标签
     */
    @NotBlank(message = "页面标签不能为空", groups = {AddGroup.class, EditGroup.class})
    private String pageLabel;

    /**
     * 页面封面（未上传自定义封面时为默认图片路径，此时 isCustomCover 应为 0）
     */
    @NotBlank(message = "页面封面不能为空", groups = { AddGroup.class, EditGroup.class })
    private String pageCover;


    /**
     * 是否自定义封面 0否 1是（pageCover 为 OSS ID 时传 1，否则传 0）
     */
    private Integer isCustomCover;

}
