<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>修改密码 - 学生线上请假审批系统</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.8.1/font/bootstrap-icons.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body>
    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card">
                    <div class="card-header">
                        <h5 class="mb-0">
                            <i class="bi bi-lock-fill"></i> 修改密码
                        </h5>
                    </div>
                    <div class="card-body">
                        <form id="passwordForm">
                            <div class="mb-3">
                                <label for="oldPassword" class="form-label">原密码</label>
                                <input type="password" class="form-control" id="oldPassword" name="oldPassword" 
                                       placeholder="请输入原密码" required>
                            </div>
                            <div class="mb-3">
                                <label for="newPassword" class="form-label">新密码</label>
                                <input type="password" class="form-control" id="newPassword" name="newPassword"
                                       placeholder="请输入新密码（至少6位）" required>
                                <div class="form-text">密码长度至少6位</div>
                            </div>
                            <div class="mb-3">
                                <label for="confirmPassword" class="form-label">确认密码</label>
                                <input type="password" class="form-control" id="confirmPassword" name="confirmPassword"
                                       placeholder="请再次输入新密码" required>
                            </div>
                            <div id="errorMsg" class="alert alert-danger" style="display: none;"></div>
                            <div id="successMsg" class="alert alert-success" style="display: none;"></div>
                            <div class="d-flex justify-content-between">
                                <button type="button" class="btn btn-secondary" onclick="history.back()">
                                    <i class="bi bi-arrow-left"></i> 返回
                                </button>
                                <button type="submit" class="btn btn-primary">
                                    <i class="bi bi-check-circle"></i> 确认修改
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/jquery@3.6.0/dist/jquery.min.js"></script>
    <script>
        $(function() {
            $('#passwordForm').submit(function(e) {
                e.preventDefault();
                
                var oldPassword = $('#oldPassword').val().trim();
                var newPassword = $('#newPassword').val().trim();
                var confirmPassword = $('#confirmPassword').val().trim();
                
                $('#errorMsg').hide();
                $('#successMsg').hide();
                
                if (!oldPassword) {
                    showError('请输入原密码');
                    return;
                }
                
                if (!newPassword) {
                    showError('请输入新密码');
                    return;
                }
                
                if (newPassword.length < 6) {
                    showError('密码长度不能少于6位');
                    return;
                }
                
                if (!confirmPassword) {
                    showError('请再次输入新密码');
                    return;
                }
                
                if (newPassword !== confirmPassword) {
                    showError('两次输入的密码不一致');
                    return;
                }
                
                $.ajax({
                    url: '${pageContext.request.contextPath}/doChangePassword',
                    type: 'POST',
                    data: {
                        oldPassword: oldPassword,
                        newPassword: newPassword,
                        confirmPassword: confirmPassword
                    },
                    success: function(result) {
                        if (result.code === 200) {
                            showSuccess(result.message + '，3秒后跳转到登录页...');
                            setTimeout(function() {
                                window.location.href = '${pageContext.request.contextPath}/logout';
                            }, 3000);
                        } else {
                            showError(result.message);
                        }
                    },
                    error: function() {
                        showError('请求失败，请稍后重试');
                    }
                });
            });
            
            function showError(msg) {
                $('#errorMsg').text(msg).show();
            }
            
            function showSuccess(msg) {
                $('#successMsg').text(msg).show();
            }
        });
    </script>
</body>
</html>
