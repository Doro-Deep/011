package com.school.service.impl;

import com.school.entity.ClassInfo;
import com.school.mapper.ClassInfoMapper;
import com.school.service.ClassInfoService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional
public class ClassInfoServiceImpl implements ClassInfoService {

    @Autowired
    private ClassInfoMapper classInfoMapper;

    @Override
    public ClassInfo getById(Integer id) {
        return classInfoMapper.selectByPrimaryKey(id);
    }

    @Override
    public ClassInfo getByClassCode(String classCode) {
        return classInfoMapper.selectByClassCode(classCode);
    }

    @Override
    public List<ClassInfo> getAll() {
        return classInfoMapper.selectAll();
    }

    @Override
    public List<ClassInfo> getByGrade(String grade) {
        return classInfoMapper.selectByGrade(grade);
    }

    @Override
    public boolean add(ClassInfo classInfo) {
        if (classInfo.getStudentCount() == null) {
            classInfo.setStudentCount(0);
        }
        return classInfoMapper.insertSelective(classInfo) > 0;
    }

    @Override
    public boolean update(ClassInfo classInfo) {
        return classInfoMapper.updateByPrimaryKeySelective(classInfo) > 0;
    }

    @Override
    public boolean delete(Integer id) {
        return classInfoMapper.deleteByPrimaryKey(id) > 0;
    }

    @Override
    public int countAll() {
        return classInfoMapper.countAll();
    }

    @Override
    public boolean updateStudentCount(Integer id, Integer studentCount) {
        return classInfoMapper.updateStudentCount(id, studentCount) > 0;
    }
}
