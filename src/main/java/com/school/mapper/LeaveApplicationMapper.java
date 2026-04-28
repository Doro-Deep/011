package com.school.mapper;

import com.school.entity.LeaveApplication;
import org.apache.ibatis.annotations.Param;
import org.springframework.stereotype.Repository;

import java.util.Date;
import java.util.List;
import java.util.Map;

@Repository
public interface LeaveApplicationMapper {

    int deleteByPrimaryKey(Integer id);

    int insert(LeaveApplication record);

    int insertSelective(LeaveApplication record);

    LeaveApplication selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(LeaveApplication record);

    int updateByPrimaryKey(LeaveApplication record);

    List<LeaveApplication> selectAll();

    List<LeaveApplication> selectByStudentId(@Param("studentId") Integer studentId);

    List<LeaveApplication> selectByTeacherId(@Param("teacherId") Integer teacherId);

    List<LeaveApplication> selectByStatus(@Param("status") Integer status);

    List<LeaveApplication> selectByCondition(LeaveApplication condition);

    List<LeaveApplication> selectPendingByClassId(@Param("classId") Integer classId);

    int countByStudentId(@Param("studentId") Integer studentId);

    int countByStudentIdAndStatus(@Param("studentId") Integer studentId, @Param("status") Integer status);

    int countByTeacherId(@Param("teacherId") Integer teacherId);

    int countByTeacherIdAndStatus(@Param("teacherId") Integer teacherId, @Param("status") Integer status);

    int countByStatus(@Param("status") Integer status);

    int countAll();

    int approve(@Param("id") Integer id, @Param("teacherId") Integer teacherId, 
                @Param("teacherRemark") String teacherRemark, @Param("status") Integer status);

    LeaveApplication selectByLeaveNo(@Param("leaveNo") String leaveNo);

    List<Map<String, Object>> countByType();

    List<Map<String, Object>> countByStatus();

    List<Map<String, Object>> countByMonth(@Param("year") Integer year);

    List<Map<String, Object>> countByClass();

    List<LeaveApplication> selectByDateRange(@Param("startDate") Date startDate, @Param("endDate") Date endDate);

    List<LeaveApplication> selectByClassId(@Param("classId") Integer classId);
}
