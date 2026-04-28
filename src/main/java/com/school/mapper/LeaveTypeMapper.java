package com.school.mapper;

import com.school.entity.LeaveType;
import org.apache.ibatis.annotations.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface LeaveTypeMapper {

    int deleteByPrimaryKey(Integer id);

    int insert(LeaveType record);

    int insertSelective(LeaveType record);

    LeaveType selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(LeaveType record);

    int updateByPrimaryKey(LeaveType record);

    List<LeaveType> selectAll();

    List<LeaveType> selectByStatus(@Param("status") Integer status);

    LeaveType selectByTypeCode(@Param("typeCode") String typeCode);

    int countByStatus(@Param("status") Integer status);
}
