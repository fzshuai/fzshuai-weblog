package top.fzshuai.blog.domain.bo;

import io.github.linpeilie.annotations.AutoMapper;
import top.fzshuai.blog.domain.UniqueView;
import java.io.Serializable;
import java.io.Serial;


import top.fzshuai.common.core.validate.AddGroup;
import top.fzshuai.common.core.validate.EditGroup;
import lombok.Data;

import jakarta.validation.constraints.*;


/**
 * 访问量业务对象 blog_unique_view
 *
 * @author fzshuai
 * @date 2023-05-03
 */
@Data
@AutoMapper(target = UniqueView.class, reverseConvertGenerate = false)
public class UniqueViewBo implements Serializable {

    @Serial
    private static final long serialVersionUID = 1L;


    /**
     * 主键
     */
    @NotNull(message = "主键不能为空", groups = {EditGroup.class})
    private Long uniqueViewId;

    /**
     * 访问量
     */
    @NotNull(message = "访问量不能为空", groups = {AddGroup.class, EditGroup.class})
    private Integer viewsCount;

}
