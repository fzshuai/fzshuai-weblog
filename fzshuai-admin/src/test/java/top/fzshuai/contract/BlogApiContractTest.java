package top.fzshuai.contract;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.junit.jupiter.api.function.Executable;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.beans.factory.config.BeanDefinition;
import org.springframework.context.annotation.ClassPathScanningCandidateComponentProvider;
import org.springframework.core.annotation.AnnotatedElementUtils;
import org.springframework.core.type.filter.AnnotationTypeFilter;
import org.springframework.http.HttpMethod;
import org.springframework.http.MediaType;
import org.springframework.http.converter.json.JacksonJsonHttpMessageConverter;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.MvcResult;
import org.springframework.test.web.servlet.request.MockHttpServletRequestBuilder;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;
import org.springframework.util.ClassUtils;
import org.springframework.util.ReflectionUtils;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RestController;
import tools.jackson.databind.JsonNode;
import tools.jackson.databind.json.JsonMapper;
import top.fzshuai.blog.controller.AlbumController;
import top.fzshuai.blog.controller.ArticleController;
import top.fzshuai.blog.controller.BlogCompatController;
import top.fzshuai.blog.controller.BlogInfoController;
import top.fzshuai.blog.controller.CategoryController;
import top.fzshuai.blog.controller.CommentController;
import top.fzshuai.blog.controller.FriendLinkController;
import top.fzshuai.blog.controller.MessageController;
import top.fzshuai.blog.controller.TagController;
import top.fzshuai.blog.controller.TalkController;
import top.fzshuai.blog.controller.WebsiteConfigController;
import top.fzshuai.blog.domain.dto.CategoryDto;
import top.fzshuai.blog.domain.dto.CommentDto;
import top.fzshuai.blog.domain.dto.FrontPhotoDto;
import top.fzshuai.blog.domain.dto.ReplyDto;
import top.fzshuai.blog.domain.dto.TalkDto;
import top.fzshuai.blog.domain.dto.TagDto;
import top.fzshuai.blog.domain.vo.AlbumVo;
import top.fzshuai.blog.domain.vo.ArchiveVo;
import top.fzshuai.blog.domain.vo.ArticleDetailVo;
import top.fzshuai.blog.domain.vo.ArticleHomeVo;
import top.fzshuai.blog.domain.vo.ArticlePreviewListVo;
import top.fzshuai.blog.domain.vo.ArticleSearchVo;
import top.fzshuai.blog.domain.vo.BlogHomeInfoVo;
import top.fzshuai.blog.domain.vo.CommentVo;
import top.fzshuai.blog.domain.vo.FriendLinkVo;
import top.fzshuai.blog.domain.vo.MessageVo;
import top.fzshuai.blog.domain.vo.PageResultVo;
import top.fzshuai.blog.domain.vo.TalkVo;
import top.fzshuai.blog.service.IAlbumService;
import top.fzshuai.blog.service.IArticleService;
import top.fzshuai.blog.service.IBlogInfoService;
import top.fzshuai.blog.service.ICategoryService;
import top.fzshuai.blog.service.ICommentService;
import top.fzshuai.blog.service.IFriendLinkService;
import top.fzshuai.blog.service.IMessageService;
import top.fzshuai.blog.service.IPhotoService;
import top.fzshuai.blog.service.ITagService;
import top.fzshuai.blog.service.ITalkService;
import top.fzshuai.blog.service.IWebsiteConfigService;
import top.fzshuai.common.json.config.JacksonConfig;
import top.fzshuai.system.api.model.BlogLoginUser;
import top.fzshuai.system.api.model.BlogRegisterBody;
import top.fzshuai.system.api.model.BlogSocialLoginBody;
import top.fzshuai.system.api.model.BlogUserInfoBody;
import top.fzshuai.web.controller.BlogAuthController;
import top.fzshuai.web.service.BlogAuthService;

import java.io.IOException;
import java.lang.reflect.Field;
import java.lang.reflect.ParameterizedType;
import java.lang.reflect.Type;
import java.math.BigDecimal;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.time.LocalDateTime;
import java.time.ZoneId;
import java.util.ArrayList;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Stream;

import static org.junit.jupiter.api.Assertions.assertAll;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.junit.jupiter.api.Assertions.fail;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.request;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

/**
 * 前台 API 契约测试：按 docs/api-contract.md 逐条核对映射与响应结构
 *
 * @author fzshuai
 * @since 2026/12/17
 */
