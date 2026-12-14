package top.fzshuai.blog.domain.vo;

import io.github.linpeilie.annotations.AutoMapper;
import top.fzshuai.blog.domain.Tag;


import org.apache.fesod.sheet.annotation.ExcelIgnoreUnannotated;
import org.apache.fesod.sheet.annotation.ExcelProperty;
import lombok.Data;

import java.io.Serializable;


/**
 * 文章标签视图对象 blog_tag
 *
 * @author fzshuai
 * @date 2023-05-03
 */
@Data
@ExcelIgnoreUnannotated
@AutoMapper(target = Tag.class)
public class TagVo implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 主键
     */
    @ExcelProperty(value = "主键")
    private Long tagId;

    /**
     * 标签名
     */
    @ExcelProperty(value = "标签名")
    private String tagName;

}
