package top.fzshuai.blog.domain.vo;

import io.github.linpeilie.annotations.AutoMapper;
import top.fzshuai.blog.domain.UniqueView;


import org.apache.fesod.sheet.annotation.ExcelIgnoreUnannotated;
import org.apache.fesod.sheet.annotation.ExcelProperty;
import lombok.Data;

import java.io.Serializable;


/**
 * 访问量视图对象 blog_unique_view
 *
 * @author fzshuai
 * @date 2023-05-03
 */
@Data
@ExcelIgnoreUnannotated
@AutoMapper(target = UniqueView.class)
public class UniqueViewVo implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 主键
     */
    @ExcelProperty(value = "主键")
    private Long uniqueViewId;

    /**
     * 访问量
     */
    @ExcelProperty(value = "访问量")
    private Integer viewsCount;

}