@ExtendWith(MockitoExtension.class)
class BlogApiContractTest {

    private static final List<ContractRow> ROWS = loadContract();
    private static final Map<String, String> MAPPINGS = scanMappings();
    private static final JsonMapper JSON_MAPPER = JsonMapper.builder()
        .addModule(new JacksonConfig().registerJavaTimeModule())
        .build();

    @Mock
    private IArticleService articleService;
    @Mock
    private IAlbumService albumService;
    @Mock
    private IPhotoService photoService;
    @Mock
    private IBlogInfoService blogInfoService;
    @Mock
    private ICategoryService categoryService;
    @Mock
    private ICommentService commentService;
    @Mock
    private IFriendLinkService friendLinkService;
    @Mock
    private IMessageService messageService;
    @Mock
    private ITagService tagService;
    @Mock
    private ITalkService talkService;
    @Mock
    private IWebsiteConfigService websiteConfigService;
    @Mock
    private BlogAuthService blogAuthService;

    @InjectMocks
    private ArticleController articleController;
    @InjectMocks
    private AlbumController albumController;
    @InjectMocks
    private BlogCompatController blogCompatController;
    @InjectMocks
    private BlogInfoController blogInfoController;
    @InjectMocks
    private CategoryController categoryController;
    @InjectMocks
    private CommentController commentController;
    @InjectMocks
    private FriendLinkController friendLinkController;
    @InjectMocks
    private MessageController messageController;
    @InjectMocks
    private TagController tagController;
    @InjectMocks
    private TalkController talkController;
    @InjectMocks
    private WebsiteConfigController websiteConfigController;
    @InjectMocks
    private BlogAuthController blogAuthController;

    private MockMvc mockMvc;

    @BeforeEach
    void setUp() {
        mockMvc = MockMvcBuilders.standaloneSetup(
                articleController, albumController, blogCompatController, blogInfoController, categoryController,
                commentController, friendLinkController, messageController, tagController, talkController,
                websiteConfigController, blogAuthController)
            .setMessageConverters(new JacksonJsonHttpMessageConverter(JSON_MAPPER))
            .build();
    }

    /**
     * 契约表每一行都能在控制器上找到同方法同路径的映射
     */
    @Test
    void everyContractRowHasAMapping() {
        assertTrue(ROWS.size() >= 30, "契约表行数异常: " + ROWS.size());
        List<String> missing = ROWS.stream()
            .filter(row -> !MAPPINGS.containsKey(row.key()))
            .map(ContractRow::label)
            .toList();
        assertTrue(missing.isEmpty(), () -> "未找到映射: " + missing);
    }

    /**
     * 每个冻结接口按表请求，响应为 R 结构且 data 字段齐全
     */
    @Test
    void responsesFollowContract() {
        Stream<Executable> checks = ROWS.stream().map(row -> () -> verifyResponse(row));
        assertAll(checks);
    }

    /**
     * 3.X 前台的三方回调地址带尾斜杠，Spring 7 默认不匹配，需显式兼容
     */
    @Test
    void socialCallbackAcceptsLegacyTrailingSlash() throws Exception {
        when(blogAuthService.socialLogin(any())).thenReturn(sample(BlogLoginUser.class));
        mockMvc.perform(post("/system/social/blog/callback/")
                .contentType(MediaType.APPLICATION_JSON)
                .content(json(sample(BlogSocialLoginBody.class))))
            .andExpect(status().isOk())
            .andExpect(jsonPath("$.data.userId").exists());
    }

    /**
     * Jackson 3 下保持旧版序列化行为：超出 JS 安全范围的 Long 转字符串，日期 yyyy-MM-dd HH:mm:ss
     */
    @Test
    void longAndDateSerializationMatchLegacy() throws Exception {
        ArticleDetailVo detail = sample(ArticleDetailVo.class);
        detail.setArticleId(9007199254740993L);
        detail.setCreateTime(LocalDateTime.of(2026, 12, 17, 10, 20, 30));
        when(articleService.queryArticleDetailById(9007199254740993L)).thenReturn(detail);
        mockMvc.perform(get("/blog/article/articles/9007199254740993"))
            .andExpect(jsonPath("$.data.articleId").value("9007199254740993"))
            .andExpect(jsonPath("$.data.createTime").value("2026-12-17 10:20:30"))
            .andExpect(jsonPath("$.data.likeCount").value(1));

        when(articleService.queryArticleArchiveList()).thenReturn(samplePage(ArchiveVo.class));
        mockMvc.perform(get("/blog/article/articles/archives"))
            .andExpect(jsonPath("$.data.recordList[0].createTime").value("2026-12-17 10:20:30"));
    }

