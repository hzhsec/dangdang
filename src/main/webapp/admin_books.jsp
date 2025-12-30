<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>图书管理 - 当当云阅读后台</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <style>
        body { background-color: #f8f9fa; }
        .sidebar { height: 100vh; background: #2c3e50; position: fixed; width: 240px; color: white; }
        .main-content { margin-left: 240px; padding: 40px; }
        .sidebar a { color: rgba(255,255,255,0.7); text-decoration: none; padding: 15px 25px; display: block; transition: 0.3s; }
        .sidebar a:hover, .sidebar a.active { background: rgba(255,255,255,0.1); color: white; border-left: 4px solid #3498db; }
        .table-card { background: white; border-radius: 15px; box-shadow: 0 4px 20px rgba(0,0,0,0.05); padding: 25px; }
        .book-img-sm { width: 45px; height: 60px; object-fit: cover; border-radius: 4px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); }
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
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="fw-bold m-0">图书资源管理</h2>
        <a href="ToBookAdd" class="btn btn-primary rounded-pill px-4">
            <i class="bi bi-plus-lg me-1"></i> 上架新书籍
        </a>
    </div>

    <div class="table-card">
        <table class="table table-hover align-middle">
            <thead class="table-light">
            <tr>
                <th style="width: 80px;">ID</th>
                <th style="width: 100px;">封面</th>
                <th>书籍名称</th>
                <th>作者</th>
                <th>上架时间</th>
                <th class="text-center">操作</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach items="${bookList}" var="book">
                <tr>
                    <td class="text-muted">#${book.book_id}</td>
                    <td>
                        <img src="images/${book.book_id}.jpg?v=<%=System.currentTimeMillis()%>"
                             onerror="this.src='https://via.placeholder.com/45x60?text=No'"
                             class="book-img-sm">
                    </td>
                    <td>
                        <div class="fw-bold text-dark">${book.book_name}</div>
                        <div class="small text-muted text-truncate" style="max-width: 200px;">${book.book_desc}</div>
                    </td>
                    <td><span class="badge bg-light text-dark border">${book.book_author}</span></td>
                    <td class="small text-muted">${book.book_date}</td>
                    <td class="text-center">
                        <div class="btn-group shadow-sm">
                            <a href="ToBookEdit?id=${book.book_id}" class="btn btn-sm btn-white border">编辑</a>
                            <a href="DeleteBookServlet?id=${book.book_id}"
                               class="btn btn-sm btn-outline-danger"
                               onclick="return confirm('确定要永久下架《${book.book_name}》吗？')">下架</a>
                        </div>
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>

        <c:if test="${empty bookList}">
            <div class="text-center py-5 text-muted">
                <i class="bi bi-journal-x fs-1"></i>
                <p class="mt-2">目前库中没有任何书籍</p>
            </div>
        </c:if>
    </div>
</div>

<script src="js/jquery-2.0.3.min.js"></script>
<script src="js/bootstrap.min.js"></script>
</body>
</html>