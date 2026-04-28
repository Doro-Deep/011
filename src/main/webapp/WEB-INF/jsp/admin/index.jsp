<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>管理员首页 - 学生线上请假审批系统</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.8.1/font/bootstrap-icons.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body>
    <div class="d-flex" id="wrapper">
        <div class="bg-gradient-primary" id="sidebar-wrapper">
            <div class="sidebar-heading">
                <i class="bi bi-calendar-check-fill"></i>
                学生请假系统
            </div>
            <div class="list-group list-group-flush">
                <a href="${pageContext.request.contextPath}/admin/index" class="list-group-item list-group-item-action active">
                    <i class="bi bi-house-fill"></i> 首页
                </a>
                <a href="${pageContext.request.contextPath}/admin/user/list" class="list-group-item list-group-item-action">
                    <i class="bi bi-people-fill"></i> 用户管理
                </a>
                <a href="${pageContext.request.contextPath}/admin/class/list" class="list-group-item list-group-item-action">
                    <i class="bi bi-building"></i> 班级管理
                </a>
                <a href="${pageContext.request.contextPath}/leave/admin/list" class="list-group-item list-group-item-action">
                    <i class="bi bi-file-earmark-text-fill"></i> 请假记录
                </a>
            </div>
        </div>

        <div id="page-content-wrapper">
            <nav class="navbar navbar-expand-lg navbar-light bg-white border-bottom">
                <div class="container-fluid">
                    <button class="btn btn-primary" id="menu-toggle">
                        <i class="bi bi-list"></i>
                    </button>
                    <div class="ms-auto">
                        <div class="dropdown">
                            <a class="nav-link dropdown-toggle d-flex align-items-center" href="#" id="navbarDropdown" role="button" data-bs-toggle="dropdown">
                                <i class="bi bi-person-circle fs-4 me-2"></i>
                                <span>${loginUser.realName}</span>
                                <span class="badge bg-danger ms-2">管理员</span>
                            </a>
                            <ul class="dropdown-menu dropdown-menu-end" aria-labelledby="navbarDropdown">
                                <li><a class="dropdown-item" href="${pageContext.request.contextPath}/changePassword">
                                    <i class="bi bi-key"></i> 修改密码
                                </a></li>
                                <li><hr class="dropdown-divider"></li>
                                <li><a class="dropdown-item" href="${pageContext.request.contextPath}/logout">
                                    <i class="bi bi-box-arrow-right"></i> 退出登录
                                </a></li>
                            </ul>
                        </div>
                    </div>
                </div>
            </nav>

            <div id="content-wrapper">
                <div class="container-fluid">
                    <div class="d-sm-flex align-items-center justify-content-between mb-4">
                        <h1 class="h3 mb-0 text-gray-800">欢迎回来，${loginUser.realName}管理员</h1>
                    </div>

                    <div class="row">
                        <div class="col-xl-3 col-md-6 mb-4">
                            <div class="card border-left-primary shadow h-100 py-2">
                                <div class="card-body">
                                    <div class="row no-gutters align-items-center">
                                        <div class="col mr-2">
                                            <div class="text-xs font-weight-bold text-primary text-uppercase mb-1">
                                                总用户数
                                            </div>
                                            <div class="h5 mb-0 font-weight-bold text-gray-800">${totalUsers}</div>
                                        </div>
                                        <div class="col-auto">
                                            <i class="bi bi-people text-gray-300" style="font-size: 2rem;"></i>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="col-xl-3 col-md-6 mb-4">
                            <div class="card border-left-success shadow h-100 py-2">
                                <div class="card-body">
                                    <div class="row no-gutters align-items-center">
                                        <div class="col mr-2">
                                            <div class="text-xs font-weight-bold text-success text-uppercase mb-1">
                                                学生人数
                                            </div>
                                            <div class="h5 mb-0 font-weight-bold text-gray-800">${totalStudents}</div>
                                        </div>
                                        <div class="col-auto">
                                            <i class="bi bi-person-check text-gray-300" style="font-size: 2rem;"></i>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="col-xl-3 col-md-6 mb-4">
                            <div class="card border-left-info shadow h-100 py-2">
                                <div class="card-body">
                                    <div class="row no-gutters align-items-center">
                                        <div class="col mr-2">
                                            <div class="text-xs font-weight-bold text-info text-uppercase mb-1">
                                                班主任人数
                                            </div>
                                            <div class="h5 mb-0 font-weight-bold text-gray-800">${totalTeachers}</div>
                                        </div>
                                        <div class="col-auto">
                                            <i class="bi bi-person-badge text-gray-300" style="font-size: 2rem;"></i>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="col-xl-3 col-md-6 mb-4">
                            <div class="card border-left-warning shadow h-100 py-2">
                                <div class="card-body">
                                    <div class="row no-gutters align-items-center">
                                        <div class="col mr-2">
                                            <div class="text-xs font-weight-bold text-warning text-uppercase mb-1">
                                                待审核请假
                                            </div>
                                            <div class="h5 mb-0 font-weight-bold text-gray-800">${pendingLeaves}</div>
                                        </div>
                                        <div class="col-auto">
                                            <i class="bi bi-clock text-gray-300" style="font-size: 2rem;"></i>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-xl-6 col-lg-12">
                            <div class="card shadow mb-4">
                                <div class="card-header py-3">
                                    <h6 class="m-0 font-weight-bold text-primary">
                                        <i class="bi bi-pie-chart-fill"></i> 请假类型统计
                                    </h6>
                                </div>
                                <div class="card-body">
                                    <div class="table-responsive">
                                        <table class="table table-sm">
                                            <thead>
                                                <tr>
                                                    <th>请假类型</th>
                                                    <th>数量</th>
                                                    <th>占比</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <c:set var="total" value="0"/>
                                                <c:forEach items="${leaveTypeStats}" var="item">
                                                    <c:set var="total" value="${total + item.value}"/>
                                                </c:forEach>
                                                <c:forEach items="${leaveTypeStats}" var="item">
                                                    <tr>
                                                        <td>${item.name}</td>
                                                        <td>${item.value}</td>
                                                        <td>
                                                            <div class="progress">
                                                                <div class="progress-bar bg-primary" role="progressbar" 
                                                                     style="width: ${total > 0 ? (item.value * 100 / total) : 0}%"
                                                                     aria-valuenow="${total > 0 ? (item.value * 100 / total) : 0}" 
                                                                     aria-valuemin="0" aria-valuemax="100">
                                                                    <c:if test="${total > 0}">
                                                                        ${(item.value * 100 / total).intValue()}%
                                                                    </c:if>
                                                                </div>
                                                            </div>
                                                        </td>
                                                    </tr>
                                                </c:forEach>
                                                <c:if test="${empty leaveTypeStats}">
                                                    <tr><td colspan="3" class="text-center text-muted">暂无数据</td></tr>
                                                </c:if>
                                            </tbody>
                                        </table>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="col-xl-6 col-lg-12">
                            <div class="card shadow mb-4">
                                <div class="card-header py-3">
                                    <h6 class="m-0 font-weight-bold text-primary">
                                        <i class="bi bi-bar-chart-fill"></i> 请假状态统计
                                    </h6>
                                </div>
                                <div class="card-body">
                                    <div class="row">
                                        <div class="col-md-4 mb-3">
                                            <div class="card border-left-warning">
                                                <div class="card-body py-2">
                                                    <div class="text-warning font-weight-bold">待审核</div>
                                                    <div class="h4">${pendingLeaves}</div>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-4 mb-3">
                                            <div class="card border-left-success">
                                                <div class="card-body py-2">
                                                    <div class="text-success font-weight-bold">已通过</div>
                                                    <div class="h4">${approvedLeaves}</div>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-4 mb-3">
                                            <div class="card border-left-danger">
                                                <div class="card-body py-2">
                                                    <div class="text-danger font-weight-bold">已驳回</div>
                                                    <div class="h4">${rejectedLeaves}</div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-lg-12">
                            <div class="card shadow mb-4">
                                <div class="card-header py-3 d-flex justify-content-between align-items-center">
                                    <h6 class="m-0 font-weight-bold text-primary">
                                        <i class="bi bi-file-earmark-text"></i> 最近请假记录
                                    </h6>
                                    <a href="${pageContext.request.contextPath}/leave/admin/list" class="btn btn-primary btn-sm">
                                        查看全部 <i class="bi bi-arrow-right"></i>
                                    </a>
                                </div>
                                <div class="card-body">
                                    <c:choose>
                                        <c:when test="${not empty recentLeaves}">
                                            <div class="table-responsive">
                                                <table class="table table-hover">
                                                    <thead>
                                                        <tr>
                                                            <th>请假单号</th>
                                                            <th>学生姓名</th>
                                                            <th>班级</th>
                                                            <th>请假类型</th>
                                                            <th>天数</th>
                                                            <th>状态</th>
                                                            <th>提交时间</th>
                                                            <th>操作</th>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <c:forEach items="${recentLeaves}" var="leave">
                                                            <tr>
                                                                <td><code>${leave.leaveNo}</code></td>
                                                                <td>${leave.studentName}</td>
                                                                <td>${leave.className}</td>
                                                                <td>${leave.typeName}</td>
                                                                <td>${leave.totalDays}天</td>
                                                                <td>
                                                                    <span class="badge ${leave.statusClass}">
                                                                            ${leave.statusText}
                                                                    </span>
                                                                </td>
                                                                <td><fmt:formatDate value="${leave.createTime}" pattern="yyyy-MM-dd HH:mm"/></td>
                                                                <td>
                                                                    <a href="${pageContext.request.contextPath}/leave/admin/detail/${leave.id}" class="btn btn-sm btn-info">
                                                                        <i class="bi bi-eye"></i> 详情
                                                                    </a>
                                                                </td>
                                                            </tr>
                                                        </c:forEach>
                                                    </tbody>
                                                </table>
                                            </div>
                                        </c:when>
                                        <c:otherwise>
                                            <div class="empty-state">
                                                <i class="bi bi-file-earmark-text"></i>
                                                <h4>暂无请假记录</h4>
                                            </div>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <footer class="sticky-footer bg-white">
                <div class="container my-auto">
                    <div class="copyright text-center my-auto">
                        <span>Copyright &copy; 学生线上请假审批系统 2026</span>
                    </div>
                </div>
            </footer>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/jquery@3.6.0/dist/jquery.min.js"></script>
    <script>
        $("#menu-toggle").click(function(e) {
            e.preventDefault();
            $("#wrapper").toggleClass("toggled");
        });
    </script>
</body>
</html>
