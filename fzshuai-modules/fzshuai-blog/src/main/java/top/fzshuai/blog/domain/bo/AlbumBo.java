package top.fzshuai.blog.domain.bo;

import io.github.linpeilie.annotations.AutoMapper;
import top.fzshuai.blog.domain.Album;
import java.io.Serializable;
import java.io.Serial;


import lombok.Data;
import top.fzshuai.common.core.validate.AddGroup;
import top.fzshuai.common.core.validate.EditGroup;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;

/**
 * 相册业务对象 blog_photo_album
 *
 * @author fzshuai
 * @since 2023/5/3
 */
@Data
@AutoMapper(target = Album.class, reverseConvertGenerate = false)
public class AlbumBo implements Serializable {

    @Serial
    private static final long serialVersionUID = 1L;


    /**
     * 主键
     */
    @NotNull(message = "主键不能为空", groups = {EditGroup.class})
    private Long albumId;

    /**
     * 相册名
     */
    @NotBlank(message = "相册名不能为空", groups = {AddGroup.class, EditGroup.class})
    private String albumName;

    /**
     * 相册描述
     */
    @NotBlank(message = "相册描述不能为空", groups = {AddGroup.class, EditGroup.class})
    private String albumDesc;

    /**
     * 相册封面（未上传自定义封面时为默认图片路径，此时 isCustomCover 应为 0）
     */
    @NotBlank(message = "相册封面不能为空", groups = {AddGroup.class, EditGroup.class})
    private String albumCover;

    /**
     * 是否自定义封面 0否 1是（albumCover 为用户上传的 URL 时传 1，否则传 0）
     */
    private Integer isCustomCover;

    /**
     * 是否删除
     */
    private Integer isDelete;

    /**
     * 状态值 1公开 2私密
     */
    @NotNull(message = "状态值 1公开 2私密不能为空", groups = {AddGroup.class, EditGroup.class})
    private Integer status;

}
