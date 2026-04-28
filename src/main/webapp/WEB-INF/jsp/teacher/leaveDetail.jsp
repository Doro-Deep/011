<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>请假审批详情 - 学生线上请假审批系统</title>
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
                <a href="${pageContext.request.contextPath}/teacher/index" class="list-group-item list-group-item-action">
                    <i class="bi bi-house-fill"></i> 首页
                </a>
                <a href="${pageContext.request.contextPath}/leave/teacher/list" class="list-group-item list-group-item-action">
                    <i class="bi bi-file-earmark-check-fill"></i> 待审批请假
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
                                <span class="badge bg-success ms-2">班主任</span>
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
                            <i class="bi bi-file-earmark-check-fill"></i> 请假审批详情
                        </h1>
                        <a href="javascript:history.back()" class="btn btn-secondary">
                            <i class="bi bi-arrow-left"></i> 返回
                        </a>
                    </div>

                    <div class="card shadow">
                        <div class="card-header py-3 d-flex justify-content-between align-items-center">
                            <h6 class="m-0 font-weight-bold text-primary">
                                请假单号：${leave.leaveNo}
                            </h6>
                            <span class="badge ${leave.statusClass} fs-6">
                                ${leave.statusText}
                            </span>
                        </div>
                        <div class="card-body">
                            <div class="row mb-4">
                                <div class="col-md-6">
                                    <div class="mb-3">
                                        <label class="detail-label">学生姓名：</label>
                                        <span class="detail-value">${leave.studentName}</span>
                                    </div>
                                    <div class="mb-3">
                                        <label class="detail-label">联系电话：</label>
                                        <span class="detail-value">${leave.studentPhone}</span>
                                    </div>
                                    <div class="mb-3">
                                        <label class="detail-label">所在班级：</label>
                                        <span class="detail-value">${leave.className}</span>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="mb-3">
                                        <label class="detail-label">请假类型：</label>
                                        <span class="detail-value">${leave.typeName}</span>
                                    </div>
                                    <div class="mb-3">
                                        <label class="detail-label">请假时长：</label>
                                        <span class="detail-value">${leave.totalDays} 天</span>
                                    </div>
                                    <div class="mb-3">
                                        <label class="detail-label">提交时间：</label>
                                        <span class="detail-value">
                                            <fmt:formatDate value="${leave.createTime}" pattern="yyyy-MM-dd HH:mm:ss"/>
                                        </span>
                                    </div>
                                </div>
                            </div>

                            <div class="card mb-4">
                                <div class="card-header bg-light">
                                    <h6 class="mb-0"><i class="bi bi-calendar-event"></i> 请假时间</h6>
                                </div>
                                <div class="card-body">
                                    <div class="row">
                                        <div class="col-md-6">
                                            <strong>开始时间：</strong>
                                            <fmt:formatDate value="${leave.startDate}" pattern="yyyy-MM-dd"/> ${leave.startTime}
                                        </div>
                                        <div class="col-md-6">
                                            <strong>结束时间：</strong>
                                            <fmt:formatDate value="${leave.endDate}" pattern="yyyy-MM-dd"/> ${leave.endTime}
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <div class="card mb-4">
                                <div class="card-header bg-light">
                                    <h6 class="mb-0"><i class="bi bi-file-text"></i> 请假标题</h6>
                                </div>
                                <div class="card-body">
                                    ${leave.title}
                                </div>
                            </div>

                            <div class="card mb-4">
                                <div class="card-header bg-light">
                                    <h6 class="mb-0"><i class="bi bi-journal-text"></i> 请假原因</h6>
                                </div>
                                <div class="card-body">
                                    ${leave.reason}
                                </div>
                            </div>

                            <c:if test="${leave.status == 0}">
                                <div class="card mb-4 border-warning">
                                    <div class="card-header bg-warning text-white">
                                        <h6 class="mb-0"><i class="bi bi-pencil-square"></i> 请填写审批意见</h6>
                                    </div>
                                    <div class="card-body">
                                        <form id="approveForm">
                                            <input type="hidden" id="leaveId" value="${leave.id}">
                                            <div class="mb-3">
                                                <label class="form-label">审批意见</label>
                                                <textarea class="form-control" id="teacherRemark" name="teacherRemark" 
                                                          rows="3" placeholder="请输入审批意见（可选）"></textarea>
                                            </div>
                                            <div class="d-flex justify-content-end">
                                                <button type="button" class="btn btn-danger me-2" onclick="doApprove(2)">
                                                    <i class="bi bi-x-circle"></i> 驳回
                                                </button>
                                                <button type="button" class="btn btn-success" onclick="doApprove(1)">
                                                    <i class="bi bi-check-circle"></i> 通过
                                                </button>
                                            </div>
                                        </form>
                                    </div>
                                </div>
                            </c:if>

                            <c:if test="${leave.status != 0}">
                                <div class="card">
                                    <div class="card-header bg-light">
                                        <h6 class="mb-0"><i class="bi bi-chat-dots"></i> 审批信息</h6>
                                    </div>
                                    <div class="card-body">
                                        <div class="row">
                                            <div class="col-md-4 mb-3">
                                                <label class="detail-label">审批人：</label>
                                                <span class="detail-value">${leave.teacherName}</span>
                                            </div>
                                            <div class="col-md-4 mb-3">
                                                <label class="detail-label">审批结果：</label>
                                                <span class="badge ${leave.statusClass}">${leave.statusText}</span>
                                            </div>
                                            <div class="col-md-4 mb-3">
                                                <label class="detail-label">审批时间：</label>
                                                <span class="detail-value">
                                                    <fmt:formatDate value="${leave.approveTime}" pattern="yyyy-MM-dd HH:mm:ss"/>
                                                </span>
                                            </div>
                                        </div>
                                        <c:if test="${not empty leave.teacherRemark}">
                                            <div class="mt-3">
                                                <label class="detail-label">审批意见：</label>
                                                <div class="border p-3 bg-light rounded mt-2">
                                                    ${leave.teacherRemark}
                                                </div>
                                            </div>
                                        </c:if>
                                    </div>
                                </div>
                            </c:if>

                            <div class="d-flex justify-content-end mt-4">
                                <a href="${pageContext.request.contextPath}/leave/teacher/list" class="btn btn-secondary">
                                    <i class="bi bi-arrow-left"></i> 返回列表
                                </a>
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

        function doApprove(status) {
            var leaveId = $('#leaveId').val();
            var teacherRemark = $('#teacherRemark').val().trim();
            
            var action = status === 1 ? '通过' : '驳回';
            if (!confirm('确定要' + action + '该请假申请吗？')) {
                return;
            }
            
            $.ajax({
                url: '${pageContext.request.contextPath}/leave/teacher/approve',
                type: 'POST',
                data: {
                    id: leaveId,
                    status: status,
                    teacherRemark: teacherRemark
                },
                success: function(result) {
                    if (result.code === 200) {
                        alert(result.message);
                        window.location.reload();
                    } else {
                        alert(result.message);
                    }
                },
                error: function() {
                    alert('审批失败，请稍后重试');
                }
            });
        }
    </script>
</body>
</html>
