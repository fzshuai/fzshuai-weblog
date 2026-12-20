package top.fzshuai.blog.domain;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import lombok.EqualsAndHashCode;

import top.fzshuai.common.mybatis.core.domain.BaseEntity;

/**
 * 页面对象 blog_page
 *
 * @author fzshuai
 * @since 2023/5/3
 */
@Data
@EqualsAndHashCode(callSuper = true)
@TableName("blog_page")
public class BlogPage extends BaseEntity {

    private static final long serialVersionUID=1L;

    /**
     * 主键
     */
    @TableId(value = "page_id", type = IdType.ASSIGN_ID)
    private Long pageId;
    /**
     * 页面名
     */
    private String pageName;
    /**
     * 页面标签
     */
    private String pageLabel;
    /**
     * 页面封面
     */
    private String pageCover;
    /**
     * 是否自定义封面 0否 1是（为 1 时 pageCover 为 OSS ID，需要翻译为 URL；为 0 时前端使用默认封面）
     */
    private Integer isCustomCover;


    /**
     * 删除标志（0代表存在 1代表删除）
     */
    @TableLogic
    private String delFlag;
}
