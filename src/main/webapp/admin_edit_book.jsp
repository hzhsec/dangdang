<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>编辑图书 - 后台管理</title>
    <link href="https://cdn.bootcdn.net/ajax/libs/twitter-bootstrap/5.3.0/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">

    <style>
        body { background-color: #f4f7f6; font-family: 'Segoe UI', 'Microsoft YaHei', sans-serif; }
        .edit-container { max-width: 1000px; margin: 50px auto; }
        /* 玻璃拟态卡片 */
        .edit-card {
            background: #fff;
            border: none;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.05);
            overflow: hidden;
        }
        .form-label { color: #6c757d; font-size: 0.85rem; margin-bottom: 8px; }
        .form-control, .form-select {
            border-radius: 10px;
            background-color: #f8f9fa;
            border: 1px solid #f1f1f1;
            padding: 12px 15px;
        }
        .form-control:focus {
            background-color: #fff;
            border-color: #3498db;
            box-shadow: 0 0 0 0.25 mil rem rgba(52, 152, 219, 0.1);
        }
        .current-cover-box {
            background: #f8f9fa;
            border-radius: 15px;
            padding: 20px;
            text-align: center;
        }
        .current-cover-img {
            width: 150px;
            aspect-ratio: 2/3;
            object-fit: cover;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
    </style>
</head>
<body>

<div class="container edit-container">
    <div class="mb-4">
        <a href="ManageBooks" class="text-decoration-none text-muted small">
            <i class="bi bi-chevron-left"></i> 返回图书列表
        </a>
    </div>

    <div class="edit-card">
        <div class="row g-0">
            <div class="col-lg-8 p-5">
                <h4 class="fw-bold mb-4 text-dark">修改书籍资源</h4>

                <form action="BookUpdateServlet" method="post" enctype="multipart/form-data">
                    <input type="hidden" name="book_id" value="${book.book_id}">

                    <div class="row g-3 mb-4">
                        <div class="col-md-6">
                            <label class="form-label fw-bold"><i class="bi bi-bookmark-fill me-1"></i>书籍名称</label>
                            <input type="text" name="book_name" class="form-control" value="${book.book_name}" required>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label fw-bold"><i class="bi bi-person-fill me-1"></i>作者</label>
                            <input type="text" name="book_author" class="form-control" value="${book.book_author}" required>
                        </div>
                    </div>

<%--                    <div class="mb-4">--%>
<%--                        <label class="form-label fw-bold"><i class="bi bi-tags-fill me-1"></i>更换分类</label>--%>
<%--                        <select name="category_name" class="form-select">--%>
<%--                            <option value="">-- 保持原分类 --</option>--%>
<%--                            <c:forEach items="${categoryList}" var="cat">--%>
<%--                                <option value="${cat.zhonglei_name}">${cat.zhonglei_name}</option>--%>
<%--                            </c:forEach>--%>
<%--                        </select>--%>
<%--                    </div>--%>

                    <div class="mb-4">
                        <label class="form-label fw-bold small text-muted">更换分类</label>
                        <select name="leixing_id" class="form-select">
                            <option value="">-- 保持原分类 --</option>
                            <c:forEach items="${categoryList}" var="cat">
                                <option value="${cat.id}">${cat.zhonglei_name}</option>
                            </c:forEach>
                        </select>
                    </div>

                    <div class="mb-4">
                        <label class="form-label fw-bold text-primary"><i class="bi bi-image me-1"></i>修改封面文件</label>
                        <input type="file" name="book_cover_file" class="form-control" accept="image/jpeg">
                        <div class="form-text small mt-2">提示：仅在需要更换图片时上传。</div>
                    </div>

                    <div class="mb-4">
                        <label class="form-label fw-bold"><i class="bi bi-card-text me-1"></i>内容简介</label>
                        <textarea name="book_desc" class="form-control" rows="5">${book.book_desc}</textarea>
                    </div>

                    <div class="d-grid">
                        <button type="submit" class="btn btn-warning btn-lg text-white fw-bold shadow-sm rounded-pill">
                            确认保存修改
                        </button>
                    </div>
                </form>
            </div>

            <div class="col-lg-4 bg-light p-5 border-start d-none d-lg-block">
                <div class="h-100 d-flex flex-column justify-content-center">
                    <h6 class="text-center fw-bold text-muted mb-4">当前资源状态</h6>
                    <div class="current-cover-box mb-4">
                        <img src="images/${book.book_id}.jpg?v=<%=System.currentTimeMillis()%>" class="current-cover-img" alt="封面">
                        <p class="mt-3 mb-0 small text-muted">书籍 ID: #${book.book_id}</p>
                    </div>
                    <div class="alert alert-info border-0 small">
                        <i class="bi bi-info-circle me-2"></i> 修改信息将即时同步至用户书架，请谨慎操作。
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>