package top.fzshuai.blog.service.impl;

import cn.hutool.core.bean.BeanUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import top.fzshuai.blog.domain.Message;
import top.fzshuai.blog.domain.bo.MessageBo;
import top.fzshuai.blog.domain.vo.MessageVo;
import top.fzshuai.blog.mapper.MessageMapper;
import top.fzshuai.blog.service.IMessageService;
import top.fzshuai.blog.service.IWebsiteConfigService;
import top.fzshuai.common.mybatis.core.page.PageQuery;
import top.fzshuai.common.core.domain.PageResult;
import top.fzshuai.common.core.utils.MapstructUtils;
import top.fzshuai.common.core.utils.ServletUtils;
import top.fzshuai.common.core.utils.StringUtils;
import top.fzshuai.common.core.utils.ip.AddressUtils;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import jakarta.servlet.http.HttpServletRequest;
import java.util.Collection;
import java.util.List;
import java.util.Map;
import java.util.Objects;

import static top.fzshuai.blog.constant.BlogConstant.*;

/**
 * 留言Service业务层处理
 *
 * @author fzshuai
 * @since 2023/5/3
 */
@RequiredArgsConstructor
@Service
public class MessageServiceImpl implements IMessageService {

    private final MessageMapper baseMapper;
    private final IWebsiteConfigService websiteConfigService;
    private final HttpServletRequest request;

    /**
     * 前台添加留言
     *
     * @param messageVO 留言对象
     */
    @Override
    public void insertMessage(MessageVo messageVO) {
        // 判断是否需要审核
        Integer isReview = websiteConfigService.queryWebsiteConfig().getIsMessageReview();
        // 获取用户ip
        String ipAddress = ServletUtils.getClientIP(request);
        String ipSource = AddressUtils.getRealAddressByIP(ipAddress);
        Message message = MapstructUtils.convert(messageVO, Message.class);
        message.setIpAddress(ipAddress);
        message.setIsReview(Objects.equals(isReview, TRUE) ? String.valueOf(YES) : String.valueOf(NO));
        message.setIpSource(ipSource);
        baseMapper.insert(message);
    }

    /**
     * 查看前台留言弹幕
     *
     * @return
     */
    @Override
    public List<MessageVo> queryMessageList() {
        // 查询留言列表
        List<Message> messageList = baseMapper.selectList(new LambdaQueryWrapper<Message>()
            .select(Message::getMessageId, Message::getNickname, Message::getAvatar, Message::getMessageContent, Message::getTime)
            .eq(Message::getIsReview, String.valueOf(YES)));
        return MapstructUtils.convert(messageList, MessageVo.class);
    }

    /*
     * 查询留言
     */
    @Override
    public MessageVo queryMessageById(Long messageId) {
        return baseMapper.selectVoById(messageId);
    }

    /**
     * 查询留言列表
     */
    @Override
    public PageResult<MessageVo> queryMessagePageList(MessageBo bo, PageQuery pageQuery) {
        LambdaQueryWrapper<Message> lqw = buildQueryWrapper(bo);
        Page<MessageVo> result = baseMapper.selectVoPage(pageQuery.build(), lqw);
        return PageResult.build(result.getRecords(), result.getTotal());
    }

    /**
     * 查询留言列表
     */
    @Override
    public List<MessageVo> queryMessageList(MessageBo bo) {
        LambdaQueryWrapper<Message> lqw = buildQueryWrapper(bo);
        return baseMapper.selectVoList(lqw);
    }

    private LambdaQueryWrapper<Message> buildQueryWrapper(MessageBo bo) {
        LambdaQueryWrapper<Message> lqw = Wrappers.lambdaQuery();
        lqw.like(StringUtils.isNotBlank(bo.getNickname()), Message::getNickname, bo.getNickname());
        lqw.eq(StringUtils.isNotBlank(bo.getAvatar()), Message::getAvatar, bo.getAvatar());
        lqw.eq(StringUtils.isNotBlank(bo.getMessageContent()), Message::getMessageContent, bo.getMessageContent());
        lqw.eq(StringUtils.isNotBlank(bo.getIpAddress()), Message::getIpAddress, bo.getIpAddress());
        lqw.eq(StringUtils.isNotBlank(bo.getIpSource()), Message::getIpSource, bo.getIpSource());
        lqw.eq(bo.getTime() != null, Message::getTime, bo.getTime());
        lqw.eq(bo.getIsReview() != null, Message::getIsReview, String.valueOf(bo.getIsReview()));
        return lqw;
    }

    /**
     * 新增留言
     */
    @Override
    public Boolean insertByBo(MessageBo bo) {
        Message add = BeanUtil.toBean(bo, Message.class);
        validEntityBeforeSave(add);
        boolean flag = baseMapper.insert(add) > 0;
        if (flag) {
            bo.setMessageId(add.getMessageId());
        }
        return flag;
    }

    /**
     * 修改留言
     */
    @Override
    public Boolean updateByBo(MessageBo bo) {
        Message update = BeanUtil.toBean(bo, Message.class);
        validEntityBeforeSave(update);
        return baseMapper.updateById(update) > 0;
    }

    /**
     * 保存前的数据校验
     */
    private void validEntityBeforeSave(Message entity) {
        // TODO 做一些数据校验,如唯一约束
    }

    /**
     * 批量删除留言
     */
    @Override
    public Boolean deleteWithValidByIds(Collection<Long> ids, Boolean isValid) {
        if (isValid) {
            // TODO 做一些业务上的校验,判断是否需要校验
        }
        return baseMapper.deleteBatchIds(ids) > 0;
    }


    /**
     * 审核留言
     *
     * @param messageId
     * @param review
     * @return
     */
    @Override
    public Boolean auditMessage(Long messageId, Boolean review) {
        return baseMapper.update(null, new LambdaUpdateWrapper<Message>()
            .set(Message::getIsReview, String.valueOf(review ? YES : NO))
            .eq(Message::getMessageId, messageId)) > 0;
    }

}
