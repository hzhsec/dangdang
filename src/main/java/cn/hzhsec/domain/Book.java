package cn.hzhsec.domain;

public class Book {

    private String book_id;// 书籍id
    private String book_name;// 书籍名称
    private String book_author;// 书籍作者
    private String book_desc;// 简介
    private String book_date;//创建时间
    // 增加这个字段，专门用来在界面上显示分类名称
    private int leixing_id;

    // 生成对应的 Getter 和 Setter
    public int getLeixing_id() { return leixing_id; }
    public void setLeixing_id(int leixing_id) { this.leixing_id = leixing_id; }

    public Book() {
    }

    public Book(String book_id, String book_name, String book_author, String book_desc, String book_date) {
        this.book_id = book_id;
        this.book_name = book_name;
        this.book_author = book_author;
        this.book_desc = book_desc;
        this.book_date = book_date;
    }

    public String getBook_id() {
        return book_id;
    }

    public void setBook_id(String book_id) {
        this.book_id = book_id;
    }

    public String getBook_name() {
        return book_name;
    }

    public void setBook_name(String book_name) {
        this.book_name = book_name;
    }

    public String getBook_author() {
        return book_author;
    }

    public void setBook_author(String book_author) {
        this.book_author = book_author;
    }

    public String getBook_desc() {
        return book_desc;
    }

    public void setBook_desc(String book_desc) {
        this.book_desc = book_desc;
    }

    public String getBook_date() {
        return book_date;
    }

    public void setBook_date(String book_date) {
        this.book_date = book_date;
    }

    @Override
    public String toString() {
        return "Book{" +
                "book_id='" + book_id + '\'' +
                ", book_name='" + book_name + '\'' +
                ", book_author='" + book_author + '\'' +
                ", book_desc='" + book_desc + '\'' +
                ", book_date='" + book_date + '\'' +
                '}';
    }
}
