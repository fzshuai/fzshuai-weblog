package top.fzshuai.blog.domain;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import lombok.EqualsAndHashCode;

import top.fzshuai.common.mybatis.core.domain.BaseEntity;

/**
 * 访问量对象 blog_unique_view
 *
 * @author fzshuai
 * @date 2023-05-03
 */
@Data
@EqualsAndHashCode(callSuper = true)
@TableName("blog_unique_view")
public class UniqueView extends BaseEntity {

    private static final long serialVersionUID=1L;

    /**
     * 主键
     */
    @TableId(value = "unique_view_id", type = IdType.ASSIGN_ID)
    private Long uniqueViewId;
    /**
     * 访问量
     */
    private Long viewsCount;


    /**
     * 删除标志（0代表存在 1代表删除）
     */
    @TableLogic
    private String delFlag;
}
