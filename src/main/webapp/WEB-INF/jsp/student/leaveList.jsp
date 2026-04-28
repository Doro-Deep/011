<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>我的请假记录 - 学生线上请假审批系统</title>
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
                <a href="${pageContext.request.contextPath}/student/index" class="list-group-item list-group-item-action">
                    <i class="bi bi-house-fill"></i> 首页
                </a>
                <a href="${pageContext.request.contextPath}/leave/apply" class="list-group-item list-group-item-action">
                    <i class="bi bi-file-earmark-plus-fill"></i> 提交请假申请
                </a>
                <a href="${pageContext.request.contextPath}/leave/list" class="list-group-item list-group-item-action active">
                    <i class="bi bi-file-earmark-text-fill"></i> 我的请假记录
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
                                <span class="badge bg-primary ms-2">学生</span>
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
                        <h1 class="h3 mb-0 text-gray-800">
                            <i class="bi bi-file-earmark-text-fill"></i> 我的请假记录
                        </h1>
                        <a href="${pageContext.request.contextPath}/leave/apply" class="btn btn-primary">
                            <i class="bi bi-plus-circle"></i> 提交请假申请
                        </a>
                    </div>

                    <div class="card shadow mb-4">
                        <div class="card-header py-3">
                            <div class="row align-items-center">
                                <div class="col">
                                    <form method="get" action="${pageContext.request.contextPath}/leave/list">
                                        <div class="d-flex align-items-center">
                                            <label class="me-2 mb-0">状态筛选：</label>
                                            <select class="form-select form-select-sm" name="status" style="width: 150px;">
                                                <option value="">全部</option>
                                                <option value="0" <c:if test="${selectedStatus == 0}">selected</c:if>>待审核</option>
                                                <option value="1" <c:if test="${selectedStatus == 1}">selected</c:if>>已通过</option>
                                                <option value="2" <c:if test="${selectedStatus == 2}">selected</c:if>>已驳回</option>
                                            </select>
                                            <button type="submit" class="btn btn-sm btn-primary ms-2">
                                                <i class="bi bi-search"></i> 筛选
                                            </button>
                                        </div>
                                    </form>
                                </div>
                            </div>
                        </div>
                        <div class="card-body">
                            <c:choose>
                                <c:when test="${not empty leaves}">
                                    <div class="table-responsive">
                                        <table class="table table-hover">
                                            <thead>
                                                <tr>
                                                    <th>请假单号</th>
                                                    <th>请假类型</th>
                                                    <th>请假标题</th>
                                                    <th>开始时间</th>
                                                    <th>结束时间</th>
                                                    <th>天数</th>
                                                    <th>状态</th>
                                                    <th>审批人</th>
                                                    <th>操作</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <c:forEach items="${leaves}" var="leave">
                                                    <tr>
                                                        <td><code>${leave.leaveNo}</code></td>
                                                        <td>${leave.typeName}</td>
                                                        <td>${leave.title}</td>
                                                        <td><fmt:formatDate value="${leave.startDate}" pattern="yyyy-MM-dd"/> ${leave.startTime}</td>
                                                        <td><fmt:formatDate value="${leave.endDate}" pattern="yyyy-MM-dd"/> ${leave.endTime}</td>
                                                        <td>${leave.totalDays}天</td>
                                                        <td>
                                                            <span class="badge ${leave.statusClass}">
                                                                    ${leave.statusText}
                                                            </span>
                                                        </td>
                                                        <td>
                                                            <c:choose>
                                                                <c:when test="${not empty leave.teacherName}">
                                                                    ${leave.teacherName}
                                                                </c:when>
                                                                <c:otherwise>
                                                                    <span class="text-muted">-</span>
                                                                </c:otherwise>
                                                            </c:choose>
                                                        </td>
                                                        <td>
                                                            <a href="${pageContext.request.contextPath}/leave/detail/${leave.id}" class="btn btn-sm btn-info">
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
                                        <p>
                                            <c:choose>
                                                <c:when test="${not empty selectedStatus}">
                                                    该状态下没有请假记录
                                                </c:when>
                                                <c:otherwise>
                                                    您还没有提交过请假申请
                                                </c:otherwise>
                                            </c:choose>
                                        </p>
                                        <a href="${pageContext.request.contextPath}/leave/apply" class="btn btn-primary">
                                            <i class="bi bi-plus-circle"></i> 提交请假申请
                                        </a>
                                    </div>
                                </c:otherwise>
                            </c:choose>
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
