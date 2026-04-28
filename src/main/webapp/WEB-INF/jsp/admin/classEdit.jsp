<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>编辑班级 - 学生线上请假审批系统</title>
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
                <a href="${pageContext.request.contextPath}/admin/user/list" class="list-group-item list-group-item-action">
                    <i class="bi bi-people-fill"></i> 用户管理
                </a>
                <a href="${pageContext.request.contextPath}/admin/class/list" class="list-group-item list-group-item-action active">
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
                            <i class="bi bi-pencil-fill"></i> 编辑班级
                        </h1>
                        <a href="${pageContext.request.contextPath}/admin/class/list" class="btn btn-secondary">
                            <i class="bi bi-arrow-left"></i> 返回列表
                        </a>
                    </div>

                    <div class="card shadow">
                        <div class="card-header py-3">
                            <h6 class="m-0 font-weight-bold text-primary">班级信息 - ${classInfo.className}</h6>
                        </div>
                        <div class="card-body">
                            <form id="classForm">
                                <input type="hidden" id="id" value="${classInfo.id}">
                                
                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label">
                                            <span class="text-danger">*</span> 班级名称
                                        </label>
                                        <input type="text" class="form-control" id="className" name="className"
                                               value="${classInfo.className}" required>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label">
                                            <span class="text-danger">*</span> 班级代码
                                        </label>
                                        <input type="text" class="form-control" id="classCode" name="classCode"
                                               value="${classInfo.classCode}" required>
                                    </div>
                                </div>

                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label">
                                            <span class="text-danger">*</span> 年级
                                        </label>
                                        <input type="text" class="form-control" id="grade" name="grade"
                                               value="${classInfo.grade}" required>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label">
                                            <span class="text-danger">*</span> 专业
                                        </label>
                                        <input type="text" class="form-control" id="major" name="major"
                                               value="${classInfo.major}" required>
                                    </div>
                                </div>

                                <div id="errorMsg" class="alert alert-danger" style="display: none;"></div>

                                <div class="d-flex justify-content-end">
                                    <a href="${pageContext.request.contextPath}/admin/class/list" class="btn btn-secondary me-2">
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

        $('#classForm').submit(function(e) {
            e.preventDefault();
            
            var className = $('#className').val().trim();
            var classCode = $('#classCode').val().trim();
            var grade = $('#grade').val().trim();
            var major = $('#major').val().trim();

            $('#errorMsg').hide();

            if (!className) {
                showError('请输入班级名称');
                return;
            }

            if (!classCode) {
                showError('请输入班级代码');
                return;
            }

            if (!grade) {
                showError('请输入年级');
                return;
            }

            if (!major) {
                showError('请输入专业');
                return;
            }

            $.ajax({
                url: '${pageContext.request.contextPath}/admin/class/edit',
                type: 'POST',
                data: {
                    id: $('#id').val(),
                    className: className,
                    classCode: classCode,
                    grade: grade,
                    major: major
                },
                success: function(result) {
                    if (result.code === 200) {
                        alert(result.message);
                        window.location.href = '${pageContext.request.contextPath}/admin/class/list';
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
