package top.fzshuai.blog.domain.vo;

import io.github.linpeilie.annotations.AutoMapper;
import top.fzshuai.blog.constant.BlogConstant;
import top.fzshuai.blog.domain.Album;


import org.apache.fesod.sheet.annotation.ExcelIgnoreUnannotated;
import org.apache.fesod.sheet.annotation.ExcelProperty;
import lombok.Data;

import java.io.Serializable;

/**
 * 相册视图对象 blog_photo_album
 *
 * @author fzshuai
 * @since 2023/5/3
 */
@Data
@ExcelIgnoreUnannotated
@AutoMapper(target = Album.class)
public class AlbumVo implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 主键
     */
    @ExcelProperty(value = "主键")
    private Long albumId;

    /**
     * 相册名
     */
    @ExcelProperty(value = "相册名")
    private String albumName;

    /**
     * 相册描述
     */
    @ExcelProperty(value = "相册描述")
    private String albumDesc;

    /**
     * 相册封面（相册封面存的是 URL，不走 OSS 翻译；未上传自定义封面时为默认图片路径）
     */
    @ExcelProperty(value = "相册封面")
    private String albumCover;

    /**
     * 是否自定义封面 0否 1是（为 1 时 albumCover 为用户上传的 URL；为 0 时前台使用默认封面兜底）
     */
    @ExcelProperty(value = "是否自定义封面 0否 1是")
    private Integer isCustomCover;

    /**
     * 相册封面 URL：仅自定义封面返回 albumCover，非自定义封面返回 null，由前台使用默认封面兜底
     */
    public String getAlbumCoverUrl() {
        return BlogConstant.YES.equals(isCustomCover) ? albumCover : null;
    }

    /**
     * 相册内照片数量
     */
    @ExcelProperty(value = "相册照片量")
    private Integer photoCount;

    /**
     * 是否删除
     */
    // @ExcelProperty(value = "是否删除", converter = ExcelDictConvert.class)
    // @ExcelDictFormat(dictType = "sys_yes_no")
    // private Integer isDelete;

    /**
     * 状态值 1公开 2私密
     */
    @ExcelProperty(value = "状态值 1公开 2私密")
    private Integer status;

}
