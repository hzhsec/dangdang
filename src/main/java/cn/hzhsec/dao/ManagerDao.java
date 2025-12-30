package cn.hzhsec.dao;

import cn.hzhsec.domain.Book;
import cn.hzhsec.domain.User;

import java.util.List;

public interface ManagerDao {
    boolean updateBook(Book book);          // 修改图书信息
    boolean deleteBook(String bookId);      // 下架图书（删除书籍）

    // --- 用户管理 ---
    List<User> getAllUsers();               // 查看所有注册用户
    boolean deleteUser(String userId);      // 注销/删除违规用户

    // --- 后台概览 ---
    int getTotalBookCount();                // 统计总书籍数
    int getTotalUserCount();
    Book getBookById(String id);
    String addBookAndReturnId(Book book);
    String addBookWithCategory(Book book);
//    String addBookWithCategory(Book book, String leixingId);
}
