package com.school.service;

import com.school.entity.LeaveType;

import java.util.List;

public interface LeaveTypeService {

    LeaveType getById(Integer id);

    LeaveType getByTypeCode(String typeCode);

    List<LeaveType> getAll();

    List<LeaveType> getByStatus(Integer status);

    boolean add(LeaveType leaveType);

    boolean update(LeaveType leaveType);

    boolean delete(Integer id);

    int countByStatus(Integer status);
}
