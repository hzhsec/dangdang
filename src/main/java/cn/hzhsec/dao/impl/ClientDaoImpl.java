package cn.hzhsec.dao.impl;

import cn.hzhsec.dao.ClientDao;
import cn.hzhsec.domain.Book;
import cn.hzhsec.domain.User;
import cn.hzhsec.util.JDBCUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ClientDaoImpl implements ClientDao {

    private Connection connection = null;

    public ClientDaoImpl() {
        try {
            connection = JDBCUtil.getConnection();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
// --- 用户模块 ---

    @Override
    public User login(String email, String password) {
        String sql = "SELECT * FROM users WHERE email=? AND passwd=?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, email);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                User user = new User();
                user.setId(rs.getString("id"));
                user.setUsername(rs.getString("username"));
                user.setEmail(rs.getString("email"));
                user.setPassword(rs.getString("passwd"));
                user.setRol(rs.getString("ro")); // 对应数据库字段 ro
                return user;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    @Override
    public boolean register(User user) {
        String sql = "INSERT INTO users (username, email, passwd, ro) VALUES (?, ?, ?, 0)";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, user.getUsername());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPassword());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }


    @Override
    public void update_personInfo(String userId, User new_user) {
        String sql = "UPDATE users SET username = ?, passwd = ? WHERE id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, new_user.getUsername());
            ps.setString(2, new_user.getPassword());
            ps.setString(3, userId);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

// --- 书籍展示模块 ---

    @Override
    public List<Book> search(String keyword) {
        List<Book> list = new ArrayList<>();
        // 注意：数据库字段名是 author 和 description
        String sql = "SELECT * FROM books WHERE book_name LIKE ? OR author LIKE ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, "%" + keyword + "%");
            ps.setString(2, "%" + keyword + "%");
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Book book = new Book();
                book.setBook_id(rs.getString("id")); // 数据库是 id
                book.setBook_name(rs.getString("book_name"));
                book.setBook_author(rs.getString("author"));
                book.setBook_desc(rs.getString("description"));
                book.setBook_date(rs.getString("created_at"));
                list.add(book);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public Book findBookById(String book_id) {
        String sql = "SELECT * FROM books WHERE id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, book_id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return new Book(
                        rs.getString("id"),
                        rs.getString("book_name"),
                        rs.getString("author"),
                        rs.getString("description"),
                        rs.getString("created_at")
                );
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }


    // --- 书架模块---

//    添加书籍
    @Override
    public boolean add_BookS(String userId, String bookId) {
        // 利用你数据库的 UNIQUE KEY 防止重复添加
        String sql = "INSERT IGNORE INTO book_jia (user_id, book_id) VALUES (?, ?)";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, userId);
            ps.setString(2, bookId);
            ps.executeUpdate();
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

//    查找用户书架信息
    @Override
    public List<Book> listMyBookJia(String userId) {
        List<Book> list = new ArrayList<>();
        // 使用 JOIN 关联查询书籍信息
        String sql = "SELECT b.* FROM books b JOIN book_jia bj ON b.id = bj.book_id WHERE bj.user_id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Book book = new Book(
                        rs.getString("id"),
                        rs.getString("book_name"),
                        rs.getString("author"),
                        rs.getString("description"),
                        rs.getString("created_at")
                );
                list.add(book);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public boolean del_shujia(String userId, String bookId) {
        String sql = "DELETE FROM book_jia WHERE user_id = ? AND book_id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, userId);
            ps.setString(2, bookId);
            ps.executeUpdate();
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }


    // 辅助方法
    @Override
    public String getuserid(User user) throws SQLException {
        String sql = "SELECT id FROM users WHERE email=? AND passwd=?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, user.getEmail());
            ps.setString(2, user.getPassword());
            ResultSet rs = ps.executeQuery();
            return rs.next() ? rs.getString("id") : "No";
        }
    }

    @Override
    public List<Book> findBooksByCategory(String categoryName) {
        List<Book> list = new ArrayList<>();
        // SQL 逻辑：从 books 表出发，通过 fen_lei 找到对应的 lei_xing 名
        String sql = "SELECT b.* FROM books b " +
                "JOIN fen_lei fl ON b.id = fl.book_id " +
                "JOIN lei_xing lx ON fl.leixing_id = lx.id " +
                "WHERE lx.leixing_name = ?";

        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, categoryName);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Book book = new Book();
                book.setBook_id(rs.getString("id"));
                book.setBook_name(rs.getString("book_name"));
                book.setBook_author(rs.getString("author"));
                book.setBook_desc(rs.getString("description"));
                book.setBook_date(rs.getString("created_at"));
                list.add(book);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
}
