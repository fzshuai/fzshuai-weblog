package top.fzshuai.blog.domain.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import top.fzshuai.blog.constant.BlogConstant;

import java.util.List;

/**
 * 前台查看查册内图片的封装类
 *
 * @author fzshuai
 * @since 2023/5/3
 */
@Data
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class FrontPhotoDto {

    /**
     * 相册封面（未上传自定义封面时为默认图片路径，此时 isCustomCover 为 0）
     */
    private String photoAlbumCover;

    /**
     * 是否自定义封面 0否 1是
     */
    private Integer isCustomCover;

    /**
     * 相册封面 URL：仅自定义封面返回 photoAlbumCover，非自定义封面返回 null，由前台使用默认封面兜底
     */
    public String getPhotoAlbumCoverUrl() {
        return BlogConstant.YES.equals(isCustomCover) ? photoAlbumCover : null;
    }

    /**
     * 相册名
     */
    private String photoAlbumName;

    /**
     * 照片列表
     */
    private List<String> photoList;

}
