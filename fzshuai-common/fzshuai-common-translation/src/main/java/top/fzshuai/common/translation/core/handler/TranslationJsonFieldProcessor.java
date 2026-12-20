package top.fzshuai.common.translation.core.handler;

import cn.hutool.core.util.ObjectUtil;
import lombok.extern.slf4j.Slf4j;
import top.fzshuai.common.core.utils.StringUtils;
import top.fzshuai.common.core.utils.reflect.ReflectUtils;
import top.fzshuai.common.json.enhance.JsonEnhancementContext;
import top.fzshuai.common.json.enhance.JsonFieldContext;
import top.fzshuai.common.json.enhance.JsonFieldProcessor;
import top.fzshuai.common.translation.annotation.Translation;
import top.fzshuai.common.translation.annotation.TranslationType;
import top.fzshuai.common.translation.core.TranslationInterface;
import org.springframework.core.annotation.Order;
import org.springframework.expression.Expression;
import org.springframework.expression.ExpressionParser;
import org.springframework.expression.spel.standard.SpelExpressionParser;
import org.springframework.expression.spel.support.StandardEvaluationContext;

import java.util.*;
import java.util.concurrent.ConcurrentHashMap;

/**
 * 翻译响应处理器。
 *
 * @author Lion Li
 * @author fzshuai
 */
@Slf4j
@Order(0)
public class TranslationJsonFieldProcessor implements JsonFieldProcessor {

    /**
     * 响应增强上下文中保存待批量翻译数据的属性键。
     */
    private static final String ATTR_BATCHES = TranslationJsonFieldProcessor.class.getName() + ".batches";

    /**
     * 响应增强上下文中保存批量翻译结果的属性键。
     */
    private static final String ATTR_RESULTS = TranslationJsonFieldProcessor.class.getName() + ".results";

    /**
     * 翻译类型与翻译实现映射。
     */
    private final Map<String, TranslationInterface<?>> translationMap;

    /**
     * SpEL 表达式解析器（线程安全，可全局复用）。
     */
    private static final ExpressionParser SPEL_PARSER = new SpelExpressionParser();

    /**
     * 翻译条件表达式缓存（按表达式文本缓存已解析的 Expression）。
     */
    private final ConcurrentHashMap<String, Expression> conditionCache = new ConcurrentHashMap<>();

    /**
     * 构造翻译响应处理器。
     *
     * @param translations 翻译实现列表
     */
    public TranslationJsonFieldProcessor(List<TranslationInterface<?>> translations) {
        Map<String, TranslationInterface<?>> map = new LinkedHashMap<>(translations.size());
        for (TranslationInterface<?> t : translations) {
            TranslationType annotation = t.getClass().getAnnotation(TranslationType.class);
            if (annotation != null) {
                map.put(annotation.type(), t);
            }
        }
        this.translationMap = Collections.unmodifiableMap(map);
    }

    /**
     * 判断字段是否包含翻译注解。
     *
     * @param fieldContext 字段上下文
     * @return true 需要处理 false 无需处理
     */
    @Override
    public boolean supports(JsonFieldContext fieldContext) {
        return fieldContext.getAnnotation(Translation.class) != null;
    }

    /**
     * 收集字段上的翻译注解和原始值，供后续批量翻译使用。
     *
     * @param fieldContext 字段上下文
     * @param context      响应增强上下文
     */
    @Override
    public void collect(JsonFieldContext fieldContext, JsonEnhancementContext context) {
        Translation translation = fieldContext.getAnnotation(Translation.class);
        if (translation == null) {
            return;
        }
        if (!isConditionMet(fieldContext, translation)) {
            return;
        }
        Object sourceValue = resolveSourceValue(fieldContext, translation);
        if (sourceValue == null) {
            return;
        }
        Map<TranslationBatchKey, Set<Object>> batches = getOrCreateBatches(context);
        batches.computeIfAbsent(new TranslationBatchKey(translation.type(), translation.other()), key -> new LinkedHashSet<>())
            .add(sourceValue);
    }

