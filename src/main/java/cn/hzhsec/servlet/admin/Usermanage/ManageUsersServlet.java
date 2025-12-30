package cn.hzhsec.servlet.admin.Usermanage;

import cn.hzhsec.dao.ManagerDao;
import cn.hzhsec.dao.impl.ManagerDaoImpl;
import cn.hzhsec.domain.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;


//用户管理中转,显示管理员用户管理页面
@WebServlet("/ManageUsers")
public class ManageUsersServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // --- 核心修复：解决乱码 ---
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        // 1. 权限检查（只有管理员能看用户列表）
        User loginUser = (User) request.getSession().getAttribute("user");
        if (loginUser == null || !"1".equals(loginUser.getRol())) {
            response.sendRedirect("login.jsp");
            return;
        }

        // 2. 调用 ManagerDao 获取数据
        ManagerDao managerDao = new ManagerDaoImpl();
        List<User> userList = managerDao.getAllUsers();

        // 3. 传值并跳转
        request.setAttribute("userList", userList);
        request.getRequestDispatcher("admin_users.jsp").forward(request, response);
    }
}
