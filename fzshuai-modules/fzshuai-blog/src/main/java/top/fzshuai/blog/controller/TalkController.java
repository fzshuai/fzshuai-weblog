package top.fzshuai.blog.controller;

import cn.dev33.satoken.annotation.SaCheckPermission;
import cn.dev33.satoken.annotation.SaIgnore;
import top.fzshuai.blog.domain.bo.TalkBo;
import top.fzshuai.blog.domain.dto.TalkDto;
import top.fzshuai.blog.domain.vo.PageResultVo;
import top.fzshuai.blog.domain.vo.TalkVo;
import top.fzshuai.blog.service.ITalkService;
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
 * 说说
 *
 * @author fzshuai
 * @date 2023-05-03
 */
@Validated
@RequiredArgsConstructor
@RestController
@RequestMapping("/blog/talk")
public class TalkController extends BaseController {

    private final ITalkService talkService;

    /**
     * 查看博客首页说说
     */
    @SaIgnore
    @GetMapping("/home/talks")
    public R<List<String>> listHomeTalks() {
        return R.ok(talkService.queryTalkHomeList());
    }

    /**
     * 博客前端查看说说列表
     */
    @SaIgnore
    @GetMapping("/talks")
    public R<PageResultVo<TalkDto>> listTalks() {
        return R.ok(talkService.queryTalkPageList());
    }

    /**
     * 查询说说列表
     */
    @SaCheckPermission("blog:talk:list")
    @GetMapping("/list")
    public R<PageResult<TalkVo>> list(TalkBo bo, PageQuery pageQuery) {
        return R.ok(talkService.queryTalkPageList(bo, pageQuery));
    }

    /**
     * 导出说说列表
     */
    @SaCheckPermission("blog:talk:export")
    @Log(title = "说说", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(TalkBo bo, HttpServletResponse response) {
        List<TalkVo> list = talkService.queryTalkList(bo);
        ExcelBuilder.of(list, TalkVo.class).sheetName("说说").toResponse(response);
    }

    /**
     * 获取说说详细信息
     *
     * @param talkId 主键
     */
    @SaIgnore
    @SaCheckPermission("blog:talk:query")
    @GetMapping("/{talkId}")
    public R<TalkVo> getInfo(@NotNull(message = "主键不能为空")
                             @PathVariable Long talkId) {
        return R.ok(talkService.queryTalkById(talkId));
    }

    /**
     * 新增说说
     */
    @SaCheckPermission("blog:talk:add")
    @Log(title = "说说", businessType = BusinessType.INSERT)
    @RepeatSubmit()
    @PostMapping()
    public R<Void> add(@Validated(AddGroup.class) @RequestBody TalkBo bo) {
        return toAjax(talkService.insertByBo(bo));
    }

    /**
     * 修改说说
     */
    @SaCheckPermission("blog:talk:edit")
    @Log(title = "说说", businessType = BusinessType.UPDATE)
    @RepeatSubmit()
    @PutMapping()
    public R<Void> edit(@Validated(EditGroup.class) @RequestBody TalkBo bo) {
        return toAjax(talkService.updateByBo(bo));
    }

    /**
     * 删除说说
     *
     * @param talkIds 主键串
     */
    @SaCheckPermission("blog:talk:remove")
    @Log(title = "说说", businessType = BusinessType.DELETE)
    @DeleteMapping("/{talkIds}")
    public R<Void> remove(@NotEmpty(message = "主键不能为空")
                          @PathVariable Long[] talkIds) {
        return toAjax(talkService.deleteWithValidByIds(Arrays.asList(talkIds), true));
    }

}
