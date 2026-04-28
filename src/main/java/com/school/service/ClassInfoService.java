package com.school.service;

import com.school.entity.ClassInfo;

import java.util.List;

public interface ClassInfoService {

    ClassInfo getById(Integer id);

    ClassInfo getByClassCode(String classCode);

    List<ClassInfo> getAll();

    List<ClassInfo> getByGrade(String grade);

    boolean add(ClassInfo classInfo);

    boolean update(ClassInfo classInfo);

    boolean delete(Integer id);

    int countAll();

    boolean updateStudentCount(Integer id, Integer studentCount);
}
