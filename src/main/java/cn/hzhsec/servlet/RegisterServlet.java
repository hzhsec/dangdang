package cn.hzhsec.servlet;
import cn.hzhsec.dao.ClientDao;
import cn.hzhsec.dao.impl.ClientDaoImpl;
import cn.hzhsec.domain.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;



//注册用户
@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 设置编码，防止中文用户名乱码
        request.setCharacterEncoding("UTF-8");

        // 1. 获取表单数据
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // 2. 封装成 User 对象
        User user = new User();
        user.setUsername(username);
        user.setEmail(email);
        user.setPassword(password);

        // 3. 调用 DAO 执行注册
        ClientDao clientDao = new ClientDaoImpl();
        boolean success = clientDao.register(user);

        if (success) {
            // 注册成功，跳到登录页
            response.sendRedirect("login.jsp?msg=register_success");
        } else {
            // 注册失败（如邮箱重复），回注册页并提示
            request.setAttribute("error", "该邮箱已被注册，请更换邮箱或直接登录");
            request.getRequestDispatcher("register.jsp").forward(request, response);
        }
    }
}