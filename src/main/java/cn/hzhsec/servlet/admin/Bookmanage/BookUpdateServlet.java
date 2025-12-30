package cn.hzhsec.servlet.admin.Bookmanage;


import cn.hzhsec.dao.impl.ManagerDaoImpl;
import cn.hzhsec.domain.Book;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.File;
import java.io.IOException;

//管理员修改书籍信息
@WebServlet("/BookUpdateServlet")
@MultipartConfig
public class BookUpdateServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String id = request.getParameter("book_id");
        String name = request.getParameter("book_name");
        String author = request.getParameter("book_author");
        String desc = request.getParameter("book_desc");
        String leixing_id=request.getParameter("leixing_id");
        ManagerDaoImpl managerDao = new ManagerDaoImpl();

        // 1. 更新书籍数据库
        Book book = new Book();
        book.setBook_id(id);
        book.setBook_name(name);
        book.setBook_author(author);
        book.setBook_desc(desc);


//        更新分类信息
        // 获取前端传来的分类 ID 字符串


// 增加健壮性校验
        if (leixing_id != null && !leixing_id.isEmpty()) {
            // 只有当字符串不为空时，才尝试转换
            book.setLeixing_id(Integer.parseInt(leixing_id));
            managerDao.updateBookWithCategory(book);
        }
        managerDao.updateBook(book);

        // 2. 处理封面更新（如果用户上传了新图）
        Part coverPart = request.getPart("book_cover_file");
        if (coverPart != null && coverPart.getSize() > 0) {
            String imagePath = getServletContext().getRealPath("/images");
            coverPart.write(imagePath + File.separator + id + ".jpg");
        }

        response.sendRedirect("ManageBooks");
    }
}
