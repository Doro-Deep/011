package com.school.controller;

import com.school.common.Result;
import com.school.entity.ClassInfo;
import com.school.entity.User;
import com.school.service.ClassInfoService;
import com.school.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
@RequestMapping("/admin")
public class AdminController {

    @Autowired
    private UserService userService;

    @Autowired
    private ClassInfoService classInfoService;

    @GetMapping("/user/list")
    public String userListPage(@RequestParam(value = "roleId", required = false) Integer roleId,
                                @RequestParam(value = "classId", required = false) Integer classId,
                                @RequestParam(value = "keyword", required = false) String keyword,
                                Model model) {
        User condition = new User();
        if (roleId != null) {
            condition.setRoleId(roleId);
        }
        if (classId != null) {
            condition.setClassId(classId);
        }
        if (keyword != null && !keyword.trim().isEmpty()) {
            condition.setKeyword(keyword.trim());
        }
        
        List<User> users = userService.getUsersByCondition(condition);
        List<ClassInfo> classes = classInfoService.getAll();
        
        model.addAttribute("users", users);
        model.addAttribute("classes", classes);
        model.addAttribute("selectedRoleId", roleId);
        model.addAttribute("selectedClassId", classId);
        model.addAttribute("keyword", keyword);
        
        return "admin/userList";
    }

    @GetMapping("/user/add")
    public String userAddPage(Model model) {
        List<ClassInfo> classes = classInfoService.getAll();
        model.addAttribute("classes", classes);
        return "admin/userAdd";
    }

    @PostMapping("/user/add")
    @ResponseBody
    public Result<String> userAdd(@RequestParam("username") String username,
                                   @RequestParam("password") String password,
                                   @RequestParam("realName") String realName,
                                   @RequestParam(value = "gender", required = false) Integer gender,
                                   @RequestParam(value = "phone", required = false) String phone,
                                   @RequestParam(value = "email", required = false) String email,
                                   @RequestParam("roleId") Integer roleId,
                                   @RequestParam(value = "classId", required = false) Integer classId) {
        
        if (username == null || username.trim().isEmpty()) {
            return Result.error("用户名不能为空");
        }
        
        if (password == null || password.trim().isEmpty()) {
            return Result.error("密码不能为空");
        }
        
        if (realName == null || realName.trim().isEmpty()) {
            return Result.error("姓名不能为空");
        }
        
        if (roleId == null) {
            return Result.error("请选择角色");
        }
        
        User existUser = userService.getUserByUsername(username);
        if (existUser != null) {
            return Result.error("用户名已存在");
        }
        
        User user = new User();
        user.setUsername(username);
        user.setPassword(password);
        user.setRealName(realName);
        user.setGender(gender != null ? gender : 0);
        user.setPhone(phone);
        user.setEmail(email);
        user.setRoleId(roleId);
        user.setClassId(classId);
        user.setStatus(1);
        
        boolean success = userService.addUser(user);
        
        if (success) {
            return Result.success("用户添加成功");
        } else {
            return Result.error("用户添加失败");
        }
    }

    @GetMapping("/user/edit/{id}")
    public String userEditPage(@PathVariable("id") Integer id,
                                Model model) {
        User user = userService.getUserById(id);
        List<ClassInfo> classes = classInfoService.getAll();
        
        model.addAttribute("user", user);
        model.addAttribute("classes", classes);
        
        return "admin/userEdit";
    }

    @PostMapping("/user/edit")
    @ResponseBody
    public Result<String> userEdit(@RequestParam("id") Integer id,
                                    @RequestParam("realName") String realName,
                                    @RequestParam(value = "gender", required = false) Integer gender,
                                    @RequestParam(value = "phone", required = false) String phone,
                                    @RequestParam(value = "email", required = false) String email,
                                    @RequestParam("roleId") Integer roleId,
                                    @RequestParam(value = "classId", required = false) Integer classId) {
        
        if (realName == null || realName.trim().isEmpty()) {
            return Result.error("姓名不能为空");
        }
        
        if (roleId == null) {
            return Result.error("请选择角色");
        }
        
        User user = userService.getUserById(id);
        if (user == null) {
            return Result.error("用户不存在");
        }
        
        user.setRealName(realName);
        if (gender != null) {
            user.setGender(gender);
        }
        user.setPhone(phone);
        user.setEmail(email);
        user.setRoleId(roleId);
        user.setClassId(classId);
        
        boolean success = userService.updateUser(user);
        
        if (success) {
            return Result.success("用户信息修改成功");
        } else {
            return Result.error("用户信息修改失败");
        }
    }

