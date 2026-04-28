package com.school.service.impl;

import com.school.entity.User;
import com.school.mapper.UserMapper;
import com.school.service.UserService;
import org.apache.commons.codec.digest.DigestUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional
public class UserServiceImpl implements UserService {

    @Autowired
    private UserMapper userMapper;

    @Override
    public User getUserById(Integer id) {
        return userMapper.selectByPrimaryKey(id);
    }

    @Override
    public User getUserByUsername(String username) {
        return userMapper.selectByUsername(username);
    }

    @Override
    public User login(String username, String password) {
        String md5Password = DigestUtils.md5Hex(password);
        return userMapper.selectByUsernameAndPassword(username, md5Password);
    }

    @Override
    public List<User> getAllUsers() {
        return userMapper.selectAll();
    }

    @Override
    public List<User> getUsersByRoleId(Integer roleId) {
        return userMapper.selectByRoleId(roleId);
    }

    @Override
    public List<User> getUsersByClassId(Integer classId) {
        return userMapper.selectByClassId(classId);
    }

    @Override
    public List<User> getUsersByCondition(User condition) {
        return userMapper.selectByCondition(condition);
    }

    @Override
    public boolean addUser(User user) {
        if (user.getPassword() != null && user.getPassword().length() != 32) {
            user.setPassword(DigestUtils.md5Hex(user.getPassword()));
        }
        if (user.getStatus() == null) {
            user.setStatus(1);
        }
        return userMapper.insertSelective(user) > 0;
    }

    @Override
    public boolean updateUser(User user) {
        return userMapper.updateByPrimaryKeySelective(user) > 0;
    }

    @Override
    public boolean deleteUser(Integer id) {
        return userMapper.deleteByPrimaryKey(id) > 0;
    }

    @Override
    public boolean updatePassword(Integer id, String password) {
        String md5Password = DigestUtils.md5Hex(password);
        return userMapper.updatePassword(id, md5Password) > 0;
    }

    @Override
    public boolean updateStatus(Integer id, Integer status) {
        return userMapper.updateStatus(id, status) > 0;
    }

    @Override
    public List<User> getStudentsByClassId(Integer classId) {
        return userMapper.selectStudentsByClassId(classId);
    }

    @Override
    public User getTeacherByClassId(Integer classId) {
        return userMapper.selectTeacherByClassId(classId);
    }

    @Override
    public int countStudents() {
        return userMapper.countByRoleId(1);
    }

    @Override
    public int countTeachers() {
        return userMapper.countByRoleId(2);
    }

    @Override
    public int countAdmins() {
        return userMapper.countByRoleId(3);
    }
}
