<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>上架新书 - 当当云阅读后台</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <style>
        body { background-color: #f8f9fa; }
        .sidebar { height: 100vh; background: #2c3e50; position: fixed; width: 240px; color: white; }
        .main-content { margin-left: 240px; padding: 40px; }
        .sidebar a { color: rgba(255,255,255,0.7); text-decoration: none; padding: 15px 25px; display: block; }
        .sidebar a:hover, .sidebar a.active { background: rgba(255,255,255,0.1); color: white; border-left: 4px solid #3498db; }
        .form-card { background: white; border-radius: 15px; box-shadow: 0 4px 20px rgba(0,0,0,0.05); max-width: 800px; }
        .form-control:focus { border-color: #3498db; box-shadow: none; }
    </style>
</head>
<body>

<div class="sidebar">
    <div class="p-4 fs-4 fw-bold border-bottom border-secondary mb-3">管理中心</div>
    <a href="AdminDashboard"><i class="bi bi-speedometer2 me-2"></i> 统计概览</a>
    <a href="ManageBooks" class="active"><i class="bi bi-book me-2"></i> 图书管理</a>
    <a href="ManageCategories" class="${pageContext.request.requestURI.contains('categories') ? 'active' : ''}">
        <i class="bi bi-tags me-2"></i> 分类管理
    </a>
    <a href="ManageUsers"><i class="bi bi-people me-2"></i> 用户管理</a>
    <a href="index" class="mt-5 text-info"><i class="bi bi-house-door me-2"></i> 返回前台</a>
</div>

<div class="main-content">
    <nav aria-label="breadcrumb" class="mb-4">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="ManageBooks" class="text-decoration-none">图书管理</a></li>
            <li class="breadcrumb-item active">上架新书</li>
        </ol>
    </nav>

    <div class="form-card p-5">
        <div class="d-flex align-items-center mb-4 text-primary">
            <i class="bi bi-cloud-upload fs-2 me-3"></i>
            <h3 class="fw-bold m-0">发布电子书资源</h3>
        </div>

        <form action="BookAddServlet" method="post" enctype="multipart/form-data">
            <div class="row">
                <div class="col-md-6 mb-3">
                    <label class="form-label fw-bold small">书籍名称</label>
                    <input type="text" name="book_name" class="form-control" required>
                </div>
                <div class="col-md-6 mb-3">
                    <label class="form-label fw-bold small">作者</label>
                    <input type="text" name="book_author" class="form-control" required>
                </div>
            </div>

            <div class="mb-3">
                <label class="form-label fw-bold small text-primary">上传封面 (.jpg)</label>
                <input type="file" name="book_cover_file" class="form-control" accept="image/jpeg" required>
            </div>

            <div class="mb-3">
                <label class="form-label fw-bold small text-success">上传电子书 (.txt/.pdf)</label>
                <input type="file" name="book_content_file" class="form-control" accept=".txt,.pdf" required>
            </div>
            <div class="mb-3">
                <label class="form-label fw-bold small text-muted">所属分类</label>
                <select name="leixing_id" class="form-select" required>
                    <option value="">-- 请选择分类 --</option>
                    <c:forEach items="${categoryList}" var="cat">
                        <option value="${cat.id}">${cat.zhonglei_name}</option>
                    </c:forEach>
                </select>
            </div>
            <div class="mb-4">
                <label class="form-label fw-bold small">书籍简介</label>
                <textarea name="book_desc" class="form-control" rows="4"></textarea>
            </div>

            <button type="submit" class="btn btn-primary px-5 rounded-pill">确认发布并上传</button>
        </form>
    </div>
</div>

</body>
</html>