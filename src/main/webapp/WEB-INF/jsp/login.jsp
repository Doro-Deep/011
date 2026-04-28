<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>学生线上请假审批系统 - 登录</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/login.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.8.1/font/bootstrap-icons.css">
</head>
<body class="bg-gradient-primary">

    <div class="container">

        <div class="row justify-content-center">

            <div class="col-xl-10 col-lg-12 col-md-9">

                <div class="card o-hidden border-0 shadow-lg my-5">
                    <div class="card-body p-0">
                        <div class="row">
                            <div class="col-lg-6 d-none d-lg-block bg-login-image"></div>
                            <div class="col-lg-6">
                                <div class="p-5">
                                    <div class="text-center">
                                        <h1 class="h4 text-gray-900 mb-4">
                                            <i class="bi bi-calendar-check-fill text-primary"></i>
                                            学生线上请假审批系统
                                        </h1>
                                        <p class="small text-gray-500 mb-4">请使用您的账号登录系统</p>
                                    </div>
                                    <form class="user" id="loginForm">
                                        <div class="form-group">
                                            <label for="username" class="form-label">
                                                <i class="bi bi-person-fill"></i> 用户名
                                            </label>
                                            <input type="text" class="form-control form-control-user"
                                                   id="username" name="username"
                                                   placeholder="请输入用户名"
                                                   required>
                                        </div>
                                        <div class="form-group">
                                            <label for="password" class="form-label">
                                                <i class="bi bi-lock-fill"></i> 密码
                                            </label>
                                            <input type="password" class="form-control form-control-user"
                                                   id="password" name="password"
                                                   placeholder="请输入密码"
                                                   required>
                                        </div>
                                        <div class="form-group" id="errorMsg" style="display: none;">
                                            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                                                <span id="errorText"></span>
                                                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                                            </div>
                                        </div>
                                        <button type="submit" class="btn btn-primary btn-user btn-block">
                                            <i class="bi bi-box-arrow-in-right"></i> 登录
                                        </button>
                                    </form>
                                    <hr>
                                    <div class="text-center">
                                        <p class="small text-gray-500">
                                            <strong>测试账号：</strong><br>
                                            管理员：admin / 123456<br>
                                            班主任：teacher01 / 123456<br>
                                            学生：student01 / 123456
                                        </p>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

            </div>

        </div>

    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/jquery@3.6.0/dist/jquery.min.js"></script>
    <script>
        $(function() {
            $('#loginForm').submit(function(e) {
                e.preventDefault();
                
                var username = $('#username').val().trim();
                var password = $('#password').val().trim();
                
                if (username === '') {
                    showError('请输入用户名');
                    return;
                }
                
                if (password === '') {
                    showError('请输入密码');
                    return;
                }
                
                $.ajax({
                    url: '${pageContext.request.contextPath}/doLogin',
                    type: 'POST',
                    data: {
                        username: username,
                        password: password
                    },
                    success: function(result) {
                        if (result.code === 200) {
                            window.location.href = '${pageContext.request.contextPath}/index';
                        } else {
                            showError(result.message);
                        }
                    },
                    error: function() {
                        showError('登录请求失败，请稍后重试');
                    }
                });
            });
            
            function showError(message) {
                $('#errorText').text(message);
                $('#errorMsg').show();
            }
            
            $('#username').focus();
        });
    </script>
</body>
</html>
