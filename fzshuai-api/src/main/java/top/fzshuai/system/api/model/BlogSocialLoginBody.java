package top.fzshuai.system.api.model;

import jakarta.validation.constraints.NotBlank;
import lombok.Data;

/**
 * 前台三方登录回调入参
 *
 * @author fzshuai
 * @since 2026/12/17
 */
@Data
public class BlogSocialLoginBody {

    /**
     * 第三方登录平台
     */
    @NotBlank(message = "{social.source.not.blank}")
    private String source;

    /**
     * 第三方登录 code
     */
    @NotBlank(message = "{social.code.not.blank}")
    private String code;

    /**
     * 第三方登录 state
     */
    @NotBlank(message = "{social.state.not.blank}")
    private String state;

}
