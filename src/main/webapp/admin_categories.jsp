<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>分类管理 - 当当云阅读后台</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <style>
        body { background-color: #f8f9fa; }
        .sidebar { height: 100vh; background: #2c3e50; position: fixed; width: 240px; color: white; }
        .main-content { margin-left: 240px; padding: 40px; }
        .sidebar a { color: rgba(255,255,255,0.7); text-decoration: none; padding: 15px 25px; display: block; }
        .sidebar a:hover, .sidebar a.active { background: rgba(255,255,255,0.1); color: white; border-left: 4px solid #3498db; }
        .card { border: none; border-radius: 12px; box-shadow: 0 4px 12px rgba(0,0,0,0.05); }
    </style>
</head>
<body>

<div class="sidebar">
    <div class="p-4 fs-4 fw-bold border-bottom border-secondary mb-3">管理中心</div>
    <a href="AdminDashboard"><i class="bi bi-speedometer2 me-2"></i> 统计概览</a>
    <a href="ManageBooks"><i class="bi bi-book me-2"></i> 图书管理</a>
    <a href="ManageCategories" class="active"><i class="bi bi-tags me-2"></i> 分类管理</a>
    <a href="ManageUsers"><i class="bi bi-people me-2"></i> 用户管理</a>
    <a href="index" class="mt-5 text-info"><i class="bi bi-house-door me-2"></i> 返回前台</a>
</div>

<div class="main-content">
    <h2 class="fw-bold mb-4">图书分类管理</h2>

    <div class="row">
        <div class="col-md-7">
            <div class="card p-4">
                <h5 class="mb-3 fw-bold">已有分类</h5>
                <table class="table table-hover">
                    <thead class="table-light">
                    <tr>
                        <th>分类名称</th>
                        <th>操作</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach items="${categoryList}" var="cat">
                        <tr>
                            <td><span class="badge bg-info-subtle text-info border border-info-subtle px-3">${cat.zhonglei_name}</span></td>
                            <td>
                                <a href="DeleteCategory?name=${cat.zhonglei_name}"
                                   class="btn btn-sm btn-link text-danger text-decoration-none"
                                   onclick="return confirm('确定要删除分类【${cat.zhonglei_name}】吗？')">
                                    删除
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>

        <div class="col-md-5">
            <div class="card p-4">
                <h5 class="mb-3 fw-bold">新增分类</h5>
                <form action="AddCategoryServlet" method="post">
                    <div class="mb-3">
                        <label class="form-label small text-muted">分类名称</label>
                        <input type="text" name="categoryName" class="form-control" placeholder="如：人工智能、网络安全" required>
                    </div>
                    <button type="submit" class="btn btn-primary w-100 rounded-pill">确认添加</button>
                </form>
            </div>
        </div>
    </div>
</div>

</body>
</html>