package cn.hzhsec.servlet;

import java.io.*;

import cn.hzhsec.dao.ClientDao;
import cn.hzhsec.dao.impl.ClientDaoImpl;
import cn.hzhsec.domain.User;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import javax.servlet.annotation.*;


//登录页面
@WebServlet(name = "LoginServlet", value = "/LoginServlet")
public class LoginServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 1. 获取表单数据
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // 2. 调用 DAO 验证
        ClientDao clientDao = new ClientDaoImpl();
        User user = clientDao.login(email, password);

        if (user != null) {
            HttpSession session = request.getSession();
            session.setAttribute("user", user);

            // 核心跳转判断：
            if ("1".equals(user.getRol())) {
                // 如果是管理员 (ro=1)，跳转到管理员仪表盘 Servlet
                response.sendRedirect("AdminDashboard");
            } else {
                // 如果是普通用户 (ro=0)，跳转到书城首页 Servlet
                response.sendRedirect("index");
            }
        } else {
            request.setAttribute("error", "邮箱或密码错误");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}