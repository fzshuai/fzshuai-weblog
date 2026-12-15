package top.fzshuai.blog.service.impl;

import cn.hutool.core.bean.BeanUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import top.fzshuai.blog.domain.Talk;
import top.fzshuai.blog.domain.bo.TalkBo;
import top.fzshuai.blog.domain.dto.CommentCountDto;
import top.fzshuai.blog.domain.dto.TalkDto;
import top.fzshuai.blog.domain.vo.PageResultVo;
import top.fzshuai.blog.domain.vo.TalkVo;
import top.fzshuai.blog.mapper.CommentMapper;
import top.fzshuai.blog.mapper.TalkMapper;
import top.fzshuai.blog.service.ITalkService;
import top.fzshuai.blog.utils.HTMLUtils;
import top.fzshuai.common.mybatis.core.page.PageQuery;
import top.fzshuai.common.core.domain.PageResult;
import top.fzshuai.common.satoken.utils.LoginHelper;
import top.fzshuai.common.core.utils.StringUtils;
import top.fzshuai.blog.utils.BlogPageUtils;
import top.fzshuai.common.redis.utils.RedisUtils;
import top.fzshuai.system.domain.vo.SysOssVo;
import top.fzshuai.system.mapper.SysOssMapper;

import java.util.*;
import java.util.stream.Collectors;

import static top.fzshuai.blog.constant.BlogConstant.TALK_LIKE_COUNT;

/**
 * 说说Service业务层处理
 *
 * @author fzshuai
 * @since 2023/5/3
 */
@RequiredArgsConstructor
@Service
public class TalkServiceImpl implements ITalkService {

    private final TalkMapper baseMapper;
    private final CommentMapper commentMapper;
    private final SysOssMapper ossMapper;

    /**
     * 博客前端首页说说
     *
     * @return
     */
    @Override
    public List<String> queryTalkHomeList() {
        // 查询最新10条说说
        return baseMapper.selectList(new LambdaQueryWrapper<Talk>()
                .orderByDesc(Talk::getIsTop)
                .orderByDesc(Talk::getTalkId)
                .last("limit 10"))
            .stream()
            .map(item -> item.getContent().length() > 200 ? HTMLUtils.deleteTag(item.getContent().substring(0, 200)) : HTMLUtils.deleteTag(item.getContent()))
            .collect(Collectors.toList());
    }

    /**
     * 博客前端说说列表
     *
     * @return
     */
    @Override
    public PageResultVo<TalkDto> queryTalkPageList() {
        // 查询说说总量
        Long count = baseMapper.selectCount(new LambdaQueryWrapper<>());
        if (count == 0) {
            return new PageResultVo<>();
        }
        // 分页查询说说
        List<TalkDto> result = baseMapper.selectTalkList(BlogPageUtils.getLimitCurrent(), BlogPageUtils.getSize());

        // 查询说说评论量
        List<Long> topicIdList = result.stream()
            .map(TalkDto::getTalkId)
            .collect(Collectors.toList());
        Map<Long, Integer> commentCountMap = commentMapper.selectCommentCountByTopicIds(topicIdList)
            .stream()
            .collect(Collectors.toMap(CommentCountDto::getCommentId, CommentCountDto::getCommentCount));
        // 查询说说点赞量
        Map<String, Object> likeCountMap = RedisUtils.getCacheMap(TALK_LIKE_COUNT);
        result.forEach(item -> {
            item.setLikeCount((Integer) likeCountMap.get(item.getTalkId().toString()));
            item.setCommentCount(commentCountMap.get(item.getTalkId()));
            // 转换图片格式
            // if (Objects.nonNull(item.getImages())) {
            //     List<String> list = Arrays.asList(item.getImages().split(","));
            //     // 将图片转换为url路径
            //     List<String> urlList = new ArrayList<>();
            //     for (int i = 0; i < list.size(); i++) {
            //         String url = ossMapper.selectVoById(Long.parseLong(list.get(i))).getUrl();
            //         urlList.add(url);
            //         item.setImages(url);
            //     }
            //     item.setImgList(urlList);
            //
            // }
        });
        return new PageResultVo<>(result, Integer.parseInt(String.valueOf(count)));
    }

