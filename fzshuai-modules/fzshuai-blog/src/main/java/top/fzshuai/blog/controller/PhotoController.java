package top.fzshuai.blog.controller;

import cn.dev33.satoken.annotation.SaCheckPermission;
import cn.dev33.satoken.annotation.SaIgnore;
import top.fzshuai.blog.domain.bo.PhotoBo;
import top.fzshuai.blog.domain.dto.FrontPhotoDto;
import top.fzshuai.blog.domain.dto.PhotoDto;
import top.fzshuai.blog.domain.dto.UpdateAlbumDto;
import top.fzshuai.blog.domain.vo.PhotoVo;
import top.fzshuai.blog.service.IPhotoService;
import top.fzshuai.common.log.annotation.Log;
import top.fzshuai.common.redis.annotation.RepeatSubmit;
import top.fzshuai.common.web.core.BaseController;
import top.fzshuai.common.mybatis.core.page.PageQuery;
import top.fzshuai.common.core.domain.R;
import top.fzshuai.common.core.domain.PageResult;
import top.fzshuai.common.core.validate.AddGroup;
import top.fzshuai.common.core.validate.EditGroup;
import top.fzshuai.common.log.enums.BusinessType;
import top.fzshuai.common.excel.utils.ExcelBuilder;
import lombok.RequiredArgsConstructor;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import jakarta.servlet.http.HttpServletResponse;
import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.NotNull;
import java.util.Arrays;
import java.util.List;

/**
 * 照片
 *
 * @author fzshuai
 * @date 2023-05-03
 */
@Validated
@RequiredArgsConstructor
@RestController
@RequestMapping("/blog/photo")
public class PhotoController extends BaseController {

    private final IPhotoService photoService;

    /**
     * 前台根据相册id查看照片列表
     *
     * @param albumId 相册id
     * @return 照片列表
     */
    @SaIgnore
    @GetMapping("/albums/{albumId}/photos")
    public R<FrontPhotoDto> listPhotosByAlbumId(@PathVariable("albumId") Long albumId, PageQuery pageQuery) {
        return R.ok(photoService.queryPhotoByAlbumId(albumId, pageQuery));
    }

    /**
     * 查询照片列表
     */
    @SaCheckPermission("blog:photo:list")
    @GetMapping("/list")
    public R<PageResult<PhotoVo>> list(PhotoBo bo, PageQuery pageQuery) {
        return R.ok(photoService.queryPhotoPageList(bo, pageQuery));
    }

    /**
     * 导出照片列表
     */
    @SaCheckPermission("blog:photo:export")
    @Log(title = "照片", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(PhotoBo bo, HttpServletResponse response) {
        List<PhotoVo> list = photoService.queryPhotoList(bo);
        ExcelBuilder.of(list, PhotoVo.class).sheetName("照片").toResponse(response);
    }

    /**
     * 获取照片详细信息
     *
     * @param photoId 主键
     */
    @SaCheckPermission("blog:photo:query")
    @GetMapping("/{photoId}")
    public R<PhotoVo> getInfo(@NotNull(message = "主键不能为空")
                              @PathVariable Long photoId) {
        return R.ok(photoService.queryPhotoById(photoId));
    }

    /**
     * 新增照片
     */
    @SaCheckPermission("blog:photo:add")
    @Log(title = "照片", businessType = BusinessType.INSERT)
    @RepeatSubmit()
    @PostMapping()
    public R<Void> add(@Validated(AddGroup.class) @RequestBody PhotoDto bo) {
        return toAjax(photoService.insertByBo(bo));
    }

    /**
     * 修改照片
     */
    @SaCheckPermission("blog:photo:edit")
    @Log(title = "照片", businessType = BusinessType.UPDATE)
    @RepeatSubmit()
    @PutMapping()
    public R<Void> edit(@Validated(EditGroup.class) @RequestBody PhotoBo bo) {
        return toAjax(photoService.updateByBo(bo));
    }

    /**
     * 修改照片所属相册·
     */
    @SaCheckPermission("photo:photo:edit")
    @Log(title = "照片管理", businessType = BusinessType.UPDATE)
    @PutMapping("/album")
    public R<Void> editPhotoAlbum(@RequestBody UpdateAlbumDto updateAlbumDto) {
        return toAjax(photoService.updateByBo(updateAlbumDto));
    }

    /**
     * 删除照片
     *
     * @param photoIds 主键串
     */
    @SaCheckPermission("blog:photo:remove")
    @Log(title = "照片", businessType = BusinessType.DELETE)
    @DeleteMapping("/{photoIds}")
    public R<Void> remove(@NotEmpty(message = "主键不能为空")
                          @PathVariable Long[] photoIds) {
        return toAjax(photoService.deleteWithValidByIds(Arrays.asList(photoIds), true));
    }

}
