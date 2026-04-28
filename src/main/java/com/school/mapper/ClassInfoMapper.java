package com.school.mapper;

import com.school.entity.ClassInfo;
import org.apache.ibatis.annotations.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface ClassInfoMapper {

    int deleteByPrimaryKey(Integer id);

    int insert(ClassInfo record);

    int insertSelective(ClassInfo record);

    ClassInfo selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(ClassInfo record);

    int updateByPrimaryKey(ClassInfo record);

    List<ClassInfo> selectAll();

    ClassInfo selectByClassCode(@Param("classCode") String classCode);

    List<ClassInfo> selectByGrade(@Param("grade") String grade);

    int countAll();

    int updateStudentCount(@Param("id") Integer id, @Param("studentCount") Integer studentCount);
}
