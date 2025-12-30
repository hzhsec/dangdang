package cn.hzhsec.servlet.admin.Bookmanage;


import cn.hzhsec.dao.ZhongleiDao;
import cn.hzhsec.dao.impl.ZhongleiSDaoImpl;
import cn.hzhsec.domain.Zhonglei;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;


//中转管理员到添加书籍页面,将分类传进去,提供选择
@WebServlet("/ToBookAdd")
public class ToBookAddServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 1. 调用你之前写好的查询所有分类的方法
        ZhongleiDao zhongleiDao = new ZhongleiSDaoImpl();
        List<Zhonglei> categoryList = zhongleiDao.listAllZhonglei();

        // 2. 将分类列表存入 request 作用域，名字必须叫 categoryList，和 JSP 对应
        request.setAttribute("categoryList", categoryList);

        // 3. 转发到你的上架页面
        request.getRequestDispatcher("admin_add_book.jsp").forward(request, response);
    }
}