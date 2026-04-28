package com.school.service;

import com.school.entity.User;

import java.util.List;

public interface UserService {

    User getUserById(Integer id);

    User getUserByUsername(String username);

    User login(String username, String password);

    List<User> getAllUsers();

    List<User> getUsersByRoleId(Integer roleId);

    List<User> getUsersByClassId(Integer classId);

    List<User> getUsersByCondition(User condition);

    boolean addUser(User user);

    boolean updateUser(User user);

    boolean deleteUser(Integer id);

    boolean updatePassword(Integer id, String password);

    boolean updateStatus(Integer id, Integer status);

    List<User> getStudentsByClassId(Integer classId);

    User getTeacherByClassId(Integer classId);

    int countStudents();

    int countTeachers();

    int countAdmins();
}
