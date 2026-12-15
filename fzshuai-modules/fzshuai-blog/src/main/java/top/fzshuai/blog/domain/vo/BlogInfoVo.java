package top.fzshuai.blog.domain.vo;

import lombok.Data;

import java.io.Serializable;

/**
 * 博客信息
 *
 * @author fzshuai
 * @since 2023/5/3
 */
@Data
public class BlogInfoVo implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 关于我内容
     */
    private String aboutContent;

}
