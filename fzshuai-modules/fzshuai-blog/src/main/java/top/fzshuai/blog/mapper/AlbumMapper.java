package top.fzshuai.blog.mapper;

import top.fzshuai.blog.domain.Album;
import top.fzshuai.blog.domain.vo.AlbumVo;
import top.fzshuai.common.mybatis.core.mapper.BaseMapperPlus;
import org.apache.ibatis.annotations.Param;

/**
 * 相册Mapper接口
 *
 * @author fzshuai
 * @since 2023/5/3
 */
public interface AlbumMapper extends BaseMapperPlus<Album, AlbumVo> {

    /**
     * 查询相册内照片数量
     *
     * @param albumId 相册id
     * @return 相册内的照片数量
     */
    Integer selectPhotoCountByAlbumId(@Param("albumId") Long albumId);

}
