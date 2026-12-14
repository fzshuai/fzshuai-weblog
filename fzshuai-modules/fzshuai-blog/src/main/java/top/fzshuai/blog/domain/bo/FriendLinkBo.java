package top.fzshuai.blog.domain.bo;

import io.github.linpeilie.annotations.AutoMapper;
import top.fzshuai.blog.domain.FriendLink;
import java.io.Serializable;
import java.io.Serial;


import top.fzshuai.common.core.validate.AddGroup;
import top.fzshuai.common.core.validate.EditGroup;
import lombok.Data;

import jakarta.validation.constraints.*;


/**
 * 友人链接业务对象 blog_friend_link
 *
 * @author fzshuai
 * @date 2023-05-03
 */
@Data
@AutoMapper(target = FriendLink.class, reverseConvertGenerate = false)
public class FriendLinkBo implements Serializable {

    @Serial
    private static final long serialVersionUID = 1L;


    /**
     * 主键
     */
    @NotNull(message = "主键不能为空", groups = {EditGroup.class})
    private Long friendLinkId;

    /**
     * 链接名
     */
    @NotBlank(message = "链接名不能为空", groups = {AddGroup.class, EditGroup.class})
    private String linkName;

    /**
     * 链接头像
     */
    @NotBlank(message = "链接头像不能为空", groups = {AddGroup.class, EditGroup.class})
    private String linkAvatar;

    /**
     * 链接地址
     */
    @NotBlank(message = "链接地址不能为空", groups = {AddGroup.class, EditGroup.class})
    private String linkAddress;

    /**
     * 链接介绍
     */
    @NotBlank(message = "链接介绍不能为空", groups = {AddGroup.class, EditGroup.class})
    private String linkIntro;

}
