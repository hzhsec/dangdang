package cn.hzhsec.servlet.admin.Usermanage;

import cn.hzhsec.dao.ManagerDao;
import cn.hzhsec.dao.impl.ManagerDaoImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;


//管理员删除用户
@WebServlet("/DeleteUser")
public class DeleteUserServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String userId = request.getParameter("id");

        ManagerDao managerDao = new ManagerDaoImpl();
        boolean success = managerDao.deleteUser(userId);

        // 删除后回到用户管理列表
        response.sendRedirect("ManageUsers");
    }
}
