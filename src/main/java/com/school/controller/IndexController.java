package com.school.controller;

import com.school.entity.LeaveApplication;
import com.school.entity.User;
import com.school.service.LeaveApplicationService;
import com.school.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import javax.servlet.http.HttpSession;
import java.util.List;
import java.util.Map;

@Controller
public class IndexController {

    @Autowired
    private UserService userService;

    @Autowired
    private LeaveApplicationService leaveApplicationService;

    @GetMapping("/index")
    public String index(HttpSession session, Model model) {
        User loginUser = (User) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }

        String roleCode = loginUser.getRoleCode();
        
        if ("student".equals(roleCode)) {
            return "redirect:/student/index";
        } else if ("teacher".equals(roleCode)) {
            return "redirect:/teacher/index";
        } else if ("admin".equals(roleCode)) {
            return "redirect:/admin/index";
        }
        
        return "login";
    }

    @GetMapping("/student/index")
    public String studentIndex(HttpSession session, Model model) {
        User loginUser = (User) session.getAttribute("loginUser");
        
        int totalLeaves = leaveApplicationService.countByStudentId(loginUser.getId());
        int pendingLeaves = leaveApplicationService.countByStudentIdAndStatus(loginUser.getId(), 0);
        int approvedLeaves = leaveApplicationService.countByStudentIdAndStatus(loginUser.getId(), 1);
        int rejectedLeaves = leaveApplicationService.countByStudentIdAndStatus(loginUser.getId(), 2);
        
        List<LeaveApplication> recentLeaves = leaveApplicationService.getLeavesByStudentId(loginUser.getId());
        if (recentLeaves != null && recentLeaves.size() > 5) {
            recentLeaves = recentLeaves.subList(0, 5);
        }
        
        model.addAttribute("totalLeaves", totalLeaves);
        model.addAttribute("pendingLeaves", pendingLeaves);
        model.addAttribute("approvedLeaves", approvedLeaves);
        model.addAttribute("rejectedLeaves", rejectedLeaves);
        model.addAttribute("recentLeaves", recentLeaves);
        
        return "student/index";
    }

    @GetMapping("/teacher/index")
    public String teacherIndex(HttpSession session, Model model) {
        User loginUser = (User) session.getAttribute("loginUser");
        
        int totalLeaves = leaveApplicationService.countByTeacherId(loginUser.getId());
        int pendingLeaves = leaveApplicationService.countByTeacherIdAndStatus(loginUser.getId(), 0);
        int approvedLeaves = leaveApplicationService.countByTeacherIdAndStatus(loginUser.getId(), 1);
        int rejectedLeaves = leaveApplicationService.countByTeacherIdAndStatus(loginUser.getId(), 2);
        
        List<LeaveApplication> pendingList = leaveApplicationService.getLeavesByCondition(
                createCondition(loginUser.getId(), 0));
        if (pendingList != null && pendingList.size() > 10) {
            pendingList = pendingList.subList(0, 10);
        }
        
        model.addAttribute("totalLeaves", totalLeaves);
        model.addAttribute("pendingLeaves", pendingLeaves);
        model.addAttribute("approvedLeaves", approvedLeaves);
        model.addAttribute("rejectedLeaves", rejectedLeaves);
        model.addAttribute("pendingList", pendingList);
        
        return "teacher/index";
    }

    @GetMapping("/admin/index")
    public String adminIndex(HttpSession session, Model model) {
        int totalUsers = userService.countStudents() + userService.countTeachers() + userService.countAdmins();
        int totalStudents = userService.countStudents();
        int totalTeachers = userService.countTeachers();
        int totalAdmins = userService.countAdmins();
        
        int totalLeaves = leaveApplicationService.countAll();
        int pendingLeaves = leaveApplicationService.countByStatus(0);
        int approvedLeaves = leaveApplicationService.countByStatus(1);
        int rejectedLeaves = leaveApplicationService.countByStatus(2);
        
        List<Map<String, Object>> leaveTypeStats = leaveApplicationService.countByType();
        List<Map<String, Object>> leaveStatusStats = leaveApplicationService.countByStatusForChart();
        List<Map<String, Object>> leaveClassStats = leaveApplicationService.countByClass();
        
        List<LeaveApplication> recentLeaves = leaveApplicationService.getAllLeaves();
        if (recentLeaves != null && recentLeaves.size() > 10) {
            recentLeaves = recentLeaves.subList(0, 10);
        }
        
        model.addAttribute("totalUsers", totalUsers);
        model.addAttribute("totalStudents", totalStudents);
        model.addAttribute("totalTeachers", totalTeachers);
        model.addAttribute("totalAdmins", totalAdmins);
        
        model.addAttribute("totalLeaves", totalLeaves);
        model.addAttribute("pendingLeaves", pendingLeaves);
        model.addAttribute("approvedLeaves", approvedLeaves);
        model.addAttribute("rejectedLeaves", rejectedLeaves);
        
        model.addAttribute("leaveTypeStats", leaveTypeStats);
        model.addAttribute("leaveStatusStats", leaveStatusStats);
        model.addAttribute("leaveClassStats", leaveClassStats);
        model.addAttribute("recentLeaves", recentLeaves);
        
        return "admin/index";
    }

    private LeaveApplication createCondition(Integer teacherId, Integer status) {
        LeaveApplication condition = new LeaveApplication();
        condition.setTeacherId(teacherId);
        condition.setStatus(status);
        return condition;
    }
}
