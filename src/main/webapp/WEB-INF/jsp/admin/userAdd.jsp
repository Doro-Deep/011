<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>添加用户 - 学生线上请假审批系统</title>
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
                            <i class="bi bi-person-plus-fill"></i> 添加用户
                        </h1>
                        <a href="${pageContext.request.contextPath}/admin/user/list" class="btn btn-secondary">
                            <i class="bi bi-arrow-left"></i> 返回列表
                        </a>
                    </div>

                    <div class="card shadow">
                        <div class="card-header py-3">
                            <h6 class="m-0 font-weight-bold text-primary">用户信息</h6>
                        </div>
                        <div class="card-body">
                            <form id="userForm">
                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label">
                                            <span class="text-danger">*</span> 用户名（登录账号）
                                        </label>
                                        <input type="text" class="form-control" id="username" name="username" 
                                               placeholder="请输入用户名" required>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label">
                                            <span class="text-danger">*</span> 密码
                                        </label>
                                        <input type="password" class="form-control" id="password" name="password"
                                               placeholder="请输入密码（至少6位）" required>
                                        <div class="form-text">默认密码：123456</div>
                                    </div>
                                </div>

                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label">
                                            <span class="text-danger">*</span> 姓名
                                        </label>
                                        <input type="text" class="form-control" id="realName" name="realName"
                                               placeholder="请输入真实姓名" required>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label">性别</label>
                                        <select class="form-select" id="gender" name="gender">
                                            <option value="0">未知</option>
                                            <option value="1">男</option>
                                            <option value="2">女</option>
                                        </select>
                                    </div>
                                </div>

                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label">
                                            <span class="text-danger">*</span> 角色
                                        </label>
                                        <select class="form-select" id="roleId" name="roleId" required>
                                            <option value="">请选择角色</option>
                                            <option value="1">学生</option>
                                            <option value="2">班主任</option>
                                            <option value="3">管理员</option>
                                        </select>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label">班级</label>
                                        <select class="form-select" id="classId" name="classId">
                                            <option value="">请选择班级（学生和班主任需选择）</option>
                                            <c:forEach items="${classes}" var="cls">
                                                <option value="${cls.id}">${cls.className}</option>
                                            </c:forEach>
                                        </select>
                                    </div>
                                </div>

                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label">联系电话</label>
                                        <input type="tel" class="form-control" id="phone" name="phone"
                                               placeholder="请输入联系电话">
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label">邮箱</label>
                                        <input type="email" class="form-control" id="email" name="email"
                                               placeholder="请输入邮箱地址">
                                    </div>
                                </div>

                                <div id="errorMsg" class="alert alert-danger" style="display: none;"></div>

                                <div class="d-flex justify-content-end">
                                    <a href="${pageContext.request.contextPath}/admin/user/list" class="btn btn-secondary me-2">
                                        <i class="bi bi-x-circle"></i> 取消
                                    </a>
                                    <button type="submit" class="btn btn-primary">
                                        <i class="bi bi-check-circle"></i> 保存
                                    </button>
                                </div>
                            </form>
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

        $('#userForm').submit(function(e) {
            e.preventDefault();
            
            var username = $('#username').val().trim();
            var password = $('#password').val().trim();
            var realName = $('#realName').val().trim();
            var roleId = $('#roleId').val();

            $('#errorMsg').hide();

            if (!username) {
                showError('请输入用户名');
                return;
            }

            if (!password) {
                showError('请输入密码');
                return;
            }

            if (password.length < 6) {
                showError('密码长度不能少于6位');
                return;
            }

            if (!realName) {
                showError('请输入姓名');
                return;
            }

            if (!roleId) {
                showError('请选择角色');
                return;
            }

            $.ajax({
                url: '${pageContext.request.contextPath}/admin/user/add',
                type: 'POST',
                data: {
                    username: username,
                    password: password,
                    realName: realName,
                    gender: $('#gender').val(),
                    phone: $('#phone').val().trim(),
                    email: $('#email').val().trim(),
                    roleId: roleId,
                    classId: $('#classId').val()
                },
                success: function(result) {
                    if (result.code === 200) {
                        alert(result.message);
                        window.location.href = '${pageContext.request.contextPath}/admin/user/list';
                    } else {
                        showError(result.message);
                    }
                },
                error: function() {
                    showError('操作失败，请稍后重试');
                }
            });
        });

        function showError(msg) {
            $('#errorMsg').text(msg).show();
        }
    </script>
</body>
</html>
