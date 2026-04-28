package com.school.controller;

import com.school.common.Result;
import com.school.entity.LeaveApplication;
import com.school.entity.LeaveType;
import com.school.entity.User;
import com.school.service.LeaveApplicationService;
import com.school.service.LeaveTypeService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;
import java.math.BigDecimal;
import java.util.Date;
import java.util.List;

@Controller
@RequestMapping("/leave")
public class LeaveController {

    @Autowired
    private LeaveApplicationService leaveApplicationService;

    @Autowired
    private LeaveTypeService leaveTypeService;

    @GetMapping("/apply")
    public String applyPage(Model model) {
        List<LeaveType> leaveTypes = leaveTypeService.getByStatus(1);
        model.addAttribute("leaveTypes", leaveTypes);
        return "student/leaveApply";
    }

    @PostMapping("/apply")
    @ResponseBody
    public Result<String> doApply(@RequestParam("typeId") Integer typeId,
                                    @RequestParam("title") String title,
                                    @RequestParam("reason") String reason,
                                    @RequestParam("startDate") @DateTimeFormat(pattern = "yyyy-MM-dd") Date startDate,
                                    @RequestParam("startTime") String startTime,
                                    @RequestParam("endDate") @DateTimeFormat(pattern = "yyyy-MM-dd") Date endDate,
                                    @RequestParam("endTime") String endTime,
                                    @RequestParam("totalDays") BigDecimal totalDays,
                                    HttpSession session) {
        
        User loginUser = (User) session.getAttribute("loginUser");
        if (loginUser == null) {
            return Result.error(401, "请先登录");
        }
        
        if (title == null || title.trim().isEmpty()) {
            return Result.error("请假标题不能为空");
        }
        
        if (reason == null || reason.trim().isEmpty()) {
            return Result.error("请假原因不能为空");
        }
        
        if (startDate == null) {
            return Result.error("开始日期不能为空");
        }
        
        if (endDate == null) {
            return Result.error("结束日期不能为空");
        }
        
        if (endDate.before(startDate)) {
            return Result.error("结束日期不能早于开始日期");
        }
        
        LeaveApplication leave = new LeaveApplication();
        leave.setStudentId(loginUser.getId());
        leave.setTypeId(typeId);
        leave.setTitle(title);
        leave.setReason(reason);
        leave.setStartDate(startDate);
        leave.setStartTime(startTime);
        leave.setEndDate(endDate);
        leave.setEndTime(endTime);
        leave.setTotalDays(totalDays);
        leave.setStatus(0);
        
        boolean success = leaveApplicationService.addLeave(leave);
        
        if (success) {
            return Result.success("请假申请提交成功");
        } else {
            return Result.error("请假申请提交失败");
        }
    }

    @GetMapping("/list")
    public String listPage(@RequestParam(value = "status", required = false) Integer status,
                           Model model,
                           HttpSession session) {
        User loginUser = (User) session.getAttribute("loginUser");
        
        LeaveApplication condition = new LeaveApplication();
        condition.setStudentId(loginUser.getId());
        if (status != null) {
            condition.setStatus(status);
        }
        
        List<LeaveApplication> leaves = leaveApplicationService.getLeavesByCondition(condition);
        
        model.addAttribute("leaves", leaves);
        model.addAttribute("selectedStatus", status);
        
        return "student/leaveList";
    }

    @GetMapping("/detail/{id}")
    public String detailPage(@PathVariable("id") Integer id,
                              Model model) {
        LeaveApplication leave = leaveApplicationService.getLeaveById(id);
        model.addAttribute("leave", leave);
        return "student/leaveDetail";
    }

    @GetMapping("/teacher/list")
    public String teacherListPage(@RequestParam(value = "status", required = false) Integer status,
                                    @RequestParam(value = "studentName", required = false) String studentName,
                                    Model model,
                                    HttpSession session) {
        User loginUser = (User) session.getAttribute("loginUser");
        
        LeaveApplication condition = new LeaveApplication();
        condition.setTeacherId(loginUser.getId());
        if (status != null) {
            condition.setStatus(status);
        }
        if (studentName != null && !studentName.trim().isEmpty()) {
            condition.setStudentName(studentName);
        }
        
        List<LeaveApplication> leaves = leaveApplicationService.getLeavesByCondition(condition);
        
        model.addAttribute("leaves", leaves);
        model.addAttribute("selectedStatus", status);
        model.addAttribute("studentName", studentName);
        
        return "teacher/leaveList";
    }

    @GetMapping("/teacher/detail/{id}")
    public String teacherDetailPage(@PathVariable("id") Integer id,
                                      Model model) {
        LeaveApplication leave = leaveApplicationService.getLeaveById(id);
        model.addAttribute("leave", leave);
        return "teacher/leaveDetail";
    }

    @PostMapping("/teacher/approve")
    @ResponseBody
    public Result<String> approve(@RequestParam("id") Integer id,
                                    @RequestParam("status") Integer status,
                                    @RequestParam(value = "teacherRemark", required = false) String teacherRemark,
                                    HttpSession session) {
        User loginUser = (User) session.getAttribute("loginUser");
        if (loginUser == null) {
            return Result.error(401, "请先登录");
        }
        
        LeaveApplication leave = leaveApplicationService.getLeaveById(id);
        if (leave == null) {
            return Result.error("请假申请不存在");
        }
        
        if (leave.getStatus() != 0) {
            return Result.error("该请假申请已被处理");
        }
        
        boolean success = leaveApplicationService.approveLeave(
                id, loginUser.getId(), teacherRemark, status);
        
        if (success) {
            String message = status == 1 ? "审批通过" : "审批驳回";
            return Result.success(message + "成功");
        } else {
            return Result.error("审批失败");
        }
    }

    @GetMapping("/admin/list")
    public String adminListPage(@RequestParam(value = "status", required = false) Integer status,
                                 @RequestParam(value = "studentName", required = false) String studentName,
                                 @RequestParam(value = "classId", required = false) Integer classId,
                                 Model model) {
        LeaveApplication condition = new LeaveApplication();
        if (status != null) {
            condition.setStatus(status);
        }
        if (studentName != null && !studentName.trim().isEmpty()) {
            condition.setStudentName(studentName);
        }
        if (classId != null) {
            condition.setClassId(classId);
        }
        
        List<LeaveApplication> leaves = leaveApplicationService.getLeavesByCondition(condition);
        
        model.addAttribute("leaves", leaves);
        model.addAttribute("selectedStatus", status);
        model.addAttribute("studentName", studentName);
        model.addAttribute("classId", classId);
        
        return "admin/leaveList";
    }

    @GetMapping("/admin/detail/{id}")
    public String adminDetailPage(@PathVariable("id") Integer id,
                                    Model model) {
        LeaveApplication leave = leaveApplicationService.getLeaveById(id);
        model.addAttribute("leave", leave);
        return "admin/leaveDetail";
    }

    @PostMapping("/admin/delete/{id}")
    @ResponseBody
    public Result<String> delete(@PathVariable("id") Integer id) {
        LeaveApplication leave = leaveApplicationService.getLeaveById(id);
        if (leave == null) {
            return Result.error("请假申请不存在");
        }
        
        boolean success = leaveApplicationService.deleteLeave(id);
        
        if (success) {
            return Result.success("删除成功");
        } else {
            return Result.error("删除失败");
        }
    }
}
