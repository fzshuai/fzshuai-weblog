package top.fzshuai.blog.domain.vo;

import io.github.linpeilie.annotations.AutoMapper;
import top.fzshuai.blog.constant.BlogConstant;
import top.fzshuai.blog.domain.BlogPage;


import org.apache.fesod.sheet.annotation.ExcelIgnoreUnannotated;
import org.apache.fesod.sheet.annotation.ExcelProperty;
import top.fzshuai.common.translation.annotation.Translation;
import top.fzshuai.common.translation.constant.TransConstant;
import lombok.Data;

import java.io.Serializable;

/**
 * 页面视图对象 blog_page
 *
 * @author fzshuai
 * @since 2023/5/3
 */
@Data
@ExcelIgnoreUnannotated
@AutoMapper(target = BlogPage.class)
public class BlogPageVo implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 主键
     */
    @ExcelProperty(value = "主键")
    private Long pageId;

    /**
     * 页面名
     */
    @ExcelProperty(value = "页面名")
    private String pageName;

    /**
     * 页面标签
     */
    @ExcelProperty(value = "页面标签")
    private String pageLabel;

    /**
     * 页面封面Url对应Id
     */
    @ExcelProperty(value = "页面封面")
    private String pageCover;

    /**
     * 是否自定义封面 0否 1是（为 1 时 pageCover 为 OSS ID，需要翻译为 URL；为 0 时前端使用默认封面）
     */
    @ExcelProperty(value = "是否自定义封面 0否 1是")
    private Integer isCustomCover;

    /**
     * 页面封面Url
     */
    @Translation(type = TransConstant.OSS_ID_TO_URL, mapper = "pageCover", condition = BlogConstant.CUSTOM_COVER_CONDITION)
    private String pageCoverUrl;

}
