package com.school.entity;

import java.io.Serializable;
import java.math.BigDecimal;
import java.util.Date;

public class LeaveApplication implements Serializable {

    private static final long serialVersionUID = 1L;

    private Integer id;
    private String leaveNo;
    private Integer studentId;
    private Integer typeId;
    private String title;
    private String reason;
    private Date startDate;
    private String startTime;
    private Date endDate;
    private String endTime;
    private BigDecimal totalDays;
    private Integer status;
    private Integer teacherId;
    private String teacherRemark;
    private Date approveTime;
    private String attachmentUrl;
    private Date createTime;
    private Date updateTime;

    private String studentName;
    private String studentUsername;
    private String studentPhone;
    private Integer classId;
    private String className;
    private String typeName;
    private String teacherName;

    public LeaveApplication() {
    }

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public String getLeaveNo() {
        return leaveNo;
    }

    public void setLeaveNo(String leaveNo) {
        this.leaveNo = leaveNo;
    }

    public Integer getStudentId() {
        return studentId;
    }

    public void setStudentId(Integer studentId) {
        this.studentId = studentId;
    }

    public Integer getTypeId() {
        return typeId;
    }

    public void setTypeId(Integer typeId) {
        this.typeId = typeId;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getReason() {
        return reason;
    }

    public void setReason(String reason) {
        this.reason = reason;
    }

    public Date getStartDate() {
        return startDate;
    }

    public void setStartDate(Date startDate) {
        this.startDate = startDate;
    }

    public String getStartTime() {
        return startTime;
    }

    public void setStartTime(String startTime) {
        this.startTime = startTime;
    }

    public Date getEndDate() {
        return endDate;
    }

    public void setEndDate(Date endDate) {
        this.endDate = endDate;
    }

    public String getEndTime() {
        return endTime;
    }

    public void setEndTime(String endTime) {
        this.endTime = endTime;
    }

    public BigDecimal getTotalDays() {
        return totalDays;
    }

    public void setTotalDays(BigDecimal totalDays) {
        this.totalDays = totalDays;
    }

    public Integer getStatus() {
        return status;
    }

    public void setStatus(Integer status) {
        this.status = status;
    }

    public Integer getTeacherId() {
        return teacherId;
    }

    public void setTeacherId(Integer teacherId) {
        this.teacherId = teacherId;
    }

    public String getTeacherRemark() {
        return teacherRemark;
    }

    public void setTeacherRemark(String teacherRemark) {
        this.teacherRemark = teacherRemark;
    }

    public Date getApproveTime() {
        return approveTime;
    }

    public void setApproveTime(Date approveTime) {
        this.approveTime = approveTime;
    }

    public String getAttachmentUrl() {
        return attachmentUrl;
    }

    public void setAttachmentUrl(String attachmentUrl) {
        this.attachmentUrl = attachmentUrl;
    }

    public Date getCreateTime() {
        return createTime;
    }

    public void setCreateTime(Date createTime) {
        this.createTime = createTime;
    }

    public Date getUpdateTime() {
        return updateTime;
    }

    public void setUpdateTime(Date updateTime) {
        this.updateTime = updateTime;
    }

    public String getStudentName() {
        return studentName;
    }

    public void setStudentName(String studentName) {
        this.studentName = studentName;
    }

    public String getStudentUsername() {
        return studentUsername;
    }

    public void setStudentUsername(String studentUsername) {
        this.studentUsername = studentUsername;
    }

    public String getStudentPhone() {
        return studentPhone;
    }

    public void setStudentPhone(String studentPhone) {
        this.studentPhone = studentPhone;
    }

    public Integer getClassId() {
        return classId;
    }

    public void setClassId(Integer classId) {
        this.classId = classId;
    }

    public String getClassName() {
        return className;
    }

    public void setClassName(String className) {
        this.className = className;
    }

    public String getTypeName() {
        return typeName;
    }

    public void setTypeName(String typeName) {
        this.typeName = typeName;
    }

    public String getTeacherName() {
        return teacherName;
    }

    public void setTeacherName(String teacherName) {
        this.teacherName = teacherName;
    }

    public String getStatusText() {
        if (status == null) {
            return "未知";
        }
        switch (status) {
            case 0:
                return "待审核";
            case 1:
                return "已通过";
            case 2:
                return "已驳回";
            default:
                return "未知";
        }
    }

    public String getStatusClass() {
        if (status == null) {
            return "text-secondary";
        }
        switch (status) {
            case 0:
                return "text-warning";
            case 1:
                return "text-success";
            case 2:
                return "text-danger";
            default:
                return "text-secondary";
        }
    }

    @Override
    public String toString() {
        return "LeaveApplication{" +
                "id=" + id +
                ", leaveNo='" + leaveNo + '\'' +
                ", studentId=" + studentId +
                ", typeId=" + typeId +
                ", title='" + title + '\'' +
                ", reason='" + reason + '\'' +
                ", startDate=" + startDate +
                ", startTime='" + startTime + '\'' +
                ", endDate=" + endDate +
                ", endTime='" + endTime + '\'' +
                ", totalDays=" + totalDays +
                ", status=" + status +
                ", teacherId=" + teacherId +
                ", teacherRemark='" + teacherRemark + '\'' +
                ", approveTime=" + approveTime +
                ", attachmentUrl='" + attachmentUrl + '\'' +
                ", createTime=" + createTime +
                ", updateTime=" + updateTime +
                ", studentName='" + studentName + '\'' +
                ", className='" + className + '\'' +
                ", typeName='" + typeName + '\'' +
                ", teacherName='" + teacherName + '\'' +
                '}';
    }
}
