package cn.hzhsec.servlet.admin.Bookmanage;


import cn.hzhsec.dao.ClientDao;
import cn.hzhsec.dao.ZhongleiDao;
import cn.hzhsec.dao.impl.ClientDaoImpl;
import cn.hzhsec.dao.impl.ZhongleiSDaoImpl;
import cn.hzhsec.domain.Book;
import cn.hzhsec.domain.User;
import cn.hzhsec.domain.Zhonglei;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;


//图书管理中转,显示管理员图书管理页面
@WebServlet("/ManageBooks")
public class ManageBooksServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 1. 权限拦截：确保只有管理员能进
        User user = (User) request.getSession().getAttribute("user");
        if (user == null || !"1".equals(user.getRol())) {
            response.sendRedirect("login.jsp");
            return;
        }

        // 2. 调用 DAO 获取所有书籍
        ClientDao clientDao = new ClientDaoImpl();
        List<Book> bookList = clientDao.search(""); // 传入空字符串查询全部

        ZhongleiDao zhongleiDao = new ZhongleiSDaoImpl();
        List<Zhonglei> categoryList = zhongleiDao.listAllZhonglei();
        request.setAttribute("categoryList", categoryList);

        // 3. 存入 Request 并转发
        request.setAttribute("bookList", bookList);
        request.getRequestDispatcher("admin_books.jsp").forward(request, response);
    }
}