    private void verifyResponse(ContractRow row) throws Exception {
        Object sample = stubFor(row);
        MvcResult result = mockMvc.perform(requestFor(row))
            .andExpect(status().isOk())
            .andReturn();
        JsonNode body = JSON_MAPPER.readTree(result.getResponse().getContentAsString(StandardCharsets.UTF_8));
        assertEquals(200, body.get("code").asInt(), row.label() + " code");
        assertTrue(body.has("msg"), row.label() + " 缺少 msg");
        if (sample == null) {
            assertTrue(!body.has("data") || body.get("data").isNull(), row.label() + " data 应为空");
            return;
        }
        if (row.no() == 25) {
            assertEquals(sample, body.get("msg").asText(), row.label() + " msg");
            return;
        }
        JsonNode data = body.get("data");
        assertNotNull(data, row.label() + " 缺少 data");
        for (String field : row.fields()) {
            JsonNode value = at(data, field);
            assertNotNull(value, () -> row.label() + " 缺少字段 data." + field);
        }
        if (sample instanceof List<?> list) {
            assertEquals(list.size(), data.size(), row.label() + " 列表长度");
        }
    }

    private MockHttpServletRequestBuilder requestFor(ContractRow row) throws IOException {
        String path = row.path().replaceAll("\\{[^}]+}", "1");
        MockHttpServletRequestBuilder builder = request(HttpMethod.valueOf(row.method()), path);
        switch (row.no()) {
            case 7 -> builder.param("categoryId", "1");
            case 8 -> builder.param("keywords", "sample");
            case 12 -> builder.param("topicId", "1").param("type", "1");
            case 13 -> body(builder, sample(CommentVo.class));
            case 17 -> body(builder, sample(MessageVo.class));
            case 21 -> builder.param("username", "bloguser").param("password", "123456");
            case 23 -> builder.param("email", "blog@example.com");
            case 24 -> body(builder, registerBody());
            case 26 -> body(builder, sample(BlogSocialLoginBody.class));
            case 27 -> body(builder, sample(BlogUserInfoBody.class));
            case 30 -> builder.param("current", "1").param("size", "10");
            default -> {
            }
        }
        return builder;
    }

    private void body(MockHttpServletRequestBuilder builder, Object value) throws IOException {
        builder.contentType(MediaType.APPLICATION_JSON).content(json(value));
    }

    private BlogRegisterBody registerBody() {
        BlogRegisterBody body = new BlogRegisterBody();
        body.setUsername("bloguser");
        body.setPassword("123456");
        body.setEmail("blog@example.com");
        body.setCode("123456");
        return body;
    }

