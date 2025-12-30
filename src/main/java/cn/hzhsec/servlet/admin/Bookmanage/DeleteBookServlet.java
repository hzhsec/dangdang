package cn.hzhsec.servlet.admin.Bookmanage;


import cn.hzhsec.dao.ManagerDao;
import cn.hzhsec.dao.impl.ManagerDaoImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

//管理员删除书籍
@WebServlet("/DeleteBookServlet")
public class DeleteBookServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String bookId = request.getParameter("id");

        ManagerDao managerDao = new ManagerDaoImpl();
        boolean success = managerDao.deleteBook(bookId);

        // 无论成功失败，都重定向回列表页刷新
        response.sendRedirect("ManageBooks");
    }
}
