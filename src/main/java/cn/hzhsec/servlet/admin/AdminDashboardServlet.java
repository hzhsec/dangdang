package cn.hzhsec.servlet.admin;


import cn.hzhsec.dao.ManagerDao;
import cn.hzhsec.dao.impl.ManagerDaoImpl;
import cn.hzhsec.domain.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

//管理员主页
@WebServlet("/AdminDashboard")
public class AdminDashboardServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 权限检查：防止普通用户绕过登录访问后台
        User user = (User) request.getSession().getAttribute("user");
        if (user == null || !"1".equals(user.getRol())) {
            response.sendRedirect("login.jsp");
            return;
        }

        ManagerDao managerDao = new ManagerDaoImpl();
        int bookCount = managerDao.getTotalBookCount();
        int userCount = managerDao.getTotalUserCount();

        request.setAttribute("bookCount", bookCount);
        request.setAttribute("userCount", userCount);
        request.getRequestDispatcher("admin_dashboard.jsp").forward(request, response);
    }
}