    private Object stubFor(ContractRow row) {
        return switch (row.no()) {
            case 1 -> {
                BlogHomeInfoVo value = sample(BlogHomeInfoVo.class);
                when(blogInfoService.queryBlogHomeInfo()).thenReturn(value);
                yield value;
            }
            case 2 -> {
                when(blogInfoService.queryAbout()).thenReturn("about");
                yield "about";
            }
            case 4 -> {
                List<ArticleHomeVo> value = sampleList(ArticleHomeVo.class);
                when(articleService.queryArticleHomeList()).thenReturn(value);
                yield value;
            }
            case 5, 28 -> {
                PageResultVo<ArchiveVo> value = samplePage(ArchiveVo.class);
                when(articleService.queryArticleArchiveList()).thenReturn(value);
                yield value;
            }
            case 6 -> {
                ArticleDetailVo value = sample(ArticleDetailVo.class);
                when(articleService.queryArticleDetailById(any())).thenReturn(value);
                yield value;
            }
            case 7 -> {
                ArticlePreviewListVo value = sample(ArticlePreviewListVo.class);
                when(articleService.queryArticlePreviewList(any())).thenReturn(value);
                yield value;
            }
            case 8 -> {
                List<ArticleSearchVo> value = sampleList(ArticleSearchVo.class);
                when(articleService.searchArticle(any())).thenReturn(value);
                yield value;
            }
            case 10 -> {
                PageResultVo<CategoryDto> value = samplePage(CategoryDto.class);
                when(categoryService.queryCategoryList()).thenReturn(value);
                yield value;
            }
            case 11 -> {
                PageResultVo<TagDto> value = samplePage(TagDto.class);
                when(tagService.queryTagList()).thenReturn(value);
                yield value;
            }
            case 12 -> {
                PageResultVo<CommentDto> value = samplePage(CommentDto.class);
                when(commentService.queryCommentList(any(CommentVo.class))).thenReturn(value);
                yield value;
            }
            case 14 -> {
                List<ReplyDto> value = sampleList(ReplyDto.class);
                when(commentService.queryReplieListByCommentId(any())).thenReturn(value);
                yield value;
            }
            case 16 -> {
                List<MessageVo> value = sampleList(MessageVo.class);
                when(messageService.queryMessageList()).thenReturn(value);
                yield value;
            }
            case 18 -> {
                List<FriendLinkVo> value = sampleList(FriendLinkVo.class);
                when(friendLinkService.queryFriendLinkList()).thenReturn(value);
                yield value;
            }
            case 19 -> {
                PageResultVo<TalkDto> value = samplePage(TalkDto.class);
                when(talkService.queryTalkPageList()).thenReturn(value);
                yield value;
            }
            case 20 -> {
                TalkVo value = sample(TalkVo.class);
                when(talkService.queryTalkById(any())).thenReturn(value);
                yield value;
            }
            case 21 -> {
                BlogLoginUser value = sample(BlogLoginUser.class);
                when(blogAuthService.login(any())).thenReturn(value);
                yield value;
            }
            case 25 -> {
                String value = "https://example.com/oauth";
                when(blogAuthService.socialBinding(any())).thenReturn(value);
                yield value;
            }
            case 26 -> {
                BlogLoginUser value = sample(BlogLoginUser.class);
                when(blogAuthService.socialLogin(any())).thenReturn(value);
                yield value;
            }
            case 29 -> {
                List<AlbumVo> value = sampleList(AlbumVo.class);
                when(albumService.queryAlbumList()).thenReturn(value);
                yield value;
            }
            case 30 -> {
                FrontPhotoDto value = sample(FrontPhotoDto.class);
                when(photoService.queryPhotoByAlbumId(any())).thenReturn(value);
                yield value;
            }
            case 31, 32 -> {
                List<ReplyDto> value = sampleList(ReplyDto.class);
                when(commentService.queryReplieListByCommentId(any())).thenReturn(value);
                yield value;
            }
            case 3, 9, 13, 15, 17, 22, 23, 24, 27 -> null;
            default -> throw new IllegalArgumentException("契约表第 " + row.no() + " 行未定义样例");
        };
    }

    private static String json(Object value) {
        return JSON_MAPPER.writeValueAsString(value);
    }

    private static JsonNode at(JsonNode node, String path) {
        for (String segment : path.split("\\.")) {
            if (node.isArray()) {
                node = !node.isEmpty() ? node.get(0) : null;
                if (node == null) {
                    return null;
                }
            }
            boolean first = segment.endsWith("[]");
            String name = first ? segment.substring(0, segment.length() - 2) : segment;
            node = node.get(name);
            if (node == null) {
                return null;
            }
            if (first) {
                node = node.isArray() && !node.isEmpty() ? node.get(0) : null;
                if (node == null) {
                    return null;
                }
            }
        }
        return node;
    }

    static <T> T sample(Class<T> type) {
        return type.cast(fill(type, null, 0));
    }

    static <T> List<T> sampleList(Class<T> type) {
        List<T> list = new ArrayList<>();
        list.add(sample(type));
        return list;
    }

    static <T> PageResultVo<T> samplePage(Class<T> type) {
        return new PageResultVo<>(sampleList(type), 1);
    }

