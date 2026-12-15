package top.fzshuai.blog.mapper;

import top.fzshuai.blog.domain.Tag;
import top.fzshuai.blog.domain.vo.TagVo;
import top.fzshuai.common.mybatis.core.mapper.BaseMapperPlus;

/**
 * 文章标签Mapper接口
 *
 * @author fzshuai
 * @since 2023/5/3
 */
public interface TagMapper extends BaseMapperPlus<Tag, TagVo> {

    /**
     * 根据id查询标签名称
     *
     * @param tagId 标签id
     * @return 标签名称
     */
    String selectTagNameById(Long tagId);

}
