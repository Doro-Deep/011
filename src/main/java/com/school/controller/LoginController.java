package com.school.controller;

import com.school.common.Result;
import com.school.entity.User;
import com.school.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;

@Controller
public class LoginController {

    @Autowired
    private UserService userService;

    @GetMapping("/login")
    public String loginPage() {
        return "login";
    }

    @PostMapping("/doLogin")
    @ResponseBody
    public Result<User> doLogin(@RequestParam("username") String username,
                                  @RequestParam("password") String password,
                                  HttpSession session) {
        
        if (username == null || username.trim().isEmpty()) {
            return Result.error("用户名不能为空");
        }
        
        if (password == null || password.trim().isEmpty()) {
            return Result.error("密码不能为空");
        }
        
        User user = userService.login(username, password);
        
        if (user == null) {
            return Result.error("用户名或密码错误");
        }
        
        if (user.getStatus() != 1) {
            return Result.error("账号已被禁用，请联系管理员");
        }
        
        session.setAttribute("loginUser", user);
        session.setAttribute("userId", user.getId());
        session.setAttribute("roleCode", user.getRoleCode());
        
        return Result.success("登录成功", user);
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }

    @GetMapping("/changePassword")
    public String changePasswordPage() {
        return "changePassword";
    }

    @PostMapping("/doChangePassword")
    @ResponseBody
    public Result<String> doChangePassword(@RequestParam("oldPassword") String oldPassword,
                                             @RequestParam("newPassword") String newPassword,
                                             @RequestParam("confirmPassword") String confirmPassword,
                                             HttpSession session) {
        
        User loginUser = (User) session.getAttribute("loginUser");
        if (loginUser == null) {
            return Result.error(401, "请先登录");
        }
        
        if (oldPassword == null || oldPassword.trim().isEmpty()) {
            return Result.error("原密码不能为空");
        }
        
        if (newPassword == null || newPassword.trim().isEmpty()) {
            return Result.error("新密码不能为空");
        }
        
        if (confirmPassword == null || confirmPassword.trim().isEmpty()) {
            return Result.error("确认密码不能为空");
        }
        
        if (!newPassword.equals(confirmPassword)) {
            return Result.error("两次输入的密码不一致");
        }
        
        if (newPassword.length() < 6) {
            return Result.error("密码长度不能少于6位");
        }
        
        User dbUser = userService.getUserById(loginUser.getId());
        if (dbUser == null) {
            return Result.error("用户不存在");
        }
        
        User verifyUser = userService.login(dbUser.getUsername(), oldPassword);
        if (verifyUser == null) {
            return Result.error("原密码错误");
        }
        
        boolean success = userService.updatePassword(loginUser.getId(), newPassword);
        if (success) {
            return Result.success("密码修改成功，请重新登录");
        } else {
            return Result.error("密码修改失败");
        }
    }
}
