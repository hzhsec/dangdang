package cn.hzhsec.servlet.admin.Categorymanage;


import cn.hzhsec.dao.ZhongleiDao;
import cn.hzhsec.dao.impl.ZhongleiSDaoImpl;
import cn.hzhsec.domain.Zhonglei;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

//添加分类
@WebServlet("/AddCategoryServlet")
public class AddCategoryServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String name = request.getParameter("categoryName");

        if (name != null && !name.trim().isEmpty()) {
            Zhonglei zl = new Zhonglei();
            zl.setZhonglei_name(name);

            ZhongleiDao zhongleiDao = new ZhongleiSDaoImpl();
            zhongleiDao.addZhonglei(zl);
        }

        // 添加完后回到列表页
        response.sendRedirect("ManageCategories");
    }
}