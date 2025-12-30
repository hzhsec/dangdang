<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!-- 在head部分添加 -->
<link href="https://fonts.loli.net/css2?family=Noto+Sans+SC:wght@300;400;500;700&display=swap" rel="stylesheet">
<link href="https://cdn.bootcdn.net/ajax/libs/twitter-bootstrap/5.3.0/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
<nav class="navbar navbar-expand-lg sticky-top">
    <div class="container">
        <a class="navbar-brand text-primary fw-bold" href="index">返回主页</a>


        <div class="d-flex align-items-center">
            <c:choose>
                <c:when test="${empty sessionScope.user}">
                    <a href="login.jsp" class="btn btn-link text-decoration-none text-muted">登录</a>
                    <a href="register.jsp" class="btn btn-blue btn-sm rounded-pill px-3">开启阅读</a>
                </c:when>

                <c:otherwise>
                    <a href="MyBookshelf" class="me-4 text-dark d-flex align-items-center text-decoration-none" title="我的书架">
<%--                        <span class="ms-1 d-none d-lg-inline small">书架  </span>--%>
                        <i class="bi bi-bookmarks fs-4"></i>

                    </a>

                    <div class="dropdown">
                        <a href="#" class="dropdown-toggle text-dark text-decoration-none d-flex align-items-center"
                           data-bs-toggle="dropdown" aria-expanded="false">
                            <span class="me-1">${sessionScope.user.username}</span>
<%--                            <i class="bi bi-caret-down-fill small"></i>--%>
                        </a>

                        <ul class="dropdown-menu dropdown-menu-end shadow-sm border-0 mt-2">
                            <li><a class="dropdown-item py-2" href="profile.jsp">
                                <i class="bi bi-person me-2"></i>个人设置
                            </a></li>

                            <c:if test="${sessionScope.user.rol == '1'}">
                                <li><a class="dropdown-item py-2 text-primary" href="AdminDashboard">
                                    <i class="bi bi-shield-check me-2"></i>后台管理
                                </a></li>
                            </c:if>

                            <li><hr class="dropdown-divider"></li>

                            <li><a class="dropdown-item py-2 text-danger" href="LogoutServlet">
                                <i class="bi bi-box-arrow-right me-2"></i>退出登录
                            </a></li>
                        </ul>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</nav>