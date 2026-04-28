package com.school.entity;

import java.io.Serializable;
import java.util.Date;

public class LeaveType implements Serializable {

    private static final long serialVersionUID = 1L;

    private Integer id;
    private String typeName;
    private String typeCode;
    private Integer maxDays;
    private String description;
    private Integer sort;
    private Integer status;
    private Date createTime;
    private Date updateTime;

    public LeaveType() {
    }

    public LeaveType(Integer id, String typeName, String typeCode, String description) {
        this.id = id;
        this.typeName = typeName;
        this.typeCode = typeCode;
        this.description = description;
    }

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public String getTypeName() {
        return typeName;
    }

    public void setTypeName(String typeName) {
        this.typeName = typeName;
    }

    public String getTypeCode() {
        return typeCode;
    }

    public void setTypeCode(String typeCode) {
        this.typeCode = typeCode;
    }

    public Integer getMaxDays() {
        return maxDays;
    }

    public void setMaxDays(Integer maxDays) {
        this.maxDays = maxDays;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public Integer getSort() {
        return sort;
    }

    public void setSort(Integer sort) {
        this.sort = sort;
    }

    public Integer getStatus() {
        return status;
    }

    public void setStatus(Integer status) {
        this.status = status;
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

    public String getStatusText() {
        if (status == null) {
            return "禁用";
        }
        return status == 1 ? "启用" : "禁用";
    }

    @Override
    public String toString() {
        return "LeaveType{" +
                "id=" + id +
                ", typeName='" + typeName + '\'' +
                ", typeCode='" + typeCode + '\'' +
                ", maxDays=" + maxDays +
                ", description='" + description + '\'' +
                ", sort=" + sort +
                ", status=" + status +
                ", createTime=" + createTime +
                ", updateTime=" + updateTime +
                '}';
    }
}
