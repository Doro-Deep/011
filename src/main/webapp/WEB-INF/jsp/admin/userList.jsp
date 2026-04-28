<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>用户管理 - 学生线上请假审批系统</title>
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
                <a href="${pageContext.request.contextPath}/admin/index" class="list-group-item list-group-item-action">
                    <i class="bi bi-house-fill"></i> 首页
                </a>
                <a href="${pageContext.request.contextPath}/admin/user/list" class="list-group-item list-group-item-action active">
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
                        <h1 class="h3 mb-0 text-gray-800">
                            <i class="bi bi-people-fill"></i> 用户管理
                        </h1>
                        <a href="${pageContext.request.contextPath}/admin/user/add" class="btn btn-primary">
                            <i class="bi bi-plus-circle"></i> 添加用户
                        </a>
                    </div>

                    <div class="card shadow mb-4">
                        <div class="card-header py-3">
                            <form method="get" action="${pageContext.request.contextPath}/admin/user/list">
                                <div class="row align-items-center">
                                    <div class="col-md-2 mb-2 mb-md-0">
                                        <select class="form-select form-select-sm" name="roleId">
                                            <option value="">全部角色</option>
                                            <option value="1" <c:if test="${selectedRoleId == 1}">selected</c:if>>学生</option>
                                            <option value="2" <c:if test="${selectedRoleId == 2}">selected</c:if>>班主任</option>
                                            <option value="3" <c:if test="${selectedRoleId == 3}">selected</c:if>>管理员</option>
                                        </select>
                                    </div>
                                    <div class="col-md-2 mb-2 mb-md-0">
                                        <select class="form-select form-select-sm" name="classId">
                                            <option value="">全部班级</option>
                                            <c:forEach items="${classes}" var="cls">
                                                <option value="${cls.id}" <c:if test="${selectedClassId == cls.id}">selected</c:if>>${cls.className}</option>
                                            </c:forEach>
                                        </select>
                                    </div>
                                    <div class="col-md-3 mb-2 mb-md-0">
                                        <input type="text" class="form-control form-control-sm" name="keyword" 
                                               placeholder="搜索用户名/姓名" value="${keyword}">
                                    </div>
                                    <div class="col-md-2">
                                        <button type="submit" class="btn btn-sm btn-primary">
                                            <i class="bi bi-search"></i> 搜索
                                        </button>
                                    </div>
                                </div>
                            </form>
                        </div>
                        <div class="card-body">
                            <c:choose>
                                <c:when test="${not empty users}">
                                    <div class="table-responsive">
                                        <table class="table table-hover">
                                            <thead>
                                                <tr>
                                                    <th>ID</th>
                                                    <th>用户名</th>
                                                    <th>姓名</th>
                                                    <th>性别</th>
                                                    <th>角色</th>
                                                    <th>班级</th>
                                                    <th>电话</th>
                                                    <th>邮箱</th>
                                                    <th>状态</th>
                                                    <th>操作</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <c:forEach items="${users}" var="user">
                                                    <tr>
                                                        <td>${user.id}</td>
                                                        <td>${user.username}</td>
                                                        <td>${user.realName}</td>
                                                        <td>${user.genderText}</td>
                                                        <td>
                                                            <c:choose>
                                                                <c:when test="${user.roleCode == 'student'}">
                                                                    <span class="badge bg-primary">学生</span>
                                                                </c:when>
                                                                <c:when test="${user.roleCode == 'teacher'}">
                                                                    <span class="badge bg-success">班主任</span>
                                                                </c:when>
                                                                <c:when test="${user.roleCode == 'admin'}">
                                                                    <span class="badge bg-danger">管理员</span>
                                                                </c:when>
                                                            </c:choose>
                                                        </td>
                                                        <td>${user.className != null ? user.className : '-'}</td>
                                                        <td>${user.phone != null ? user.phone : '-'}</td>
                                                        <td>${user.email != null ? user.email : '-'}</td>
                                                        <td>
                                                            <span class="badge ${user.status == 1 ? 'bg-success' : 'bg-secondary'}">
                                                                    ${user.statusText}
                                                            </span>
                                                        </td>
                                                        <td>
                                                            <a href="${pageContext.request.contextPath}/admin/user/edit/${user.id}" class="btn btn-sm btn-info">
                                                                <i class="bi bi-pencil"></i> 编辑
                                                            </a>
                                                            <c:if test="${user.username != 'admin'}">
                                                                <button type="button" class="btn btn-sm btn-warning" onclick="resetPassword(${user.id})">
                                                                    <i class="bi bi-key"></i> 重置密码
                                                                </button>
                                                                <button type="button" class="btn btn-sm btn-danger" onclick="deleteUser(${user.id}, '${user.realName}')">
                                                                    <i class="bi bi-trash"></i> 删除
                                                                </button>
                                                            </c:if>
                                                        </td>
                                                    </tr>
                                                </c:forEach>
                                            </tbody>
                                        </table>
                                    </div>
                                </c:when>
                                <c:otherwise>
                                    <div class="empty-state">
                                        <i class="bi bi-people"></i>
                                        <h4>暂无用户数据</h4>
                                        <p>
                                            <c:choose>
                                                <c:when test="${not empty keyword or not empty selectedRoleId or not empty selectedClassId}">
                                                    没有找到符合条件的用户
                                                </c:when>
                                                <c:otherwise>
                                                    系统中还没有用户
                                                </c:otherwise>
                                            </c:choose>
                                        </p>
                                        <a href="${pageContext.request.contextPath}/admin/user/add" class="btn btn-primary">
                                            <i class="bi bi-plus-circle"></i> 添加用户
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

        function resetPassword(id) {
            if (!confirm('确定要重置该用户的密码吗？重置后密码为：123456')) {
                return;
            }
            
            $.ajax({
                url: '${pageContext.request.contextPath}/admin/user/resetPassword/' + id,
                type: 'POST',
                success: function(result) {
                    if (result.code === 200) {
                        alert(result.message);
                    } else {
                        alert(result.message);
                    }
                },
                error: function() {
                    alert('操作失败，请稍后重试');
                }
            });
        }

        function deleteUser(id, name) {
            if (!confirm('确定要删除用户【' + name + '】吗？此操作不可恢复！')) {
                return;
            }
            
            $.ajax({
                url: '${pageContext.request.contextPath}/admin/user/delete/' + id,
                type: 'POST',
                success: function(result) {
                    if (result.code === 200) {
                        alert(result.message);
                        window.location.reload();
                    } else {
                        alert(result.message);
                    }
                },
                error: function() {
                    alert('操作失败，请稍后重试');
                }
            });
        }
    </script>
</body>
</html>