    @SuppressWarnings("unchecked")
    private static Object fill(Class<?> type, Type generic, int depth) {
        if (type == String.class) {
            return "sample";
        }
        if (type == Long.class || type == long.class) {
            return 1L;
        }
        if (type == Integer.class || type == int.class) {
            return 1;
        }
        if (type == Boolean.class || type == boolean.class) {
            return true;
        }
        if (type == BigDecimal.class) {
            return BigDecimal.ONE;
        }
        if (type == LocalDateTime.class) {
            return LocalDateTime.of(2026, 12, 17, 10, 20, 30);
        }
        if (type == Date.class) {
            return Date.from(LocalDateTime.of(2026, 12, 17, 10, 20, 30).atZone(ZoneId.systemDefault()).toInstant());
        }
        if (type == List.class) {
            Class<?> element = elementType(generic);
            return element == null || depth >= 3 ? List.of() : List.of(fill(element, null, depth + 1));
        }
        if (type == Map.class) {
            return new HashMap<>();
        }
        if (type.isEnum()) {
            return type.getEnumConstants()[0];
        }
        if (type.isInterface() || type.isPrimitive() || type.getName().startsWith("java.")) {
            return null;
        }
        try {
            Object instance = type.getDeclaredConstructor().newInstance();
            for (Class<?> current = type; current != null && current != Object.class; current = current.getSuperclass()) {
                for (Field field : current.getDeclaredFields()) {
                    if (java.lang.reflect.Modifier.isStatic(field.getModifiers()) || java.lang.reflect.Modifier.isFinal(field.getModifiers())) {
                        continue;
                    }
                    field.setAccessible(true);
                    field.set(instance, fill(field.getType(), field.getGenericType(), depth + 1));
                }
            }
            return instance;
        } catch (ReflectiveOperationException e) {
            return fail("无法构造样例: " + type.getName(), e);
        }
    }

    private static Class<?> elementType(Type generic) {
        if (generic instanceof ParameterizedType parameterized) {
            Type argument = parameterized.getActualTypeArguments()[0];
            return argument instanceof Class<?> clazz ? clazz : null;
        }
        return null;
    }

    static List<ContractRow> loadContract() {
        Path doc = Path.of("..", "docs", "api-contract.md");
        if (!Files.exists(doc)) {
            doc = Path.of("docs", "api-contract.md");
        }
        try {
            List<ContractRow> rows = new ArrayList<>();
            for (String line : Files.readAllLines(doc, StandardCharsets.UTF_8)) {
                String[] cells = line.split("\\|");
                if (cells.length < 8 || !cells[1].strip().matches("\\d+")) {
                    continue;
                }
                int no = Integer.parseInt(cells[1].strip());
                String method = cells[2].strip();
                String path = cells[3].strip().replace("`", "");
                String type = cells[6].strip().replace("`", "");
                List<String> fields = cells[7].strip().equals("-") ? List.of()
                    : List.of(cells[7].strip().split(","));
                rows.add(new ContractRow(no, method, path, type, fields));
            }
            return rows;
        } catch (IOException e) {
            return fail("读取契约表失败: " + doc, e);
        }
    }

    private static Map<String, String> scanMappings() {
        ClassPathScanningCandidateComponentProvider scanner = new ClassPathScanningCandidateComponentProvider(false);
        scanner.addIncludeFilter(new AnnotationTypeFilter(RestController.class));
        Map<String, String> mappings = new HashMap<>();
        for (String basePackage : List.of("top.fzshuai.blog.controller", "top.fzshuai.web.controller")) {
            for (BeanDefinition definition : scanner.findCandidateComponents(basePackage)) {
                Class<?> controller = ClassUtils.resolveClassName(definition.getBeanClassName(), null);
                RequestMapping classMapping = AnnotatedElementUtils.findMergedAnnotation(controller, RequestMapping.class);
                String prefix = classMapping == null || classMapping.path().length == 0 ? "" : classMapping.path()[0];
                ReflectionUtils.doWithMethods(controller, method -> {
                    RequestMapping mapping = AnnotatedElementUtils.findMergedAnnotation(method, RequestMapping.class);
                    if (mapping == null) {
                        return;
                    }
                    String[] paths = mapping.path().length == 0 ? new String[]{""} : mapping.path();
                    for (RequestMethod requestMethod : mapping.method()) {
                        for (String path : paths) {
                            String key = ContractRow.key(requestMethod.name(), "/" + prefix + "/" + path);
                            mappings.putIfAbsent(key, controller.getSimpleName() + "#" + method.getName());
                        }
                    }
                });
            }
        }
        return mappings;
    }

    private record ContractRow(int no, String method, String path, String type, List<String> fields) {

        String key() {
            return key(method, path);
        }

        String label() {
            return "#" + no + " " + method + " " + path;
        }

        static String key(String method, String path) {
            String normalized = path.replaceAll("/+", "/").replaceAll("\\{[^}]+}", "{}");
            if (normalized.length() > 1 && normalized.endsWith("/")) {
                normalized = normalized.substring(0, normalized.length() - 1);
            }
            return method + " " + normalized;
        }
    }

}
