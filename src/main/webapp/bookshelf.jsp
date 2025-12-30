<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>我的云书架 - 当当云阅读</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <style>
        body { background-color: #fcfcfc; }
        .shelf-title { font-weight: 800; font-size: 2rem; margin-bottom: 2rem; }
        .book-card-shelf { border: none; background: white; border-radius: 12px; padding: 15px; box-shadow: 0 4px 15px rgba(0,0,0,0.03); }
        .book-img { width: 80px; height: 110px; object-fit: cover; border-radius: 6px; }
    </style>
</head>
<body>

<jsp:include page="navbar.jsp" />

<main class="container my-5">
    <h1 class="shelf-title">我的书架 <small class="text-muted fs-5">(${myBooks.size()} 本)</small></h1>

    <div class="row row-cols-1 row-cols-md-2 row-cols-lg-3 g-4">
        <c:forEach items="${myBooks}" var="book">
            <div class="col">
                <div class="book-card-shelf d-flex align-items-center">
                    <img src="images/${book.book_id}.jpg?v=<%=System.currentTimeMillis()%>"
                         onerror="this.src='https://via.placeholder.com/80x110?text=Book'"
                         class="book-img me-3 shadow-sm">

                    <div class="flex-grow-1">
                        <h6 class="fw-bold mb-1">${book.book_name}</h6>
                        <p class="small text-muted mb-3">${book.book_author}</p>

                        <div class="btn-group btn-group-sm">
                            <a href="ReadBook?id=${book.book_id}&name=${book.book_name}" target="_blank" class="btn btn-outline-primary px-3">阅读</a>
                            <a href="DeleteFromShelf?bookId=${book.book_id}" class="btn btn-outline-danger"
                               onclick="return confirm('确定要移除此书吗？')">移除</a>
                        </div>
                    </div>
                </div>
            </div>
        </c:forEach>

        <c:if test="${empty myBooks}">
            <div class="col-12 text-center py-5">
                <p class="text-muted">书架空空如也，去 <a href="index">书城</a> 逛逛吧</p>
            </div>
        </c:if>
    </div>
</main>

<script src="js/jquery-2.0.3.min.js"></script>
<script src="js/bootstrap.min.js"></script>
</body>
</html>