package cn.hzhsec.servlet;


import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.*;
import java.nio.charset.StandardCharsets;
import java.util.stream.Collectors;



//阅读书籍
@WebServlet("/ReadBook")
public class ReadBookServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String bookId = request.getParameter("id");
        String bookName = request.getParameter("name"); // 为了页面显示书名

        // 1. 定位文件路径
        String filePath = getServletContext().getRealPath("/files/" + bookId + ".txt");
        File file = new File(filePath);

        if (!file.exists()) {
            response.sendRedirect("index?error=nofile");
            return;
        }

        // 2. 读取文件并处理乱码设置为utf-8
        try (BufferedReader reader = new BufferedReader(
                new InputStreamReader(new FileInputStream(file), StandardCharsets.UTF_8))) {

            String content = reader.lines().collect(Collectors.joining("\n"));

            // 将连续的换行符替换为单个换行符
            content = content.replaceAll("\\n+", "\n");

            // 3. 传递给 JSP
            request.setAttribute("content", content);
            request.setAttribute("bookName", bookName);
            request.getRequestDispatcher("read.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
