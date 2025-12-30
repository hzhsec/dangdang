package cn.hzhsec.servlet.admin.Bookmanage;


import cn.hzhsec.dao.impl.ManagerDaoImpl;
import cn.hzhsec.domain.Book;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.File;
import java.io.IOException;


//管理员添加书籍具体操作
@WebServlet("/BookAddServlet")
@MultipartConfig // 必须添加这个注解才能处理文件上传
public class BookAddServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        // 1. 获取数据并封装进 Book 对象
        Book book = new Book();
        book.setBook_name(request.getParameter("book_name"));
        book.setBook_author(request.getParameter("book_author"));
        book.setBook_desc(request.getParameter("book_desc"));

        // 关键：现在可以直接存进 book 对象了
        book.setLeixing_id(Integer.parseInt(request.getParameter("leixing_id")));

        // 2. 调用 DAO
        ManagerDaoImpl managerDao = new ManagerDaoImpl();
        String newId = managerDao.addBookWithCategory(book);

        if (newId != null) {
            // 3. 处理文件上传逻辑
            // 获取服务器上的绝对路径
            String imagePath = getServletContext().getRealPath("/images");
            String filePath = getServletContext().getRealPath("/files");

            System.out.println("上传文件路径为"+filePath);
            System.out.println("上传图片路径为"+imagePath);
            // 确保文件夹存在
            File imgDir = new File(imagePath);
            File fileDir = new File(filePath);
            if (!imgDir.exists()) imgDir.mkdirs();
            if (!fileDir.exists()) fileDir.mkdirs();

            // 保存封面：自动命名为 id.jpg
            Part coverPart = request.getPart("book_cover_file");
            coverPart.write(imagePath + File.separator + newId + ".jpg");

            // 保存电子书：自动命名为 id.txt (假设用户传的是 txt)
            Part filePart = request.getPart("book_content_file");
            filePart.write(filePath + File.separator + newId + ".txt");

            response.sendRedirect("ManageBooks");
        } else {
            response.sendRedirect("admin_add_book.jsp?error=db");
        }
    }
}