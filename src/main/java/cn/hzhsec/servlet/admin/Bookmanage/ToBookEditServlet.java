package cn.hzhsec.servlet.admin.Bookmanage;


import cn.hzhsec.dao.ZhongleiDao;
import cn.hzhsec.dao.impl.ManagerDaoImpl;
import cn.hzhsec.dao.impl.ZhongleiSDaoImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

//中转到管理员编辑书籍页面,将分类和书籍详情传进去,提供修改

@WebServlet("/ToBookEdit")
public class ToBookEditServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("id");
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        ManagerDaoImpl dao = new ManagerDaoImpl();
        ZhongleiDao categoryDao = new ZhongleiSDaoImpl();

        // 查书籍详情 + 查全部分类（用于下拉框选择）
        request.setAttribute("book", dao.getBookById(id));
        request.setAttribute("categoryList", categoryDao.listAllZhonglei());

        request.getRequestDispatcher("admin_edit_book.jsp").forward(request, response);
    }
}
