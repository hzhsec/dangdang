package cn.hzhsec.servlet;

import cn.hzhsec.dao.ClientDao;
import cn.hzhsec.dao.ZhongleiDao;
import cn.hzhsec.dao.impl.ClientDaoImpl;
import cn.hzhsec.dao.impl.ZhongleiSDaoImpl;
import cn.hzhsec.domain.Book;
import cn.hzhsec.domain.Zhonglei;

import java.io.*;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import javax.servlet.annotation.*;


//书籍主页
@WebServlet(name = "IndexServlet", value = "/index")// 必须与 index.jsp 里的 href="index" 对应
public class IndexServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ClientDao clientDao = new ClientDaoImpl();
        ZhongleiDao zhongleiDao = new ZhongleiSDaoImpl();

        String cat = request.getParameter("cat");      // 分类参数
        String keyword = request.getParameter("keyword"); // 搜索参数
        String status=request.getParameter("status");

        if(status!=null){
            response.setContentType("text/html;charset=UTF-8");
            PrintWriter out = response.getWriter();
            out.println("<script>alert('修改成功'); history.back();</script>");
            out.flush();
        }
        List<Book> bookList;

        if (cat != null && !cat.isEmpty()) {
            // 如果有分类参数，走分类查询
            bookList = clientDao.findBooksByCategory(cat);
        } else if (keyword != null && !keyword.isEmpty()) {
            // 如果有搜索关键词，走模糊搜索
            bookList = clientDao.search(keyword);
        } else {
            // 什么都没有，显示全部
            bookList = clientDao.search("");
        }

        // 获取侧边栏分类列表
        List<Zhonglei> categoryList = zhongleiDao.listAllZhonglei();

        request.setAttribute("bookList", bookList);
        request.setAttribute("categoryList", categoryList);
        request.getRequestDispatcher("index.jsp").forward(request, response);
    }
}