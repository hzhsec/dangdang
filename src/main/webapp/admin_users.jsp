<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>用户管理 - 当当云阅读后台</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <style>
        body { background-color: #f8f9fa; }
        .sidebar { height: 100vh; background: #2c3e50; position: fixed; width: 240px; color: white; }
        .main-content { margin-left: 240px; padding: 40px; }
        .sidebar a { color: rgba(255,255,255,0.7); text-decoration: none; padding: 15px 25px; display: block; transition: 0.3s; }
        .sidebar a:hover, .sidebar a.active { background: rgba(255,255,255,0.1); color: white; border-left: 4px solid #3498db; }
        .table-card { background: white; border-radius: 15px; box-shadow: 0 4px 20px rgba(0,0,0,0.05); padding: 25px; }
        .user-avatar { width: 35px; height: 35px; background: #e9ecef; border-radius: 50%; display: flex; align-items: center; justify-content: center; color: #6c757d; font-weight: bold; }
    </style>
</head>
<body>

<div class="sidebar">
    <div class="p-4 fs-4 fw-bold border-bottom border-secondary mb-3">管理中心</div>
    <a href="AdminDashboard"><i class="bi bi-speedometer2 me-2"></i> 统计概览</a>
    <a href="ManageBooks"><i class="bi bi-book me-2"></i> 图书管理</a>
    <a href="ManageCategories" class="${pageContext.request.requestURI.contains('categories') ? 'active' : ''}">
        <i class="bi bi-tags me-2"></i> 分类管理
    </a>
    <a href="ManageUsers" class="active"><i class="bi bi-people me-2"></i> 用户管理</a>
    <a href="index" class="mt-5 text-info"><i class="bi bi-house-door me-2"></i> 返回前台</a>
</div>

<div class="main-content">
    <h2 class="fw-bold mb-4">注册用户管理</h2>

    <div class="table-card">
        <table class="table table-hover align-middle">
            <thead class="table-light">
            <tr>
                <th>用户ID</th>
                <th>头像</th>
                <th>用户名</th>
                <th>电子邮箱</th>
                <th>角色权限</th>
                <th class="text-center">操作</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach items="${userList}" var="u">
                <tr>
                    <td class="text-muted">#${u.id}</td>
                    <td>
                        <div class="user-avatar">${u.username.substring(0,1).toUpperCase()}</div>
                    </td>
                    <td class="fw-bold">${u.username}</td>
                    <td>${u.email}</td>
                    <td>
                        <c:choose>
                            <c:when test="${u.rol == '1'}">
                                <span class="badge bg-danger-subtle text-danger border border-danger-subtle">管理员</span>
                            </c:when>
                            <c:otherwise>
                                <span class="badge bg-light text-muted border">普通用户</span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                    <td class="text-center">
                        <c:if test="${u.id != sessionScope.user.id}">
                            <a href="DeleteUser?id=${u.id}" class="btn btn-sm btn-outline-danger"
                               onclick="return confirm('警告：确定要注销用户【${u.username}】吗？此操作不可撤销！')">
                                <i class="bi bi-person-x me-1"></i>删除
                            </a>
                        </c:if>
                        <c:if test="${u.id == sessionScope.user.id}">
                            <span class="text-muted small italic">当前登录中</span>
                        </c:if>
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>
    </div>
</div>

</body>
</html>