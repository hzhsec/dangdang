<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>个人设置 - 当当云阅读</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <style>
        body { background-color: #fcfcfc; }
        .profile-card {
            max-width: 500px; margin: 80px auto;
            background: white; padding: 40px;
            border-radius: 12px; box-shadow: 0 10px 30px rgba(0,0,0,0.03);
        }
        .form-control { border-radius: 8px; padding: 12px; border: 1px solid #eee; }
        .form-control:focus { box-shadow: none; border-color: #3498db; }
    </style>
</head>
<body>

<jsp:include page="navbar.jsp" />

<div class="container">
    <div class="profile-card">
        <h4 class="fw-bold mb-4">账号设置</h4>

        <c:if test="${param.status == 'success'}">
            <div class="alert alert-success border-0 py-2 small">资料已更新</div>
        </c:if>

        <form action="UpdateProfile" method="post">
            <div class="mb-3">
                <label class="form-label small text-muted">电子邮箱 (不可修改)</label>
                <input type="text" class="form-control bg-light" value="${sessionScope.user.email}" readonly>
            </div>

            <div class="mb-3">
                <label class="form-label small text-muted">用户昵称</label>
                <input type="text" name="username" class="form-control" value="${sessionScope.user.username}" required>
            </div>

            <div class="mb-4">
                <label class="form-label small text-muted">登录密码</label>
                <input type="password" name="password" class="form-control" value="${sessionScope.user.password}" required>
            </div>

            <button type="submit" class="btn btn-primary w-100 rounded-pill py-2 fw-bold">保存修改</button>
        </form>

        <div class="mt-4 pt-3 border-top text-center">
            <a href="LogoutServlet" class="text-danger text-decoration-none small">退出当前账号</a>
        </div>
    </div>
</div>

<script src="js/bootstrap.min.js"></script>
</body>
</html>