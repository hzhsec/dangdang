package cn.hzhsec.servlet.admin.Categorymanage;


import cn.hzhsec.dao.impl.ZhongleiSDaoImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;


//管理员删除分类
@WebServlet("/DeleteCategory")
public class DeleteCategoryServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        // 1. 获取要删除的分类名称（注意处理中文乱码）
        request.setCharacterEncoding("UTF-8");
        String name = request.getParameter("name");

        if (name != null && !name.isEmpty()) {
            ZhongleiSDaoImpl zhongleiDao = new ZhongleiSDaoImpl();
            // 2. 调用按名字删除的方法
            zhongleiDao.delZhongleiByName(name);
        }

        // 3. 回到列表页
        response.sendRedirect("ManageCategories");
    }
}
