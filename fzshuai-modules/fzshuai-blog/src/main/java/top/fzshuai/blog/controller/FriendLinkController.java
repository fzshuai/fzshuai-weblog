package top.fzshuai.blog.controller;

import cn.dev33.satoken.annotation.SaCheckPermission;
import cn.dev33.satoken.annotation.SaIgnore;
import top.fzshuai.blog.domain.bo.FriendLinkBo;
import top.fzshuai.blog.domain.vo.FriendLinkVo;
import top.fzshuai.blog.service.IFriendLinkService;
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
 * 友人链接
 *
 * @author fzshuai
 * @date 2023-05-03
 */
@Validated
@RequiredArgsConstructor
@RestController
@RequestMapping("/blog/friendLink")
public class FriendLinkController extends BaseController {

    private final IFriendLinkService friendLinkService;

    /**
     * 查看前台友链列表
     *
     * @return 友链列表
     */
    @SaIgnore
    @GetMapping("/links")
    public R<List<FriendLinkVo>> listFriendLinks() {
        return R.ok(friendLinkService.queryFriendLinkList());
    }

    /**
     * 查询友人链接列表
     */
    @SaCheckPermission("blog:friendLink:list")
    @GetMapping("/list")
    public R<PageResult<FriendLinkVo>> list(FriendLinkBo bo, PageQuery pageQuery) {
        return R.ok(friendLinkService.queryFriendLinkPageList(bo, pageQuery));
    }

    /**
     * 导出友人链接列表
     */
    @SaCheckPermission("blog:friendLink:export")
    @Log(title = "友人链接", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(FriendLinkBo bo, HttpServletResponse response) {
        List<FriendLinkVo> list = friendLinkService.queryFriendLinkList(bo);
        ExcelBuilder.of(list, FriendLinkVo.class).sheetName("友人链接").toResponse(response);
    }

    /**
     * 获取友人链接详细信息
     *
     * @param friendLinkId 主键
     */
    @SaCheckPermission("blog:friendLink:query")
    @GetMapping("/{friendLinkId}")
    public R<FriendLinkVo> getInfo(@NotNull(message = "主键不能为空")
                                   @PathVariable Long friendLinkId) {
        return R.ok(friendLinkService.queryFriendLinkById(friendLinkId));
    }

    /**
     * 新增友人链接
     */
    @SaCheckPermission("blog:friendLink:add")
    @Log(title = "友人链接", businessType = BusinessType.INSERT)
    @RepeatSubmit()
    @PostMapping()
    public R<Void> add(@Validated(AddGroup.class) @RequestBody FriendLinkBo bo) {
        return toAjax(friendLinkService.insertByBo(bo));
    }

    /**
     * 修改友人链接
     */
    @SaCheckPermission("blog:friendLink:edit")
    @Log(title = "友人链接", businessType = BusinessType.UPDATE)
    @RepeatSubmit()
    @PutMapping()
    public R<Void> edit(@Validated(EditGroup.class) @RequestBody FriendLinkBo bo) {
        return toAjax(friendLinkService.updateByBo(bo));
    }

    /**
     * 删除友人链接
     *
     * @param friendLinkIds 主键串
     */
    @SaCheckPermission("blog:friendLink:remove")
    @Log(title = "友人链接", businessType = BusinessType.DELETE)
    @DeleteMapping("/{friendLinkIds}")
    public R<Void> remove(@NotEmpty(message = "主键不能为空")
                          @PathVariable Long[] friendLinkIds) {
        return toAjax(friendLinkService.deleteWithValidByIds(Arrays.asList(friendLinkIds), true));
    }

}
