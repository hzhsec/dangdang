package cn.hzhsec.dao.impl;

import cn.hzhsec.dao.ManagerDao;
import cn.hzhsec.domain.Book;
import cn.hzhsec.domain.User;
import cn.hzhsec.util.JDBCUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ManagerDaoImpl implements ManagerDao {

    private Connection connection = null;

    public ManagerDaoImpl() {
        try {
            // 获取数据库连接
            connection = JDBCUtil.getConnection();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    // --- 图书管理 ---



    public String addBookAndReturnId(Book book) {
        // 使用 RETURN_GENERATED_KEYS 获取自动生成的 ID
        String sql = "INSERT INTO books (book_name, author, description) VALUES (?, ?, ?)";
        try (PreparedStatement ps = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, book.getBook_name());
            ps.setString(2, book.getBook_author());
            ps.setString(3, book.getBook_desc());
            ps.executeUpdate();

            ResultSet rs = ps.getGeneratedKeys();
            if (rs.next()) {
                return String.valueOf(rs.getInt(1)); // 返回刚生成的 ID
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    @Override
    public boolean updateBook(Book book) {
        String sql = "UPDATE books SET book_name=?, author=?, description=? WHERE id=?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, book.getBook_name());
            ps.setString(2, book.getBook_author());
            ps.setString(3, book.getBook_desc());
            ps.setString(4, book.getBook_id());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    // 1. 根据 ID 获取单本书籍信息（用于回显）
    public Book getBookById(String id) {
        String sql = "SELECT * FROM books WHERE id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Book book = new Book();
                book.setBook_id(rs.getString("id"));
                book.setBook_name(rs.getString("book_name"));
                book.setBook_author(rs.getString("author"));
                book.setBook_desc(rs.getString("description"));
                return book;
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    @Override
    public boolean deleteBook(String bookId) {
        // 级联删除已经在数据库外键设置了 ON DELETE CASCADE，所以直接删书，书架里的记录也会自动消失
        String sql = "DELETE FROM books WHERE id=?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, bookId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public String addBookWithCategory(Book book) {
        String bookId = null;
        try {
            // 2. 插入书籍基本信息
            String sqlBook = "INSERT INTO books (book_name, author, description) VALUES (?, ?, ?)";
            PreparedStatement ps1 = connection.prepareStatement(sqlBook, Statement.RETURN_GENERATED_KEYS);
            ps1.setString(1, book.getBook_name());
            ps1.setString(2, book.getBook_author());
            ps1.setString(3, book.getBook_desc());
            ps1.executeUpdate();

            // 3. 获取新生成的书籍 ID
            ResultSet rs = ps1.getGeneratedKeys();
            if (rs.next()) {
                bookId = String.valueOf(rs.getInt(1));
            }

            // 4. 插入分类关联表 (fen_lei)
            // 关键：这里直接通过 book.getLeixing_id() 获取你之前塞进去的值
            if (bookId != null) {
                String sqlFenlei = "INSERT INTO fen_lei (book_id, leixing_id) VALUES (?, ?)";
                PreparedStatement ps2 = connection.prepareStatement(sqlFenlei);
                ps2.setInt(1, Integer.parseInt(bookId));
                ps2.setInt(2, book.getLeixing_id()); // 从对象中取出分类ID
                ps2.executeUpdate();
            }
        } catch (SQLException e) {
        }
        return bookId;
    }
//修改分类关联表
    public String updateBookWithCategory(Book book) {
        String bookId = book.getBook_id();
        try {
            // 4. 修改分类关联表 (fen_lei)
            if (bookId != null) {
                String sqlFenlei = "update fen_lei set leixing_id=? where book_id=?";
                PreparedStatement ps2 = connection.prepareStatement(sqlFenlei);
                ps2.setInt(2, Integer.parseInt(bookId));
                ps2.setInt(1, book.getLeixing_id()); // 从对象中取出分类ID
                ps2.executeUpdate();
            }
        } catch (SQLException e) {
        }
        return bookId;
    }
    // --- 用户管理 ---

    @Override
    public List<User> getAllUsers() {
        List<User> userList = new ArrayList<>();
        String sql = "SELECT * FROM users";
        try (PreparedStatement ps = connection.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                User user = new User();
                user.setId(rs.getString("id"));
                user.setUsername(rs.getString("username"));
                user.setEmail(rs.getString("email"));
                user.setPassword(rs.getString("passwd"));
                user.setRol(rs.getString("ro"));
                userList.add(user);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return userList;
    }

    @Override
    public boolean deleteUser(String userId) {
        String sql = "DELETE FROM users WHERE id=?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, userId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // --- 统计数据 ---

    @Override
    public int getTotalBookCount() {
        String sql = "SELECT COUNT(*) FROM books";
        try (PreparedStatement ps = connection.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    @Override
    public int getTotalUserCount() {
        String sql = "SELECT COUNT(*) FROM users";
        try (PreparedStatement ps = connection.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
}