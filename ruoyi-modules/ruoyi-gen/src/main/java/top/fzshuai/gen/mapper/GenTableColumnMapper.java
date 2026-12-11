package top.fzshuai.gen.mapper;

import com.baomidou.mybatisplus.annotation.InterceptorIgnore;
import top.fzshuai.common.mybatis.core.mapper.BaseMapperPlus;
import top.fzshuai.gen.domain.GenTableColumn;

/**
 * 业务字段 数据层
 *
 * @author Lion Li
 */
@InterceptorIgnore(dataPermission = "true", tenantLine = "true")
public interface GenTableColumnMapper extends BaseMapperPlus<GenTableColumn, GenTableColumn> {

}
