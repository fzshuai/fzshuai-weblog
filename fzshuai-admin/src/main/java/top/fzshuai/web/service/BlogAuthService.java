package top.fzshuai.web.service;

import cn.hutool.core.bean.BeanUtil;
import cn.hutool.core.lang.Validator;
import cn.hutool.core.util.ObjectUtil;
import cn.hutool.core.util.RandomUtil;
import cn.hutool.crypto.digest.BCrypt;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import me.zhyd.oauth.model.AuthResponse;
import me.zhyd.oauth.model.AuthUser;
import me.zhyd.oauth.request.AuthRequest;
import me.zhyd.oauth.utils.AuthStateUtils;
import org.springframework.stereotype.Service;
import top.fzshuai.blog.constant.BlogConstant;
import top.fzshuai.common.core.constant.Constants;
import top.fzshuai.common.core.constant.SystemConstants;
import top.fzshuai.common.core.enums.LoginType;
import top.fzshuai.common.core.enums.UserType;
import top.fzshuai.common.core.exception.ServiceException;
import top.fzshuai.common.core.exception.base.BaseException;
import top.fzshuai.common.core.exception.user.UserException;
import top.fzshuai.common.core.utils.MessageUtils;
import top.fzshuai.common.mail.core.MailBuilder;
import top.fzshuai.common.redis.utils.RedisUtils;
import top.fzshuai.common.social.config.properties.SocialLoginConfigProperties;
import top.fzshuai.common.social.config.properties.SocialProperties;
import top.fzshuai.common.social.utils.SocialUtils;
import top.fzshuai.system.api.model.BlogLoginBody;
import top.fzshuai.system.api.model.BlogLoginUser;
import top.fzshuai.system.api.model.BlogRegisterBody;
import top.fzshuai.system.api.model.BlogSocialLoginBody;
import top.fzshuai.system.api.model.BlogUserInfoBody;
import top.fzshuai.system.domain.SysUser;
import top.fzshuai.system.domain.bo.SysSocialBo;
import top.fzshuai.system.domain.bo.SysUserBo;
import top.fzshuai.system.domain.vo.SysOssVo;
import top.fzshuai.system.domain.vo.SysSocialVo;
import top.fzshuai.system.domain.vo.SysUserVo;
import top.fzshuai.system.mapper.SysUserMapper;
import top.fzshuai.system.service.ISysConfigService;
import top.fzshuai.system.service.ISysOssService;
import top.fzshuai.system.service.ISysSocialService;
import top.fzshuai.system.service.ISysUserService;

import java.util.List;

/**
 * 前台账号：登录、注册、三方登录与资料修改
 *
 * @author fzshuai
 * @since 2026/12/17
 */
@Slf4j
@RequiredArgsConstructor
@Service
public class BlogAuthService {

    private final SysLoginService loginService;
    private final ISysUserService userService;
    private final ISysOssService ossService;
    private final ISysSocialService socialService;
    private final ISysConfigService configService;
    private final SocialProperties socialProperties;
    private final SysUserMapper userMapper;

    /**
     * 前台登录，只校验密码，不创建会话
     */
    public BlogLoginUser login(BlogLoginBody body) {
        SysUserVo user = loadUserByUsername(body.getUsername());
        loginService.checkLogin(LoginType.PASSWORD, body.getUsername(),
            () -> !BCrypt.checkpw(body.getPassword(), user.getPassword()));
        return buildLoginUser(user);
    }

    /**
     * 前台注册
     */
    public void register(BlogRegisterBody body) {
        if (!configService.selectRegisterEnabled()) {
            throw new ServiceException("当前系统没有开启注册功能！");
        }
        String code = RedisUtils.getCacheObject(BlogConstant.USER_CODE_KEY + body.getEmail());
        if (!body.getCode().equals(code)) {
            throw new BaseException("验证码错误！");
        }
        if (ObjectUtil.isNotNull(userService.selectUserByUserName(body.getUsername()))) {
            throw new BaseException("用户名已被注册！");
        }
        SysUserBo user = new SysUserBo();
        user.setUserName(body.getUsername());
        user.setNickName(body.getUsername());
        user.setPassword(BCrypt.hashpw(body.getPassword()));
        user.setUserType(UserType.SYS_USER.getUserType());
        user.setEmail(body.getEmail());
        if (!userService.registerUser(user)) {
            throw new UserException("user.register.error");
        }
        loginService.recordLoginInfo(body.getUsername(), Constants.REGISTER, MessageUtils.message("user.register.success"));
    }

