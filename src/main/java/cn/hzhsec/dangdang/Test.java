package cn.hzhsec.dangdang;

import cn.hzhsec.dao.ClientDao;
import cn.hzhsec.dao.impl.ClientDaoImpl;
import cn.hzhsec.domain.Book;
import cn.hzhsec.domain.User;

import java.sql.SQLException;
import java.util.List;

public class Test extends ClientDaoImpl {
    public static void main(String[] args) throws SQLException {
//        客户端接口功能
        ClientDaoImpl clientDao=new ClientDaoImpl();
        User user=new User();

//        登录
//        user=clientDao.login("email","123456");
//        System.out.println(user);
//        注册

//        user.setUsername("liuw");
//        user.setPassword("12353453");
//        user.setEmail("1627988979@qq.com");
//        clientDao.register(user);
//        查找id
//        user.setEmail("1627988979@qq.com");
//        user.setPassword("12353453");
//        System.out.println(clientDao.getuserid(user));

//        更新用户信息
//        user.setEmail("1627988979@qq.com");
//        user.setPassword("12353453");
//
//        User newuser1=new User();
//        newuser1.setUsername("hhh");
//        newuser1.setEmail("huangzonghui@gemail.com");
//        newuser1.setPassword("8888888");
//
//        clientDao.update_personInfo(user,newuser1);

//        查找书籍
//        List<Book> books=clientDao.search("老");
//        for(Book book:books){
//            System.out.println("书名: " + book.getBook_name());
//            System.out.println("作者: "+ book.getBook_author());
//        }

//        添加书籍
//        clientDao.add_BookS("1","2");
//        clientDao.add_BookS("1","3");

//        查找用户书架
//        List<Book> books=clientDao.listMyBookJia("1");
//        for(Book book:books){
//            System.out.println("书名: " + book.getBook_name());
//            System.out.println("作者: "+ book.getBook_author());
//        }

        List<Book> books=clientDao.findBooksByCategory("");




    }
}
