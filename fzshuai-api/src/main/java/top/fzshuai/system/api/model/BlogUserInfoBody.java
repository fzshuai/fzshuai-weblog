package top.fzshuai.system.api.model;

import jakarta.validation.constraints.NotBlank;
import lombok.Data;

/**
 * 前台用户资料入参
 *
 * @author fzshuai
 * @since 2026/12/17
 */
@Data
public class BlogUserInfoBody {

    /**
     * 用户 id
     */
    private Long userId;

    /**
     * 昵称
     */
    @NotBlank(message = "昵称不能为空")
    private String nickname;

    /**
     * 个人简介（4.X 基线 sys_user 无此列，仅接收不落库）
     */
    private String intro;

    /**
     * 个人网站（同上）
     */
    private String webSite;

}
