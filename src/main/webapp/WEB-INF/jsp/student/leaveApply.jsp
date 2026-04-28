<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>提交请假申请 - 学生线上请假审批系统</title>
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
                <a href="${pageContext.request.contextPath}/leave/apply" class="list-group-item list-group-item-action active">
                    <i class="bi bi-file-earmark-plus-fill"></i> 提交请假申请
                </a>
                <a href="${pageContext.request.contextPath}/leave/list" class="list-group-item list-group-item-action">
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
                            <i class="bi bi-file-earmark-plus-fill"></i> 提交请假申请
                        </h1>
                    </div>

                    <div class="card shadow">
                        <div class="card-header py-3">
                            <h6 class="m-0 font-weight-bold text-primary">请假信息</h6>
                        </div>
                        <div class="card-body">
                            <form id="leaveForm">
                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label">
                                            <span class="text-danger">*</span> 请假类型
                                        </label>
                                        <select class="form-select" id="typeId" name="typeId" required>
                                            <option value="">请选择请假类型</option>
                                            <c:forEach items="${leaveTypes}" var="type">
                                                <option value="${type.id}">${type.typeName}</option>
                                            </c:forEach>
                                        </select>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label">
                                            <span class="text-danger">*</span> 请假标题
                                        </label>
                                        <input type="text" class="form-control" id="title" name="title" 
                                               placeholder="请输入请假标题（如：感冒请假）" maxlength="100" required>
                                    </div>
                                </div>

                                <div class="row">
                                    <div class="col-md-4 mb-3">
                                        <label class="form-label">
                                            <span class="text-danger">*</span> 开始日期
                                        </label>
                                        <input type="date" class="form-control" id="startDate" name="startDate" required>
                                    </div>
                                    <div class="col-md-2 mb-3">
                                        <label class="form-label">开始时间</label>
                                        <select class="form-select" id="startTime" name="startTime">
                                            <option value="08:00:00">08:00</option>
                                            <option value="09:00:00">09:00</option>
                                            <option value="10:00:00">10:00</option>
                                            <option value="11:00:00">11:00</option>
                                            <option value="14:00:00">14:00</option>
                                            <option value="15:00:00">15:00</option>
                                        </select>
                                    </div>
                                    <div class="col-md-4 mb-3">
                                        <label class="form-label">
                                            <span class="text-danger">*</span> 结束日期
                                        </label>
                                        <input type="date" class="form-control" id="endDate" name="endDate" required>
                                    </div>
                                    <div class="col-md-2 mb-3">
                                        <label class="form-label">结束时间</label>
                                        <select class="form-select" id="endTime" name="endTime">
                                            <option value="12:00:00">12:00</option>
                                            <option value="17:00:00">17:00</option>
                                            <option value="18:00:00" selected>18:00</option>
                                            <option value="20:00:00">20:00</option>
                                        </select>
                                    </div>
                                </div>

                                <div class="row">
                                    <div class="col-md-4 mb-3">
                                        <label class="form-label">请假天数</label>
                                        <div class="input-group">
                                            <input type="number" class="form-control" id="totalDays" name="totalDays" 
                                                   placeholder="自动计算" readonly step="0.5" min="0.5" readonly>
                                            <span class="input-group-text">天</span>
                                        </div>
                                    </div>
                                </div>

                                <div class="mb-3">
                                    <label class="form-label">
                                        <span class="text-danger">*</span> 请假原因
                                    </label>
                                    <textarea class="form-control" id="reason" name="reason" 
                                              rows="4" placeholder="请详细描述请假原因" required></textarea>
                                </div>

                                <div id="errorMsg" class="alert alert-danger" style="display: none;"></div>

                                <div class="d-flex justify-content-end">
                                    <button type="button" class="btn btn-secondary me-2" onclick="history.back()">
                                        <i class="bi bi-arrow-left"></i> 取消
                                    </button>
                                    <button type="submit" class="btn btn-primary">
                                        <i class="bi bi-check-circle"></i> 提交申请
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
        $(function() {
            var today = new Date();
            var todayStr = today.toISOString().split('T')[0];
            $('#startDate').attr('min', todayStr);
            $('#endDate').attr('min', todayStr);

            function calculateDays() {
                var startDate = $('#startDate').val();
                var endDate = $('#endDate').val();
                
                if (startDate && endDate) {
                    var start = new Date(startDate);
                    var end = new Date(endDate);
                    
                    if (end >= start) {
                        var diffTime = end.getTime() - start.getTime();
                        var diffDays = diffTime / (1000 * 3600 * 24) + 1;
                        $('#totalDays').val(diffDays.toFixed(1));
                    } else {
                        $('#totalDays').val('');
                    }
                }
            }

            $('#startDate, #endDate').change(calculateDays);

            $("#menu-toggle").click(function(e) {
                e.preventDefault();
                $("#wrapper").toggleClass("toggled");
            });

            $('#leaveForm').submit(function(e) {
                e.preventDefault();
                
                var typeId = $('#typeId').val();
                var title = $('#title').val().trim();
                var startDate = $('#startDate').val();
                var endDate = $('#endDate').val();
                var reason = $('#reason').val().trim();

                $('#errorMsg').hide();

                if (!typeId) {
                    showError('请选择请假类型');
                    return;
                }

                if (!title) {
                    showError('请输入请假标题');
                    return;
                }

                if (!startDate) {
                    showError('请选择开始日期');
                    return;
                }

                if (!endDate) {
                    showError('请选择结束日期');
                    return;
                }

                var start = new Date(startDate);
                var end = new Date(endDate);
                if (end < start) {
                    showError('结束日期不能早于开始日期');
                    return;
                }

                if (!reason) {
                    showError('请输入请假原因');
                    return;
                }

                $.ajax({
                    url: '${pageContext.request.contextPath}/leave/apply',
                    type: 'POST',
                    data: {
                        typeId: typeId,
                        title: title,
                        startDate: startDate,
                        startTime: $('#startTime').val(),
                        endDate: endDate,
                        endTime: $('#endTime').val(),
                        totalDays: $('#totalDays').val(),
                        reason: reason
                    },
                    success: function(result) {
                        if (result.code === 200) {
                            alert(result.message);
                            window.location.href = '${pageContext.request.contextPath}/leave/list';
                        } else {
                            showError(result.message);
                        }
                    },
                    error: function() {
                        showError('提交失败，请稍后重试');
                    }
                });
            });

            function showError(msg) {
                $('#errorMsg').text(msg).show();
            }
        });
    </script>
</body>
</html>
