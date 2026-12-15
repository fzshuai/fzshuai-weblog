package top.fzshuai.blog.domain.vo;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.io.Serializable;
import java.util.List;

/**
 * 分页对象
 *
 * @author fzshuai
 * @since 2023/5/3
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class PageResultVo<T> implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 分页列表
     */
    private List<T> recordList;

    /**
     * 总数
     */
    private Integer count;

}
