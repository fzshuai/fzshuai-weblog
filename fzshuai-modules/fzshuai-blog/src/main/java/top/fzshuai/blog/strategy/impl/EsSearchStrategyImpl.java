package top.fzshuai.blog.strategy.impl;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.dromara.easyes.core.conditions.select.LambdaEsQueryWrapper;
import org.springframework.beans.factory.ObjectProvider;
import org.springframework.stereotype.Service;
import top.fzshuai.blog.domain.dto.ArticleSearchDto;
import top.fzshuai.blog.domain.vo.ArticleSearchVo;
import top.fzshuai.blog.esmapper.ArticleEsMapper;
import top.fzshuai.blog.strategy.SearchStrategy;
import top.fzshuai.common.core.utils.MapstructUtils;

import java.util.ArrayList;
import java.util.List;

import static top.fzshuai.blog.constant.BlogConstant.FALSE;
import static top.fzshuai.blog.enums.PhotoAlbumStatusEnum.PUBLIC;

/**
 * es搜索策略实现（Easy-ES）
 *
 * @author fzshuai
 */
@Slf4j
@Service("esSearchStrategy")
@RequiredArgsConstructor
public class EsSearchStrategyImpl implements SearchStrategy {

    private final ObjectProvider<ArticleEsMapper> esMapperProvider;

    @Override
    public List<ArticleSearchVo> searchArticle(String keywords) {
        ArticleEsMapper esMapper = esMapperProvider.getIfAvailable();
        if (esMapper == null) {
            log.warn("Easy-ES 未启用，跳过 ES 搜索");
            return new ArrayList<>();
        }
        LambdaEsQueryWrapper<ArticleSearchDto> wrapper = new LambdaEsQueryWrapper<>();
        wrapper.and(w -> w.match(ArticleSearchDto::getArticleTitle, keywords)
                .or()
                .match(ArticleSearchDto::getArticleContent, keywords))
            .eq(ArticleSearchDto::getIsDelete, FALSE)
            .eq(ArticleSearchDto::getStatus, PUBLIC.getStatus());
        try {
            List<ArticleSearchDto> list = esMapper.selectList(wrapper);
            return MapstructUtils.convert(list, ArticleSearchVo.class);
        } catch (Exception e) {
            log.error("ES 搜索失败: {}", e.getMessage());
            return new ArrayList<>();
        }
    }

}