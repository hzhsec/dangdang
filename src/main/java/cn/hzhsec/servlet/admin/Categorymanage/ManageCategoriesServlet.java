package cn.hzhsec.servlet.admin.Categorymanage;


import cn.hzhsec.dao.ZhongleiDao;
import cn.hzhsec.dao.impl.ZhongleiSDaoImpl;
import cn.hzhsec.domain.Zhonglei;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;


//分类中转,显示管理员分类管理页面
@WebServlet("/ManageCategories")
public class ManageCategoriesServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ZhongleiDao zhongleiDao = new ZhongleiSDaoImpl();
        List<Zhonglei> categoryList = zhongleiDao.listAllZhonglei();
        request.setAttribute("categoryList", categoryList);
        request.getRequestDispatcher("admin_categories.jsp").forward(request, response);
    }
}
