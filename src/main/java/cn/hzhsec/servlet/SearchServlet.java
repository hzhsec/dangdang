package cn.hzhsec.servlet;


import cn.hzhsec.dao.ClientDao;
import cn.hzhsec.dao.ZhongleiDao;
import cn.hzhsec.dao.impl.ClientDaoImpl;
import cn.hzhsec.dao.impl.ZhongleiSDaoImpl;
import cn.hzhsec.domain.Book;
import cn.hzhsec.domain.Zhonglei;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;



//搜索书籍
@WebServlet("/SearchServlet")
public class SearchServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 1. 处理编码，防止搜索中文关键词乱码
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        // 2. 获取搜索框输入的关键词
        String keyword = request.getParameter("keyword");

        // 3. 调用 DAO 层的模糊查询方法
        ClientDao clientDao = new ClientDaoImpl();
        List<Book> bookList = clientDao.search(keyword);

        // 4. 为了让侧边栏/英雄区的分类不消失，还需要查一遍分类
        ZhongleiDao zhongleiDao = new ZhongleiSDaoImpl();
        List<Zhonglei> categoryList = zhongleiDao.listAllZhonglei();

        // 5. 将结果塞回 Request
        request.setAttribute("bookList", bookList);
        request.setAttribute("categoryList", categoryList);

        // 传递当前关键词回页面，方便在搜索框显示“你正在搜：xxx”
        request.setAttribute("searchKeyword", keyword);

        // 6. 转发回 index.jsp 展示结果
        request.getRequestDispatcher("index.jsp").forward(request, response);
    }
}