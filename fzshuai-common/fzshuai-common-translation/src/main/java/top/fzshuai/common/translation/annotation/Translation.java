package top.fzshuai.common.translation.annotation;

import java.lang.annotation.*;

/**
 * 通用翻译注解
 *
 * @author Lion Li
 * @author fzshuai
 */
@Retention(RetentionPolicy.RUNTIME)
@Target({ElementType.FIELD, ElementType.METHOD})
@Documented
public @interface Translation {

    /**
     * 类型 (需与实现类上的 {@link TranslationType} 注解type对应)
     * <p>
     * 默认取当前字段的值 如果设置了 @{@link Translation#mapper()} 则取映射字段的值
     */
    String type();

    /**
     * 映射字段 (如果不为空则取此字段的值)
     */
    String mapper() default "";

    /**
     * 其他条件 例如: 字典type(sys_user_gender)
     */
    String other() default "";

    /**
     * 翻译条件 (SpEL 表达式，以当前字段所属对象为根对象求值，为 true 时才执行翻译)
     * <p>
     * 例如: {@code isCustomCover == 1} 表示只有自定义上传的封面才需要把 OSS ID 翻译为 URL
     */
    String condition() default "";

}
