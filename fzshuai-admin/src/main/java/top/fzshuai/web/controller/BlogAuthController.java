package top.fzshuai.web.controller;

import cn.dev33.satoken.annotation.SaIgnore;
import lombok.RequiredArgsConstructor;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RestController;
import top.fzshuai.common.core.domain.R;
import top.fzshuai.system.api.model.BlogLoginBody;
import top.fzshuai.system.api.model.BlogLoginUser;
import top.fzshuai.system.api.model.BlogRegisterBody;
import top.fzshuai.system.api.model.BlogSocialLoginBody;
import top.fzshuai.system.api.model.BlogUserInfoBody;
import top.fzshuai.web.service.BlogAuthService;

/**
 * 前台账号接口，沿用 3.X 前台路径
 *
 * @author fzshuai
 * @since 2026/12/17
 */
@SaIgnore
@Validated
@RequiredArgsConstructor
@RestController
public class BlogAuthController {

    private final BlogAuthService blogAuthService;

    /**
     * 前台登录（表单 username/password）
     */
    @PostMapping("/blogLogin")
    public R<BlogLoginUser> login(BlogLoginBody body) {
        return R.ok(blogAuthService.login(body));
    }

    /**
     * 前台退出
     */
    @GetMapping("/blogLogout")
    public R<Void> logout() {
        return R.ok();
    }

    /**
     * 发送注册验证码
     */
    @GetMapping("/blogRegister/code")
    public R<Void> sendCode(String email) {
        blogAuthService.sendCode(email);
        return R.ok();
    }

    /**
     * 前台注册
     */
    @PostMapping("/blogRegister")
    public R<Void> register(@Validated @RequestBody BlogRegisterBody body) {
        blogAuthService.register(body);
        return R.ok();
    }

    /**
     * 获取三方平台授权地址
     */
    @GetMapping("/system/social/binding/{source}")
    public R<String> socialBinding(@PathVariable("source") String source) {
        return R.data(blogAuthService.socialBinding(source));
    }

    /**
     * 前台三方登录回调（source/code/state，3.X 前台路径带尾斜杠）
     */
    @PostMapping({"/system/social/blog/callback", "/system/social/blog/callback/"})
    public R<BlogLoginUser> socialCallback(@Validated @RequestBody BlogSocialLoginBody body) {
        return R.ok(blogAuthService.socialLogin(body));
    }

    /**
     * 前台修改用户资料
     */
    @PutMapping("/system/user/info")
    public R<Void> updateUserInfo(@Validated @RequestBody BlogUserInfoBody body) {
        blogAuthService.updateUserInfo(body);
        return R.ok();
    }

}
