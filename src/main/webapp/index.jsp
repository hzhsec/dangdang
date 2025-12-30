<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>当当云阅读 - 探索知识的边界</title>

    <link href="https://fonts.loli.net/css2?family=Noto+Serif+SC:wght@700&family=Noto+Sans+SC:wght@300;400;500&display=swap" rel="stylesheet">
    <link href="https://cdn.bootcdn.net/ajax/libs/twitter-bootstrap/5.3.0/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">

    <style>
        :root {
            --bg-color: #fdfdfd;
            --text-main: #2c3e50;
            --accent-color: #3498db;
            --card-shadow: 0 12px 40px rgba(0,0,0,0.06);
            --hover-shadow: 0 20px 50px rgba(52, 152, 219, 0.15);
        }

        body {
            background-color: var(--bg-color);
            color: var(--text-main);
            font-family: 'Noto Sans SC', sans-serif;
            -webkit-font-smoothing: antialiased;
        }

        /* 玻璃拟态导航栏 */
        .navbar {
            background: rgba(255, 255, 255, 0.7) !important;
            backdrop-filter: blur(15px);
            border-bottom: 1px solid rgba(0,0,0,0.05);
            padding: 15px 0;
        }
        .navbar-brand { font-weight: 800; font-family: 'Noto Serif SC', serif; font-size: 1.5rem; }

        .search-input {
            border-radius: 30px;
            background-color: rgba(241, 243, 245, 0.8);
            border: 1px solid transparent !important;
            transition: all 0.3s;
            padding: 10px 25px;
        }
        .search-input:focus {
            background-color: #fff;
            box-shadow: 0 5px 15px rgba(0,0,0,0.08);
            width: 110% !important; /* 动态伸缩效果 */
        }

        /* 沉浸式英雄区 */
        .hero-section {
            padding: 100px 0 60px 0;
            background: radial-gradient(circle at top right, rgba(52, 152, 219, 0.05), transparent),
            radial-gradient(circle at bottom left, rgba(52, 152, 219, 0.03), transparent);
            position: relative;
        }
        .hero-title {
            font-family: 'Noto Serif SC', serif;
            font-size: 2.8rem;
            color: #1a1a1a;
            margin-bottom: 25px;
        }

        /* 分类标签美化 */
        .category-container {
            display: flex;
            justify-content: center;
            gap: 12px;
            flex-wrap: wrap;
        }
        .category-tag {
            padding: 8px 22px;
            border-radius: 50px;
            font-size: 0.9rem;
            color: #7f8c8d;
            background: #fff;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            border: 1px solid #eee;
            text-decoration: none;
        }
        .category-tag:hover, .category-tag.active {
            background: var(--accent-color);
            color: #fff;
            border-color: var(--accent-color);
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(52, 152, 219, 0.3);
        }

        /* 书籍网格与卡片 */
        .book-item {
            border: none;
            background: transparent;
            margin-bottom: 40px;
            perspective: 1000px;
        }
        .book-cover-wrapper {
            position: relative;
            overflow: hidden;
            border-radius: 14px;
            box-shadow: var(--card-shadow);
            aspect-ratio: 2/3;
            transition: all 0.4s ease;
        }
        .book-cover {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.6s cubic-bezier(0.165, 0.84, 0.44, 1);
        }
        .book-item:hover .book-cover-wrapper {
            transform: translateY(-10px) rotateY(5deg);
            box-shadow: var(--hover-shadow);
        }
        .book-item:hover .book-cover { transform: scale(1.1); }

        /* 书籍信息 */
        .book-info { padding: 18px 0; }
        .book-title {
            font-size: 1.05rem;
            font-weight: 700;
            color: #2c3e50;
            margin-bottom: 6px;
            transition: color 0.3s;
        }
        .book-item:hover .book-title { color: var(--accent-color); }
        .book-author { font-size: 0.85rem; color: #95a5a6; font-weight: 400; }

        /* 底部装饰 */
        .shelf-divider {
            height: 4px;
            background: rgba(0,0,0,0.03);
            border-radius: 2px;
            margin-top: -10px;
        }
    </style>
</head>
<body>
<c:if test="${not empty success}">
    <script>alert('${success}');</script>
    <% request.removeAttribute("success"); %>
</c:if>

<script src="js/jquery-2.0.3.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<nav class="navbar navbar-expand-lg sticky-top">
    <div class="container">
        <a class="navbar-brand text-primary" href="index">当当云阅读</a>

        <div class="collapse navbar-collapse justify-content-center">
            <form class="d-flex" style="width: 40%;" action="SearchServlet" method="get">
                <input class="form-control search-input"
                       type="search"
                       name="keyword"
                       placeholder="搜索书籍、作者..."
                       value="${searchKeyword}">
            </form>
        </div>

        <div class="d-flex align-items-center">
            <c:choose>
                <c:when test="${empty sessionScope.user}">
                    <a href="login.jsp" class="btn btn-link text-decoration-none text-muted me-2">登录</a>
                    <a href="register.jsp" class="btn btn-primary btn-sm rounded-pill px-4 py-2 shadow-sm">注册</a>
                </c:when>
                <c:otherwise>
                    <a href="MyBookshelf" class="me-4 text-dark position-relative" title="我的书架">
                        <i class="bi bi-bookmarks fs-4"></i>
                    </a>

                    <div class="dropdown">
                        <a href="#" class="dropdown-toggle text-dark text-decoration-none fw-medium"
                           data-bs-toggle="dropdown">
                                ${sessionScope.user.username}
                        </a>
                        <ul class="dropdown-menu dropdown-menu-end shadow border-0 mt-3 animate slideIn">
                            <li><a class="dropdown-item py-2" href="profile.jsp"><i class="bi bi-person me-2"></i>个人设置</a></li>
                            <c:if test="${sessionScope.user.rol == '1'}">
                                <li><a class="dropdown-item py-2 text-primary" href="AdminDashboard"><i class="bi bi-shield-check me-2"></i>管理后台</a></li>
                            </c:if>
                            <li><hr class="dropdown-divider"></li>
                            <li><a class="dropdown-item py-2 text-danger" href="LogoutServlet"><i class="bi bi-box-arrow-right me-2"></i>退出登录</a></li>
                        </ul>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</nav>

<header class="hero-section">
    <div class="container text-center">
        <h1 class="hero-title">书城</h1>
        <p class="text-muted mb-5">阅见的每一本书，都是通往世界的阶梯</p>

        <div class="category-container">
            <a href="index" class="category-tag ${empty param.cat ? 'active' : ''}">全部藏书</a>
            <c:forEach items="${categoryList}" var="cat">
                <a href="index?cat=${cat.zhonglei_name}"
                   class="category-tag ${param.cat == cat.zhonglei_name ? 'active' : ''}">
                        ${cat.zhonglei_name}
                </a>
            </c:forEach>
        </div>
    </div>
</header>

<main class="container my-5">
    <c:if test="${not empty searchKeyword}">
        <div class="mb-5 d-flex align-items-center p-3 bg-white rounded-3 shadow-sm border-start border-primary border-4">
            <i class="bi bi-search text-primary me-3 fs-5"></i>
            <div>
                <span class="text-muted">搜索：</span>
                <span class="fw-bold">"${searchKeyword}"</span>
                <span class="text-muted ms-2">共找到 ${bookList.size()} 本书</span>
            </div>
            <a href="index" class="ms-auto btn btn-sm btn-light rounded-pill">清除结果</a>
        </div>
    </c:if>

    <div class="row row-cols-2 row-cols-md-3 row-cols-lg-5 g-5">
        <c:forEach items="${bookList}" var="book">
            <div class="col">
                <div class="book-item">
                    <a href="BookDetail?id=${book.book_id}" class="text-decoration-none">
                        <div class="book-cover-wrapper">
                            <img src="images/${book.book_id}.jpg?v=<%=System.currentTimeMillis()%>" class="book-cover">
                        </div>
                        <div class="book-info">
                            <div class="book-title text-truncate">${book.book_name}</div>
                            <div class="book-author">${book.book_author} 著</div>
                        </div>
                        <div class="shelf-divider"></div>
                    </a>
                </div>
            </div>
        </c:forEach>

        <c:if test="${empty bookList}">
            <div class="col-12 text-center py-5">
                <div class="py-5">
                    <i class="bi bi-journal-x display-1 text-light mb-4 d-block"></i>
                    <h4 class="text-muted">暂无相关藏书</h4>
                    <a href="index" class="btn btn-outline-primary rounded-pill mt-3">回到书城首页</a>
                </div>
            </div>
        </c:if>
    </div>
</main>


</body>
</html>