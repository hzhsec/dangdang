package cn.hzhsec.servlet.filter;

import cn.hzhsec.domain.User;

import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.*;
import java.io.IOException;

@WebFilter(urlPatterns = {"/AdminDashboard", "/ManageBooks", "/ManageUsers", "/ManageCategories"})
public class AuthFilter implements Filter {
    public void doFilter(ServletRequest req, ServletResponse resp, FilterChain chain) throws IOException, ServletException {
        HttpServletRequest request = (HttpServletRequest) req;
        HttpServletResponse response = (HttpServletResponse) resp;

        // 1. 获取 Session 中的用户
        User user = (User) request.getSession().getAttribute("user");

        // 2. 权限判定
        if (user == null) {
            // 未登录，直接【重定向】到登录页，此时 URL 会变
            response.sendRedirect(request.getContextPath() + "/login.jsp");
        } else if (!"1".equals(user.getRol())) {
            // 已登录但不是管理员，强制跳回书城首页
            response.sendRedirect(request.getContextPath() + "/index");
        } else {
            // 权限通过，放行
            chain.doFilter(req, resp);
        }
    }
}
