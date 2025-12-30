package cn.hzhsec.servlet.user;

import cn.hzhsec.dao.ClientDao;
import cn.hzhsec.dao.impl.ClientDaoImpl;
import cn.hzhsec.domain.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;


//添加收藏
@WebServlet("/AddToShelfServlet")
public class AddToShelfServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        String bookId = request.getParameter("bookId");

        if (user != null) {
            ClientDao clientDao = new ClientDaoImpl();
            // 调用你写好的 add_BookS 方法
            clientDao.add_BookS(user.getId(), bookId);
            // 收藏成功后跳回书架页
            response.sendRedirect("MyBookshelf");
        } else {
            response.sendRedirect("login.jsp");
        }
    }
}
