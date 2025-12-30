package cn.hzhsec.servlet.user;



import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;


//退出登录
@WebServlet("/LogoutServlet")
public class LogoutServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 1. 强制销毁当前用户的整个 Session
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate();
        }

        // 2. 使用【重定向】跳回首页，此时 URL 会变，且右上角会恢复为“登录/注册”
        response.sendRedirect("index");
    }
}