    /**
     * 发送注册验证码
     */
    public void sendCode(String email) {
        if (!Validator.isEmail(email)) {
            throw new BaseException("请输入正确邮箱");
        }
        String code = RandomUtil.randomNumbers(6);
        MailBuilder.of()
            .to(email)
            .subject("验证码")
            .text("【Fzshuai-Weblog】验证码：" + code + "，15分钟内有效，用于注册账号，请勿泄露。")
            .send();
        RedisUtils.setCacheObject(BlogConstant.USER_CODE_KEY + email, code, BlogConstant.CODE_EXPIRE_TIME);
    }

    /**
     * 获取三方平台授权地址
     */
    public String socialBinding(String source) {
        SocialLoginConfigProperties config = SocialUtils.getSocialConfig(source, socialProperties);
        if (ObjectUtil.isNull(config)) {
            throw new ServiceException(source + "平台账号暂不支持");
        }
        AuthRequest authRequest = SocialUtils.getAuthRequest(source, socialProperties);
        return authRequest.authorize(AuthStateUtils.createState());
    }

    /**
     * 前台三方登录，不创建会话
     */
    public BlogLoginUser socialLogin(BlogSocialLoginBody body) {
        AuthResponse<AuthUser> response = SocialUtils.loginAuth(
            body.getSource(), body.getCode(), body.getState(), socialProperties);
        if (!response.ok()) {
            throw new ServiceException("对不起，授权信息验证不通过，请退出重试！");
        }
        AuthUser authUser = response.getData();
        String authId = authUser.getSource() + authUser.getUuid();
        List<SysSocialVo> socialList = socialService.selectByAuthId(authId);
        if (socialList.isEmpty()) {
            return buildLoginUser(saveSocialUser(authUser, authId));
        }
        SysSocialVo social = socialList.getFirst();
        if (ObjectUtil.isNotNull(social.getUserId())) {
            SysUserVo user = userService.selectUserById(social.getUserId());
            if (ObjectUtil.isNotNull(user)) {
                return buildLoginUser(user);
            }
        }
        return buildLoginUser(social);
    }

    /**
     * 前台修改昵称（4.X 基线无 intro/web_site 列，仅更新昵称）
     */
    public void updateUserInfo(BlogUserInfoBody body) {
        SysUser user = new SysUser();
        user.setUserId(body.getUserId());
        user.setNickName(body.getNickname());
        if (userMapper.updateById(user) < 1) {
            throw new ServiceException("修改用户信息失败");
        }
    }

    private SysUserVo loadUserByUsername(String username) {
        SysUserVo user = userService.selectUserByUserName(username);
        if (ObjectUtil.isNull(user)) {
            log.info("登录用户：{} 不存在.", username);
            throw new UserException("user.not.exists", username);
        }
        if (SystemConstants.DISABLE.equals(user.getStatus())) {
            log.info("登录用户：{} 已被停用.", username);
            throw new UserException("user.blocked", username);
        }
        return user;
    }

    private SysSocialVo saveSocialUser(AuthUser authUser, String authId) {
        SysSocialBo bo = BeanUtil.toBean(authUser, SysSocialBo.class);
        BeanUtil.copyProperties(authUser.getToken(), bo);
        bo.setAuthId(authId);
        bo.setOpenId(authUser.getUuid());
        bo.setUserName(authUser.getUsername());
        bo.setNickName(authUser.getNickname());
        socialService.insertByBo(bo);
        return BeanUtil.toBean(bo, SysSocialVo.class);
    }

    private BlogLoginUser buildLoginUser(SysUserVo user) {
        BlogLoginUser loginUser = new BlogLoginUser();
        loginUser.setUserId(user.getUserId());
        loginUser.setUsername(user.getUserName());
        loginUser.setNickname(user.getNickName());
        loginUser.setEmail(user.getEmail());
        loginUser.setAvatar(resolveAvatar(user.getAvatar()));
        return loginUser;
    }

    private BlogLoginUser buildLoginUser(SysSocialVo social) {
        BlogLoginUser loginUser = new BlogLoginUser();
        loginUser.setUserId(social.getUserId());
        loginUser.setUsername(social.getUserName());
        loginUser.setNickname(social.getNickName());
        loginUser.setEmail(social.getEmail());
        loginUser.setAvatar(ObjectUtil.defaultIfNull(social.getAvatar(), BlogConstant.DEFAULT_AVATAR));
        return loginUser;
    }

    private String resolveAvatar(Long ossId) {
        if (ObjectUtil.isNull(ossId)) {
            return BlogConstant.DEFAULT_AVATAR;
        }
        SysOssVo oss = ossService.getById(ossId);
        return ObjectUtil.isNull(oss) ? BlogConstant.DEFAULT_AVATAR : oss.getUrl();
    }

}
