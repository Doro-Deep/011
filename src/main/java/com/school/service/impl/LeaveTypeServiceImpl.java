package com.school.service.impl;

import com.school.entity.LeaveType;
import com.school.mapper.LeaveTypeMapper;
import com.school.service.LeaveTypeService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional
public class LeaveTypeServiceImpl implements LeaveTypeService {

    @Autowired
    private LeaveTypeMapper leaveTypeMapper;

    @Override
    public LeaveType getById(Integer id) {
        return leaveTypeMapper.selectByPrimaryKey(id);
    }

    @Override
    public LeaveType getByTypeCode(String typeCode) {
        return leaveTypeMapper.selectByTypeCode(typeCode);
    }

    @Override
    public List<LeaveType> getAll() {
        return leaveTypeMapper.selectAll();
    }

    @Override
    public List<LeaveType> getByStatus(Integer status) {
        return leaveTypeMapper.selectByStatus(status);
    }

    @Override
    public boolean add(LeaveType leaveType) {
        if (leaveType.getStatus() == null) {
            leaveType.setStatus(1);
        }
        if (leaveType.getSort() == null) {
            leaveType.setSort(0);
        }
        return leaveTypeMapper.insertSelective(leaveType) > 0;
    }

    @Override
    public boolean update(LeaveType leaveType) {
        return leaveTypeMapper.updateByPrimaryKeySelective(leaveType) > 0;
    }

    @Override
    public boolean delete(Integer id) {
        return leaveTypeMapper.deleteByPrimaryKey(id) > 0;
    }

    @Override
    public int countByStatus(Integer status) {
        return leaveTypeMapper.countByStatus(status);
    }
}
