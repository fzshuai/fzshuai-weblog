package top.fzshuai.blog.service;

import top.fzshuai.blog.domain.vo.WebsiteConfigVo;

/**
 * 网站配置Service接口
 *
 * @author fzshuai
 * @since 2023/5/3
 */
public interface IWebsiteConfigService {

    /**
     * 前端获取网站配置
     *
     * @return 网站配置
     */
    WebsiteConfigVo queryWebsiteConfig();

    /**
     * 后台获取网站配置
     *
     * @return 网站配置
     */
    WebsiteConfigVo queryAdminWebsiteConfig();

    /**
     * 保存或更新网站配置
     *
     * @param websiteConfigVo 网站配置
     */
    void updateWebsiteConfig(WebsiteConfigVo websiteConfigVo);

}
