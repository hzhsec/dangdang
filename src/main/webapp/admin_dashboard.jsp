<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>后台管理 - 当当云阅读</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <style>
        .sidebar { height: 100vh; background: #2c3e50; color: white; position: fixed; width: 240px; }
        .main-content { margin-left: 240px; padding: 40px; background: #f8f9fa; min-height: 100vh; }
        .sidebar a { color: rgba(255,255,255,0.7); text-decoration: none; padding: 15px 25px; display: block; }
        .sidebar a:hover, .sidebar a.active { color: white; background: rgba(255,255,255,0.1); }
        .stat-card { border: none; border-radius: 15px; box-shadow: 0 4px 15px rgba(0,0,0,0.05); }
    </style>
</head>
<body>

<div class="sidebar">
    <div class="p-4 fs-4 fw-bold border-bottom border-secondary mb-3">管理后台</div>
    <a href="AdminDashboard" class="active"><i class="bi bi-speedometer2 me-2"></i> 统计概览</a>
    <a href="ManageBooks"><i class="bi bi-book me-2"></i> 图书管理</a>
    <a href="ManageCategories" class="${pageContext.request.requestURI.contains('categories') ? 'active' : ''}">
        <i class="bi bi-tags me-2"></i> 分类管理
    </a>
    <a href="ManageUsers"><i class="bi bi-people me-2"></i> 用户管理</a>
    <a href="index" class="mt-5 text-info"><i class="bi bi-house-door me-2"></i> 返回书城</a>
</div>

<div class="main-content">
    <h2 class="fw-bold mb-4">系统概览</h2>
    <div class="row g-4">
        <div class="col-md-4">
            <div class="card stat-card p-4">
                <div class="d-flex justify-content-between">
                    <div>
                        <h6 class="text-muted">总藏书量</h6>
                        <h2 class="fw-bold m-0">${bookCount}</h2>
                    </div>
                    <i class="bi bi-journal-text fs-1 text-primary"></i>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card stat-card p-4">
                <div class="d-flex justify-content-between">
                    <div>
                        <h6 class="text-muted">注册用户</h6>
                        <h2 class="fw-bold m-0">${userCount}</h2>
                    </div>
                    <i class="bi bi-person-check fs-1 text-success"></i>
                </div>
            </div>
        </div>
<%--        <div class="col-md-4">--%>
<%--            <div class="card stat-card p-4">--%>
<%--                <div class="d-flex justify-content-between align-items-center">--%>
<%--                    <div>--%>
<%--                        <h6 class="text-muted">全部分类</h6>--%>
<%--                        <a href="ManageCategories" class="btn btn-sm btn-outline-primary mt-2">去管理</a>--%>
<%--                    </div>--%>
<%--                    <i class="bi bi-tags fs-1 text-info"></i>--%>
<%--                </div>--%>
<%--            </div>--%>
<%--        </div>--%>
    </div>
</div>

</body>
</html>