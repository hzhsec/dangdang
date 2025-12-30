package cn.hzhsec.servlet.user;


import cn.hzhsec.dao.ClientDao;
import cn.hzhsec.dao.impl.ClientDaoImpl;
import cn.hzhsec.domain.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;


//修改个人信息
@WebServlet("/UpdateProfile")
public class UpdateProfileServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        // 1. 获取当前 Session 中的用户
        HttpSession session = request.getSession();
        User currentUser = (User) session.getAttribute("user");

        if (currentUser == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // 2. 获取表单新数据
        String newName = request.getParameter("username");
        String newPass = request.getParameter("password");

        // 3. 更新对象并写入数据库
        currentUser.setUsername(newName);
        currentUser.setPassword(newPass);

        ClientDao clientDao = new ClientDaoImpl();
        clientDao.update_personInfo(currentUser.getId(), currentUser);

        // 4. 重要：更新 Session 里的对象，确保导航栏同步变化
        session.setAttribute("user", currentUser);
        request.setAttribute("success", "修改成功");

        // 重定向回个人中心并带上成功标记
//        response.sendRedirect("profile.jsp?status=success");
        request.getRequestDispatcher("index.jsp").forward(request, response);
    }
}