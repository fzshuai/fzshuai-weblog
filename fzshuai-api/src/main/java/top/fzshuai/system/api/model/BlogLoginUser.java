package top.fzshuai.system.api.model;

import lombok.Data;

import java.io.Serial;
import java.io.Serializable;

/**
 * 前台登录用户身份
 *
 * @author fzshuai
 * @since 2026/12/17
 */
@Data
public class BlogLoginUser implements Serializable {

    @Serial
    private static final long serialVersionUID = 1L;

    /**
     * 用户 id
     */
    private Long userId;

    /**
     * 用户头像
     */
    private String avatar;

    /**
     * 用户邮箱
     */
    private String email;

    /**
     * 用户昵称
     */
    private String nickname;

    /**
     * 用户名
     */
    private String username;

}