    @PostMapping("/user/delete/{id}")
    @ResponseBody
    public Result<String> userDelete(@PathVariable("id") Integer id) {
        User user = userService.getUserById(id);
        if (user == null) {
            return Result.error("用户不存在");
        }
        
        if ("admin".equals(user.getRoleCode())) {
            return Result.error("管理员角色不能删除");
        }
        
        boolean success = userService.deleteUser(id);
        
        if (success) {
            return Result.success("用户删除成功");
        } else {
            return Result.error("用户删除失败");
        }
    }

    @PostMapping("/user/resetPassword/{id}")
    @ResponseBody
    public Result<String> resetPassword(@PathVariable("id") Integer id) {
        User user = userService.getUserById(id);
        if (user == null) {
            return Result.error("用户不存在");
        }
        
        String defaultPassword = "123456";
        boolean success = userService.updatePassword(id, defaultPassword);
        
        if (success) {
            return Result.success("密码重置成功");
        } else {
            return Result.error("密码重置失败");
        }
    }

    @GetMapping("/class/list")
    public String classListPage(Model model) {
        List<ClassInfo> classes = classInfoService.getAll();
        model.addAttribute("classes", classes);
        return "admin/classList";
    }

    @GetMapping("/class/add")
    public String classAddPage() {
        return "admin/classAdd";
    }

    @PostMapping("/class/add")
    @ResponseBody
    public Result<String> classAdd(@RequestParam("className") String className,
                                    @RequestParam("classCode") String classCode,
                                    @RequestParam("grade") String grade,
                                    @RequestParam("major") String major) {
        
        if (className == null || className.trim().isEmpty()) {
            return Result.error("班级名称不能为空");
        }
        
        if (classCode == null || classCode.trim().isEmpty()) {
            return Result.error("班级代码不能为空");
        }
        
        ClassInfo existClass = classInfoService.getByClassCode(classCode);
        if (existClass != null) {
            return Result.error("班级代码已存在");
        }
        
        ClassInfo classInfo = new ClassInfo();
        classInfo.setClassName(className);
        classInfo.setClassCode(classCode);
        classInfo.setGrade(grade);
        classInfo.setMajor(major);
        classInfo.setStudentCount(0);
        
        boolean success = classInfoService.add(classInfo);
        
        if (success) {
            return Result.success("班级添加成功");
        } else {
            return Result.error("班级添加失败");
        }
    }

    @GetMapping("/class/edit/{id}")
    public String classEditPage(@PathVariable("id") Integer id,
                                 Model model) {
        ClassInfo classInfo = classInfoService.getById(id);
        model.addAttribute("classInfo", classInfo);
        return "admin/classEdit";
    }

    @PostMapping("/class/edit")
    @ResponseBody
    public Result<String> classEdit(@RequestParam("id") Integer id,
                                     @RequestParam("className") String className,
                                     @RequestParam("classCode") String classCode,
                                     @RequestParam("grade") String grade,
                                     @RequestParam("major") String major) {
        
        if (className == null || className.trim().isEmpty()) {
            return Result.error("班级名称不能为空");
        }
        
        if (classCode == null || classCode.trim().isEmpty()) {
            return Result.error("班级代码不能为空");
        }
        
        ClassInfo classInfo = classInfoService.getById(id);
        if (classInfo == null) {
            return Result.error("班级不存在");
        }
        
        ClassInfo existClass = classInfoService.getByClassCode(classCode);
        if (existClass != null && !existClass.getId().equals(id)) {
            return Result.error("班级代码已存在");
        }
        
        classInfo.setClassName(className);
        classInfo.setClassCode(classCode);
        classInfo.setGrade(grade);
        classInfo.setMajor(major);
        
        boolean success = classInfoService.update(classInfo);
        
        if (success) {
            return Result.success("班级信息修改成功");
        } else {
            return Result.error("班级信息修改失败");
        }
    }

    @PostMapping("/class/delete/{id}")
    @ResponseBody
    public Result<String> classDelete(@PathVariable("id") Integer id) {
        ClassInfo classInfo = classInfoService.getById(id);
        if (classInfo == null) {
            return Result.error("班级不存在");
        }
        
        List<User> users = userService.getUsersByClassId(id);
        if (users != null && !users.isEmpty()) {
            return Result.error("该班级下还有用户，不能删除");
        }
        
        boolean success = classInfoService.delete(id);
        
        if (success) {
            return Result.success("班级删除成功");
        } else {
            return Result.error("班级删除失败");
        }
    }
}
