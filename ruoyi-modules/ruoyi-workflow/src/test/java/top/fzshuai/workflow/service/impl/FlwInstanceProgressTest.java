package top.fzshuai.workflow.service.impl;

import top.fzshuai.common.core.exception.ServiceException;
import top.fzshuai.warm.flow.core.service.DefService;
import top.fzshuai.warm.flow.core.service.InsService;
import top.fzshuai.warm.flow.core.service.TaskService;
import top.fzshuai.warm.flow.orm.entity.FlowInstance;
import top.fzshuai.warm.flow.orm.mapper.FlowHisTaskMapper;
import top.fzshuai.warm.flow.orm.mapper.FlowInstanceMapper;
import top.fzshuai.workflow.mapper.FlwCategoryMapper;
import top.fzshuai.workflow.mapper.FlwInstanceMapper;
import top.fzshuai.workflow.service.IFlwTaskService;
import org.junit.jupiter.api.Test;

import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.verifyNoInteractions;
import static org.mockito.Mockito.when;

class FlwInstanceProgressTest {

    @Test
    void instanceIdAloneLoadsProgress() {
        FlowInstanceMapper instanceMapper = mock(FlowInstanceMapper.class);
        FlowHisTaskMapper historyMapper = mock(FlowHisTaskMapper.class);
        IFlwTaskService taskService = mock(IFlwTaskService.class);
        FlwInstanceServiceImpl service = service(instanceMapper, historyMapper, taskService);
        FlowInstance instance = mock(FlowInstance.class);
        when(instance.getId()).thenReturn(12L);
        when(instanceMapper.selectById(12L)).thenReturn(instance);
        when(taskService.selectByInstId(12L)).thenReturn(List.of());
        when(historyMapper.selectList(any())).thenReturn(List.of());

        assertEquals(12L, service.flowHisTaskList(12L, null).get("instanceId"));
        verify(instanceMapper).selectById(12L);
    }

    @Test
    void rejectsMismatchedIdsBeforeLoadingTasks() {
        FlowInstanceMapper instanceMapper = mock(FlowInstanceMapper.class);
        FlowHisTaskMapper historyMapper = mock(FlowHisTaskMapper.class);
        IFlwTaskService taskService = mock(IFlwTaskService.class);
        FlwInstanceServiceImpl service = service(instanceMapper, historyMapper, taskService);
        FlowInstance instance = mock(FlowInstance.class);
        when(instance.getBusinessId()).thenReturn("business-1");
        when(instanceMapper.selectById(12L)).thenReturn(instance);

        assertThrows(ServiceException.class, () -> service.flowHisTaskList(12L, "business-2"));
        verifyNoInteractions(taskService, historyMapper);
    }

    @Test
    void matchingIdsLoadSameInstance() {
        FlowInstanceMapper instanceMapper = mock(FlowInstanceMapper.class);
        FlowHisTaskMapper historyMapper = mock(FlowHisTaskMapper.class);
        IFlwTaskService taskService = mock(IFlwTaskService.class);
        FlwInstanceServiceImpl service = service(instanceMapper, historyMapper, taskService);
        FlowInstance instance = mock(FlowInstance.class);
        when(instance.getId()).thenReturn(12L);
        when(instance.getBusinessId()).thenReturn("business-1");
        when(instanceMapper.selectById(12L)).thenReturn(instance);
        when(taskService.selectByInstId(12L)).thenReturn(List.of());
        when(historyMapper.selectList(any())).thenReturn(List.of());

        assertEquals(12L, service.flowHisTaskList(12L, "business-1").get("instanceId"));
        verify(instanceMapper).selectById(12L);
    }

    private FlwInstanceServiceImpl service(FlowInstanceMapper instanceMapper,
                                           FlowHisTaskMapper historyMapper, IFlwTaskService taskService) {
        return new FlwInstanceServiceImpl(mock(InsService.class), mock(DefService.class),
            mock(TaskService.class), historyMapper, instanceMapper, taskService,
            mock(FlwInstanceMapper.class), mock(FlwCategoryMapper.class));
    }
}
