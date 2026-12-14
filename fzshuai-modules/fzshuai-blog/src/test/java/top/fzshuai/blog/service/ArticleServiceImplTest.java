package top.fzshuai.blog.service;

import com.baomidou.mybatisplus.core.conditions.Wrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.MockedStatic;
import org.mockito.junit.jupiter.MockitoExtension;
import top.fzshuai.blog.domain.Article;
import top.fzshuai.blog.domain.Category;
import top.fzshuai.blog.domain.bo.ArticleBo;
import top.fzshuai.blog.domain.vo.ArticleVo;
import top.fzshuai.blog.mapper.ArticleMapper;
import top.fzshuai.blog.mapper.ArticleTagMapper;
import top.fzshuai.blog.mapper.CategoryMapper;
import top.fzshuai.blog.mapper.CommentMapper;
import top.fzshuai.blog.mapper.TagMapper;
import top.fzshuai.blog.service.impl.ArticleServiceImpl;
import top.fzshuai.blog.strategy.context.SearchStrategyContext;
import top.fzshuai.common.core.domain.PageResult;
import top.fzshuai.common.mybatis.core.page.PageQuery;
import top.fzshuai.common.satoken.utils.LoginHelper;
import top.fzshuai.system.domain.vo.SysUserVo;
import top.fzshuai.system.mapper.SysUserMapper;

import java.util.ArrayList;
import java.util.Collection;
import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.doReturn;
import static org.mockito.Mockito.mockStatic;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

/**
 * 文章服务单元测试
 *
 * @author fzshuai
 */
@ExtendWith(MockitoExtension.class)
class ArticleServiceImplTest {

    @Mock
    private ArticleMapper baseMapper;

    @Mock
    private ArticleTagMapper articleTagMapper;

    @Mock
    private CategoryMapper categoryMapper;

    @Mock
    private TagMapper tagMapper;

    @Mock
    private CommentMapper commentMapper;

    @Mock
    private SysUserMapper sysUserMapper;

    @Mock
    private SearchStrategyContext searchStrategyContext;

    @InjectMocks
    private ArticleServiceImpl articleService;

    @Test
    void queryArticlePageListShouldFillAuthorCategoryAndTags() {
        ArticleVo articleVo = new ArticleVo();
        articleVo.setArticleId(1L);
        articleVo.setUserId(2L);
        articleVo.setCategoryId(3L);

        Page<ArticleVo> page = new Page<>(1, 10);
        page.setRecords(new ArrayList<>(List.of(articleVo)));
        page.setTotal(1);
        doReturn(page).when(baseMapper).selectVoPage(any(), any());

        SysUserVo user = new SysUserVo();
        user.setUserName("fzshuai");
        when(sysUserMapper.selectVoById(2L)).thenReturn(user);
        when(categoryMapper.selectCategoryNameById(3L)).thenReturn("后端");
        when(articleTagMapper.selectArticleTagNameList(1L)).thenReturn(List.of("Java"));

        PageResult<ArticleVo> result = articleService.queryArticlePageList(new ArticleBo(), new PageQuery(10, 1));

        assertEquals(1, result.getTotal());
        assertEquals(1, result.getRows().size());
        ArticleVo first = result.getRows().iterator().next();
        assertEquals("fzshuai", first.getUserName());
        assertEquals("后端", first.getCategoryName());
        assertEquals(List.of("Java"), first.getTagNameList());
    }

    @Test
    void deleteWithValidByIdsShouldCascadeDeleteTagsAndComments() {
        when(baseMapper.deleteBatchIds(any(Collection.class))).thenReturn(1);

        Boolean result = articleService.deleteWithValidByIds(List.of(1L, 2L), true);

        assertTrue(result);
        verify(articleTagMapper).delete(any());
        verify(commentMapper).delete(any());
    }

    @Test
    void insertByBoShouldSaveArticleAndBindDefaultTag() {
        try (MockedStatic<LoginHelper> loginHelper = mockStatic(LoginHelper.class)) {
            loginHelper.when(LoginHelper::getUserId).thenReturn(1L);
            when(categoryMapper.selectOne(any())).thenReturn(null);
            when(baseMapper.insert(any(Article.class))).thenReturn(1);
            when(tagMapper.selectVoList(any(Wrapper.class))).thenReturn(new ArrayList<>());

            ArticleBo bo = new ArticleBo();
            bo.setStatus(1);
            bo.setArticleTitle("测试文章");
            bo.setTagNameList(new ArrayList<>(List.of("Java")));

            Boolean result = articleService.insertByBo(bo);

            assertTrue(result);
            assertEquals(1L, bo.getUserId());
            assertEquals("默认", bo.getCategoryName());
            verify(categoryMapper).insert(any(Category.class));
            verify(baseMapper).insert(any(Article.class));
            verify(articleTagMapper).insertBatch(any(Collection.class));
        }
    }

}