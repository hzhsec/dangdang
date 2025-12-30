<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>${book.book_name} - 详情 - 当当云阅读</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <style>
        body {
            font-family: 'Noto Sans SC', 'Microsoft YaHei', 'PingFang SC', sans-serif;
            background-color: #fcfcfc; color: #2c3e50;
        }
        .detail-container { margin-top: 80px; }
        .book-cover-large {
            width: 100%; max-width: 320px; border-radius: 15px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.1);
        }
        h1 {
            font-family: 'Source Han Serif SC', Georgia, serif;
        }

        .btn-collect { border: 2px solid #3498db; color: #3498db; font-weight: 600; }
        .btn-collect:hover { background-color: #3498db; color: white; }
        .description-box { line-height: 1.8; color: #7f8c8d; }
        /* 在 [detail.jsp](file://F:\class\dangdang\src\main\webapp\detail.jsp) 的 `<style>` 标签中修改 */
        .btn-blue {
            background-color: #0d6efd !important;
            border-color: #0d6efd !important;
            color: white !important;
            border: none;
            border-radius: 50px;
            padding: 12px 30px;
            font-weight: 600;
            box-shadow: 0 4px 15px rgba(13, 110, 253, 0.3);
            transition: all 0.3s ease;
        }

        .btn-blue:hover {
            background-color: #0b5ed7 !important;
            border-color: #0a58ca !important;
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(13, 110, 253, 0.4);
        }


    </style>
</head>
<body>

<jsp:include page="navbar.jsp" />

<div class="container detail-container">
    <div class="row g-5">
        <div class="col-md-5 text-center">
            <img src="images/${book.book_id}.jpg?v=<%=System.currentTimeMillis()%>" class="book-cover-large" alt="封面">
        </div>

        <div class="col-md-7">
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb mb-4">
                    <li class="breadcrumb-item"><a href="index">首页</a></li>
                    <li class="breadcrumb-item active">${book.book_name}</li>
                </ol>
            </nav>

            <h1 class="fw-bold mb-2">${book.book_name}</h1>
            <p class="fs-5 text-muted mb-4">${book.book_author} 著</p>

            <div class="mb-5">
                <h6 class="text-uppercase fw-bold text-dark small mb-3">简介</h6>
                <p class="description-box">${book.book_desc}</p>
            </div>

            <div class="d-flex gap-3">
                <a href="ReadBook?id=${book.book_id}&name=${book.book_name}" target="_blank" class="btn btn-lg px-5 rounded-pill shadow-sm btn-blue">
                    立即阅读
                </a>

                <c:if test="${not empty sessionScope.user}">
                    <form action="AddToShelfServlet" method="post">
                        <input type="hidden" name="bookId" value="${book.book_id}">
                        <button type="submit" class="btn btn-collect btn-lg px-4 rounded-pill">
                            <i class="bi bi-bookmark-plus me-1"></i> 加入书架
                        </button>
                    </form>
                </c:if>
            </div>

            <c:if test="${empty sessionScope.user}">
                <p class="mt-3 small text-muted"><i class="bi bi-info-circle me-1"></i> 登录后即可收藏到个人书架</p>
            </c:if>
        </div>
    </div>
</div>

<script src="js/jquery-2.0.3.min.js"></script>
<script src="js/bootstrap.min.js"></script>
</body>
</html>