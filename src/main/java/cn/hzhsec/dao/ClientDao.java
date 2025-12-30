package cn.hzhsec.dao;

import cn.hzhsec.domain.Book;
import cn.hzhsec.domain.User;

import java.sql.SQLException;
import java.util.List;

public interface ClientDao {
    // --- 用户模块 ---
    User login(String email, String password);
    boolean register(User user);
    // 更新用户信息 (通常传入当前用户ID和修改后的对象)
    void update_personInfo(String userId, User new_user);

    // --- 书籍展示模块 ---
    // 搜索书籍 (对应你的 books 表)
    List<Book> search(String keyword);
    // 按ID查书
    Book findBookById(String bookId);

    // --- 书架模块 (重点修改) ---
    // 添加书籍到书架 (你需要知道是谁添加了哪本书)
    boolean add_BookS(String userId, String bookId);

    // 获取某个用户书架上的所有书籍 (返回值应该是 List 而不是 boolean)
    List<Book> listMyBookJia(String userId);

    // 从书架删除书籍 (必须指定哪个用户的哪本书)
    boolean del_shujia(String userId, String bookId);

//获取用户id
    public String getuserid(User user) throws SQLException;
    // 根据分类名称查询该分类下的所有书籍
    List<Book> findBooksByCategory(String categoryName);
}
