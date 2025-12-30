package cn.hzhsec.servlet.user;

import cn.hzhsec.dao.ClientDao;
import cn.hzhsec.dao.impl.ClientDaoImpl;
import cn.hzhsec.domain.Book;
import cn.hzhsec.domain.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;


//查看书架
@WebServlet("/MyBookshelf")
public class MyBookshelfServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        ClientDao clientDao = new ClientDaoImpl();
        // 调用你之前实现的 listMyBookJia 方法
        List<Book> myBooks = clientDao.listMyBookJia(user.getId());

        request.setAttribute("myBooks", myBooks);
        request.getRequestDispatcher("bookshelf.jsp").forward(request, response);
    }
}