    /**
     * 查询说说
     */
    @Override
    public TalkVo queryTalkById(Long talkId) {
        TalkVo result = baseMapper.selectAdminTalkById(talkId);
        if (Objects.nonNull(result.getImages())) {
            List<String> list = Arrays.asList(result.getImages().split(","));
            // 将图片转换为url路径
            result.setImgList(list);
        }
        return result;
    }

    /**
     * 查询说说列表
     */
    @Override
    public PageResult<TalkVo> queryTalkPageList(TalkBo bo, PageQuery pageQuery) {
        Long count = baseMapper.selectCount(new LambdaQueryWrapper<>());
        if (count == 0) {
            return PageResult.build();
        }
        List<TalkVo> result = baseMapper.selectAdminTalkList();
        result.forEach(item -> {
            if (Objects.nonNull(item.getImages())) {
                List<String> list = Arrays.asList(item.getImages().split(","));
                // 将图片转换为url路径（非数字视为可直接访问的 URL）
                List<String> urlList = new ArrayList<>();
                for (String image : list) {
                    String url = image;
                    if (StringUtils.isNumeric(image)) {
                        SysOssVo ossVo = ossMapper.selectVoById(Long.parseLong(image));
                        url = Objects.nonNull(ossVo) ? ossVo.getUrl() : image;
                    }
                    urlList.add(url);
                    item.setImages(url);
                }
                item.setImgList(urlList);

            }
        });
        return PageResult.build(result);
    }

    /**
     * 查询说说列表
     */
    @Override
    public List<TalkVo> queryTalkList(TalkBo bo) {
        LambdaQueryWrapper<Talk> lqw = buildQueryWrapper(bo);
        return baseMapper.selectVoList(lqw);
    }

    private LambdaQueryWrapper<Talk> buildQueryWrapper(TalkBo bo) {
        LambdaQueryWrapper<Talk> lqw = Wrappers.lambdaQuery();
        lqw.eq(bo.getUserId() != null, Talk::getUserId, bo.getUserId());
        lqw.eq(StringUtils.isNotBlank(bo.getContent()), Talk::getContent, bo.getContent());
        lqw.eq(StringUtils.isNotBlank(bo.getImages()), Talk::getImages, bo.getImages());
        lqw.eq(bo.getIsTop() != null, Talk::getIsTop, bo.getIsTop());
        return lqw;
    }

    /**
     * 新增说说
     */
    @Override
    public Boolean insertByBo(TalkBo bo) {
        bo.setUserId(LoginHelper.getUserId());
        if (Objects.nonNull(bo.getImages())) {
            List<String> list = Arrays.asList(bo.getImages().split(","));
            // 将图片转换为url路径
            bo.setImgList(list);
        }
        Talk add = BeanUtil.toBean(bo, Talk.class);
        validEntityBeforeSave(add);
        boolean flag = baseMapper.insert(add) > 0;
        if (flag) {
            bo.setTalkId(add.getTalkId());
        }
        return flag;
    }

    /**
     * 修改说说
     */
    @Override
    public Boolean updateByBo(TalkBo bo) {
        bo.setUserId(LoginHelper.getUserId());
        if (Objects.nonNull(bo.getImages())) {
            List<String> list = Arrays.asList(bo.getImages().split(","));
            // 将图片转换为url路径
            bo.setImgList(list);
        }
        Talk update = BeanUtil.toBean(bo, Talk.class);
        validEntityBeforeSave(update);
        return baseMapper.updateById(update) > 0;
    }

    /**
     * 保存前的数据校验
     */
    private void validEntityBeforeSave(Talk entity) {
        // TODO 做一些数据校验,如唯一约束
    }

    /**
     * 批量删除说说
     */
    @Override
    public Boolean deleteWithValidByIds(Collection<Long> ids, Boolean isValid) {
        if (isValid) {
            // TODO 做一些业务上的校验,判断是否需要校验
        }
        return baseMapper.deleteBatchIds(ids) > 0;
    }

}
