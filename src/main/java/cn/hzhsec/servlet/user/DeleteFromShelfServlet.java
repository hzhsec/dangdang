package cn.hzhsec.servlet.user;

import cn.hzhsec.dao.ClientDao;
import cn.hzhsec.dao.impl.ClientDaoImpl;
import cn.hzhsec.domain.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;



//删除收藏
@WebServlet("/DeleteFromShelf")
public class DeleteFromShelfServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 1. 获取当前登录用户
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        // 安全检查：如果没登录，跳到登录页
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // 2. 获取要删除的书籍 ID (来自链接参数 ?bookId=xxx)
        String bookId = request.getParameter("bookId");
        String userId = user.getId();

        if (bookId != null && !bookId.isEmpty()) {
            // 3. 调用你写好的 DAO 方法执行删除
            ClientDao clientDao = new ClientDaoImpl();
            clientDao.del_shujia(userId, bookId);
        }

        // 4. 删除完成后，重定向回到书架列表 Servlet，刷新页面数据
        // 注意：这里要跳到 MyBookshelf (Servlet)，而不是 bookshelf.jsp (静态页面)
        response.sendRedirect("MyBookshelf");
    }
}