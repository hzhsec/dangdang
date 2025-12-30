<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>登录 - 当当云阅读</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f8f9fa; display: flex; align-items: center; justify-content: center; height: 100vh; margin: 0; }
        .login-card { width: 100%; max-width: 400px; padding: 40px; background: white; border-radius: 15px; box-shadow: 0 10px 30px rgba(0,0,0,0.05); }
        .form-control { border-radius: 10px; padding: 12px; border: 1px solid #eee; background-color: #fcfcfc; }
        .btn-primary { border-radius: 10px; padding: 12px; font-weight: bold; background-color: #3498db; border: none; }
        .btn-primary:hover { background-color: #2980b9; }
        .brand-text { font-weight: bold; color: #3498db; text-decoration: none; }
    </style>
</head>
<body>

<div class="login-card">
    <div class="text-center mb-4">
        <h3 class="fw-bold">欢迎回来</h3>
        <p class="text-muted">登录你的 <a href="index" class="brand-text">当当云阅读</a> 账号</p>
    </div>

    <% if(request.getAttribute("error") != null) { %>
    <div class="alert alert-danger py-2" style="font-size: 0.9rem;">
        <%= request.getAttribute("error") %>
    </div>
    <% } %>

    <form action="LoginServlet" method="post">
        <div class="mb-3">
            <label class="form-label text-muted small">电子邮箱</label>
            <input type="email" name="email" class="form-control" placeholder="name@example.com" required>
        </div>
        <div class="mb-4">
            <label class="form-label text-muted small">密码</label>
            <input type="password" name="password" class="form-control" placeholder="••••••••" required>
        </div>
        <button type="submit" class="btn btn-primary w-100 mb-3">立即登录</button>
        <div class="text-center">
            <span class="text-muted small">还没有账号？</span>
            <a href="register.jsp" class="small text-decoration-none">立即注册</a>
        </div>
    </form>
</div>

</body>
</html>