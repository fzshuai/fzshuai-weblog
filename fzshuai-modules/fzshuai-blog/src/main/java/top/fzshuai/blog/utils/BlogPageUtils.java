package top.fzshuai.blog.utils;

import top.fzshuai.common.core.utils.ServletUtils;

/**
 * 博客前台分页工具（从请求参数读取 current / size）
 *
 * @author fzshuai
 */
public class BlogPageUtils {

    private static final int DEFAULT_CURRENT = 1;
    private static final int DEFAULT_SIZE = 10;

    public static Long getCurrent() {
        return ServletUtils.getParameterToInt("current", DEFAULT_CURRENT).longValue();
    }

    public static Long getSize() {
        return ServletUtils.getParameterToInt("size", DEFAULT_SIZE).longValue();
    }

    public static Long getLimitCurrent() {
        return (getCurrent() - 1) * getSize();
    }

}