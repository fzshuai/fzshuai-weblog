package top.fzshuai.system.api.model;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import lombok.Data;
import lombok.EqualsAndHashCode;

/**
 * 前台注册入参
 *
 * @author fzshuai
 * @since 2026/12/17
 */
@Data
@EqualsAndHashCode(callSuper = true)
public class BlogRegisterBody extends BlogLoginBody {

    /**
     * 邮箱
     */
    @NotBlank(message = "邮箱不能为空")
    @Email(message = "邮箱格式不正确")
    private String email;

    /**
     * 验证码
     */
    @NotBlank(message = "验证码不能为空")
    private String code;

}
