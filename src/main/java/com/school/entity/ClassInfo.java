package com.school.entity;

import java.io.Serializable;
import java.util.Date;

public class ClassInfo implements Serializable {

    private static final long serialVersionUID = 1L;

    private Integer id;
    private String className;
    private String classCode;
    private String grade;
    private String major;
    private Integer studentCount;
    private Date createTime;
    private Date updateTime;

    public ClassInfo() {
    }

    public ClassInfo(Integer id, String className, String classCode, String grade, String major) {
        this.id = id;
        this.className = className;
        this.classCode = classCode;
        this.grade = grade;
        this.major = major;
    }

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public String getClassName() {
        return className;
    }

    public void setClassName(String className) {
        this.className = className;
    }

    public String getClassCode() {
        return classCode;
    }

    public void setClassCode(String classCode) {
        this.classCode = classCode;
    }

    public String getGrade() {
        return grade;
    }

    public void setGrade(String grade) {
        this.grade = grade;
    }

    public String getMajor() {
        return major;
    }

    public void setMajor(String major) {
        this.major = major;
    }

    public Integer getStudentCount() {
        return studentCount;
    }

    public void setStudentCount(Integer studentCount) {
        this.studentCount = studentCount;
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

    @Override
    public String toString() {
        return "ClassInfo{" +
                "id=" + id +
                ", className='" + className + '\'' +
                ", classCode='" + classCode + '\'' +
                ", grade='" + grade + '\'' +
                ", major='" + major + '\'' +
                ", studentCount=" + studentCount +
                ", createTime=" + createTime +
                ", updateTime=" + updateTime +
                '}';
    }
}
