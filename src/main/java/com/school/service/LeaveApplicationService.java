package com.school.service;

import com.school.entity.LeaveApplication;

import java.util.Date;
import java.util.List;
import java.util.Map;

public interface LeaveApplicationService {

    LeaveApplication getLeaveById(Integer id);

    LeaveApplication getLeaveByLeaveNo(String leaveNo);

    List<LeaveApplication> getAllLeaves();

    List<LeaveApplication> getLeavesByStudentId(Integer studentId);

    List<LeaveApplication> getLeavesByTeacherId(Integer teacherId);

    List<LeaveApplication> getLeavesByStatus(Integer status);

    List<LeaveApplication> getLeavesByCondition(LeaveApplication condition);

    List<LeaveApplication> getPendingLeavesByClassId(Integer classId);

    boolean addLeave(LeaveApplication leave);

    boolean updateLeave(LeaveApplication leave);

    boolean deleteLeave(Integer id);

    boolean approveLeave(Integer id, Integer teacherId, String teacherRemark, Integer status);

    int countByStudentId(Integer studentId);

    int countByStudentIdAndStatus(Integer studentId, Integer status);

    int countByTeacherId(Integer teacherId);

    int countByTeacherIdAndStatus(Integer teacherId, Integer status);

    int countByStatus(Integer status);

    int countAll();

    List<Map<String, Object>> countByType();

    List<Map<String, Object>> countByStatusForChart();

    List<Map<String, Object>> countByMonth(Integer year);

    List<Map<String, Object>> countByClass();

    List<LeaveApplication> getLeavesByDateRange(Date startDate, Date endDate);

    List<LeaveApplication> getLeavesByClassId(Integer classId);

    String generateLeaveNo();
}
