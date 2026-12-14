package top.fzshuai.blog.domain.bo;

import io.github.linpeilie.annotations.AutoMapper;
import top.fzshuai.blog.domain.WebsiteConfig;
import java.io.Serializable;
import java.io.Serial;


import top.fzshuai.common.core.validate.AddGroup;
import top.fzshuai.common.core.validate.EditGroup;
import lombok.Data;

import jakarta.validation.constraints.*;


/**
 * 网站配置业务对象 blog_website_config
 *
 * @author fzshuai
 * @date 2023-05-03
 */
@Data
@AutoMapper(target = WebsiteConfig.class, reverseConvertGenerate = false)
public class WebsiteConfigBo implements Serializable {

    @Serial
    private static final long serialVersionUID = 1L;


    /**
     * 主键
     */
    @NotNull(message = "主键不能为空", groups = {EditGroup.class})
    private Long websiteConfigId;

    /**
     * 配置信息
     */
    @NotBlank(message = "配置信息不能为空", groups = {AddGroup.class, EditGroup.class})
    private String config;

}
