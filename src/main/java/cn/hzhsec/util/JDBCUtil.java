package cn.hzhsec.util;

import java.sql.*;

public class JDBCUtil {
    public static Connection getConnection() throws SQLException {
        String driver = "com.mysql.cj.jdbc.Driver";
        try{
            Class.forName(driver); // 加载驱动程序
        }catch(ClassNotFoundException e){
            System.out.println("驱动程序类找不到！");
        }
        String username = "root";
        String password = "123456";
        String dburl = "jdbc:mysql://localhost:3306/dangdang?autoReconnect=true&useSSL=false&serverTimezone=UTC&allowMultiQueries=true";

        Connection conn = null ;
        try {
            conn = DriverManager.getConnection(dburl,username,password);
        }catch(SQLException e){
            throw e;
        }catch(Exception e){
            throw new RuntimeException(e);
        }
        return conn;
    }


    public static void release(ResultSet set, Statement stmt, Connection connection) throws SQLException {
        if (set != null) {
            set.close();
        }
        if (stmt != null) {
            stmt.close();
        }
        if (connection != null) {
            connection.close();
        }
    }
}
