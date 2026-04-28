package com.school.mapper;

import com.school.entity.User;
import org.apache.ibatis.annotations.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface UserMapper {

    int deleteByPrimaryKey(Integer id);

    int insert(User record);

    int insertSelective(User record);

    User selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(User record);

    int updateByPrimaryKey(User record);

    User selectByUsername(@Param("username") String username);

    User selectByUsernameAndPassword(@Param("username") String username, @Param("password") String password);

    List<User> selectAll();

    List<User> selectByRoleId(@Param("roleId") Integer roleId);

    List<User> selectByClassId(@Param("classId") Integer classId);

    List<User> selectByCondition(User condition);

    int countByRoleId(@Param("roleId") Integer roleId);

    int countByClassId(@Param("classId") Integer classId);

    int updatePassword(@Param("id") Integer id, @Param("password") String password);

    int updateStatus(@Param("id") Integer id, @Param("status") Integer status);

    List<User> selectStudentsByClassId(@Param("classId") Integer classId);

    User selectTeacherByClassId(@Param("classId") Integer classId);
}
