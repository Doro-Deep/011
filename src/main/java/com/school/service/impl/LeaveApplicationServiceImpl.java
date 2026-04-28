package com.school.service.impl;

import com.school.entity.LeaveApplication;
import com.school.mapper.LeaveApplicationMapper;
import com.school.service.LeaveApplicationService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import java.util.Map;

@Service
@Transactional
public class LeaveApplicationServiceImpl implements LeaveApplicationService {

    @Autowired
    private LeaveApplicationMapper leaveApplicationMapper;

    private static final SimpleDateFormat DATE_FORMAT = new SimpleDateFormat("yyyyMMdd");
    private static final Object LOCK = new Object();

    @Override
    public LeaveApplication getLeaveById(Integer id) {
        return leaveApplicationMapper.selectByPrimaryKey(id);
    }

    @Override
    public LeaveApplication getLeaveByLeaveNo(String leaveNo) {
        return leaveApplicationMapper.selectByLeaveNo(leaveNo);
    }

    @Override
    public List<LeaveApplication> getAllLeaves() {
        return leaveApplicationMapper.selectAll();
    }

    @Override
    public List<LeaveApplication> getLeavesByStudentId(Integer studentId) {
        return leaveApplicationMapper.selectByStudentId(studentId);
    }

    @Override
    public List<LeaveApplication> getLeavesByTeacherId(Integer teacherId) {
        return leaveApplicationMapper.selectByTeacherId(teacherId);
    }

    @Override
    public List<LeaveApplication> getLeavesByStatus(Integer status) {
        return leaveApplicationMapper.selectByStatus(status);
    }

    @Override
    public List<LeaveApplication> getLeavesByCondition(LeaveApplication condition) {
        return leaveApplicationMapper.selectByCondition(condition);
    }

    @Override
    public List<LeaveApplication> getPendingLeavesByClassId(Integer classId) {
        return leaveApplicationMapper.selectPendingByClassId(classId);
    }

    @Override
    public boolean addLeave(LeaveApplication leave) {
        if (leave.getLeaveNo() == null || leave.getLeaveNo().isEmpty()) {
            leave.setLeaveNo(generateLeaveNo());
        }
        if (leave.getStatus() == null) {
            leave.setStatus(0);
        }
        return leaveApplicationMapper.insertSelective(leave) > 0;
    }

    @Override
    public boolean updateLeave(LeaveApplication leave) {
        return leaveApplicationMapper.updateByPrimaryKeySelective(leave) > 0;
    }

    @Override
    public boolean deleteLeave(Integer id) {
        return leaveApplicationMapper.deleteByPrimaryKey(id) > 0;
    }

    @Override
    public boolean approveLeave(Integer id, Integer teacherId, String teacherRemark, Integer status) {
        return leaveApplicationMapper.approve(id, teacherId, teacherRemark, status) > 0;
    }

    @Override
    public int countByStudentId(Integer studentId) {
        return leaveApplicationMapper.countByStudentId(studentId);
    }

    @Override
    public int countByStudentIdAndStatus(Integer studentId, Integer status) {
        return leaveApplicationMapper.countByStudentIdAndStatus(studentId, status);
    }

    @Override
    public int countByTeacherId(Integer teacherId) {
        return leaveApplicationMapper.countByTeacherId(teacherId);
    }

    @Override
    public int countByTeacherIdAndStatus(Integer teacherId, Integer status) {
        return leaveApplicationMapper.countByTeacherIdAndStatus(teacherId, status);
    }

    @Override
    public int countByStatus(Integer status) {
        return leaveApplicationMapper.countByStatus(status);
    }

    @Override
    public int countAll() {
        return leaveApplicationMapper.countAll();
    }

    @Override
    public List<Map<String, Object>> countByType() {
        return leaveApplicationMapper.countByType();
    }

    @Override
    public List<Map<String, Object>> countByStatusForChart() {
        return leaveApplicationMapper.countByStatus();
    }

    @Override
    public List<Map<String, Object>> countByMonth(Integer year) {
        return leaveApplicationMapper.countByMonth(year);
    }

    @Override
    public List<Map<String, Object>> countByClass() {
        return leaveApplicationMapper.countByClass();
    }

    @Override
    public List<LeaveApplication> getLeavesByDateRange(Date startDate, Date endDate) {
        return leaveApplicationMapper.selectByDateRange(startDate, endDate);
    }

    @Override
    public List<LeaveApplication> getLeavesByClassId(Integer classId) {
        return leaveApplicationMapper.selectByClassId(classId);
    }

    @Override
    public String generateLeaveNo() {
        synchronized (LOCK) {
            String datePart = DATE_FORMAT.format(new Date());
            String prefix = "LEAVE" + datePart;
            LeaveApplication lastLeave = leaveApplicationMapper.selectByLeaveNo(prefix + "9999");
            if (lastLeave == null) {
                return prefix + "0001";
            }
            String lastNo = lastLeave.getLeaveNo();
            String seqPart = lastNo.substring(lastNo.length() - 4);
            int seq = Integer.parseInt(seqPart) + 1;
            return prefix + String.format("%04d", seq);
        }
    }
}