    /**
     * 根据收集到的原始值执行批量翻译，并将翻译结果写入响应增强上下文。
     *
     * @param context 响应增强上下文
     */
    @Override
    public void prepare(JsonEnhancementContext context) {
        Map<TranslationBatchKey, Set<Object>> batches = context.getAttribute(ATTR_BATCHES);
        if (batches == null || batches.isEmpty()) {
            return;
        }
        Map<TranslationBatchKey, Map<Object, Object>> results = new LinkedHashMap<>(batches.size());
        for (Map.Entry<TranslationBatchKey, Set<Object>> entry : batches.entrySet()) {
            TranslationInterface<?> translation = getTranslation(entry.getKey().type());
            if (translation == null) {
                continue;
            }
            try {
                Map<Object, ?> translated = translation.translationBatch(entry.getValue(), entry.getKey().other());
                results.put(entry.getKey(), new LinkedHashMap<>(translated));
            } catch (Exception e) {
                log.error("批量翻译处理异常，type: {}, other: {}", entry.getKey().type(), entry.getKey().other(), e);
            }
        }
        context.setAttribute(ATTR_RESULTS, results);
    }

    /**
     * 处理单个字段的翻译值，优先使用批量翻译结果，缺失时回退到单值翻译。
     *
     * @param fieldContext 字段上下文
     * @param value        当前字段值
     * @param context      响应增强上下文
     * @return 翻译后的字段值
     */
    @Override
    public Object process(JsonFieldContext fieldContext, Object value, JsonEnhancementContext context) {
        Translation translation = fieldContext.getAnnotation(Translation.class);
        if (translation == null) {
            return value;
        }
        if (!isConditionMet(fieldContext, translation)) {
            return value;
        }
        Object sourceValue = resolveSourceValue(fieldContext, translation);
        if (sourceValue == null) {
            return value;
        }
        TranslationBatchKey batchKey = new TranslationBatchKey(translation.type(), translation.other());
        Map<TranslationBatchKey, Map<Object, Object>> results = context.getAttribute(ATTR_RESULTS);
        if (results != null) {
            Map<Object, Object> translatedMap = results.get(batchKey);
            if (translatedMap != null && translatedMap.containsKey(sourceValue)) {
                return translatedMap.get(sourceValue);
            }
        }
        TranslationInterface<?> trans = getTranslation(translation.type());
        if (ObjectUtil.isNull(trans)) {
            return value;
        }
        try {
            return trans.translation(sourceValue, translation.other());
        } catch (Exception e) {
            log.error("翻译处理异常，type: {}, value: {}", translation.type(), sourceValue, e);
            return value;
        }
    }

    /**
     * 获取或创建待批量翻译数据映射。
     *
     * @param context 响应增强上下文
     * @return 待批量翻译数据映射
     */
    private Map<TranslationBatchKey, Set<Object>> getOrCreateBatches(JsonEnhancementContext context) {
        return context.getOrCreateAttribute(ATTR_BATCHES, LinkedHashMap::new);
    }

    /**
     * 判断翻译条件是否满足。
     * <p>
     * 未配置 {@link Translation#condition()} 时视为满足；配置后以字段所属对象为 SpEL 根对象求值，
     * 求值异常时记录日志并视为不满足（跳过翻译，保留原值，避免影响响应序列化）。
     *
     * @param fieldContext 字段上下文
     * @param translation  翻译注解
     * @return true 需要翻译 false 跳过翻译
     */
    private boolean isConditionMet(JsonFieldContext fieldContext, Translation translation) {
        String condition = translation.condition();
        if (StringUtils.isBlank(condition)) {
            return true;
        }
        try {
            Expression expression = conditionCache.computeIfAbsent(condition, SPEL_PARSER::parseExpression);
            Object owner = fieldContext.owner();
            Boolean result = expression.getValue(new StandardEvaluationContext(owner), Boolean.class);
            return Boolean.TRUE.equals(result);
        } catch (Exception e) {
            log.error("翻译条件求值异常，condition: {}", condition, e);
            return false;
        }
    }

    /**
     * 解析翻译原始值。
     *
     * @param fieldContext 字段上下文
     * @param translation  翻译注解
     * @return 翻译原始值
     */
    private Object resolveSourceValue(JsonFieldContext fieldContext, Translation translation) {
        if (StringUtils.isNotBlank(translation.mapper())) {
            return ReflectUtils.invokeGetter(fieldContext.owner(), translation.mapper());
        }
        return fieldContext.value();
    }

    /**
     * 根据翻译类型获取翻译实现。
     *
     * @param type 翻译类型
     * @return 翻译实现
     */
    private TranslationInterface<?> getTranslation(String type) {
        return translationMap.get(type);
    }

    /**
     * 批量翻译分组键。
     *
     * @param type  翻译类型
     * @param other 额外参数
     */
    private record TranslationBatchKey(String type, String other) {
    }

}
