-- 用户/管理员
CREATE TABLE users (
    id INT AUTO_INCREMENT,                  -- 自增整数
    username VARCHAR(50) NOT NULL,          -- 用户名
    email VARCHAR(100) NOT NULL UNIQUE,
    passwd VARCHAR(50) NOT NULL,            -- 密码（建议后续加密存储）
    ro INT NOT NULL DEFAULT 0,              -- 权限，建议用 INT 而不是 int（虽都行）
    PRIMARY KEY (id)                        -- 主键
) ENGINE=InnoDB;
-- 加上InnoDB外键才能生效

 -- 设置 id 为主键（也可以直接写在列上：id INT AUTO_INCREMENT PRIMARY KEY）
 -- 书

CREATE TABLE books (
    id INT AUTO_INCREMENT PRIMARY KEY,     -- 推荐：直接把 PRIMARY KEY 写在列定义上
    book_name VARCHAR(100) NOT NULL,       -- 书名建议长度稍长一点
    author VARCHAR(50) NOT NULL,
    description VARCHAR(500) NOT NULL,     -- 建议用更清晰的字段名，并加长描述字段
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP  -- 可选：添加创建时间
) ENGINE=InnoDB;


-- 书架
DROP TABLE IF EXISTS book_jia;  -- 测试时先删掉旧表（可选）
CREATE TABLE book_jia (
    id INT AUTO_INCREMENT PRIMARY KEY,          -- 主键，推荐直接写在列上
    user_id INT NOT NULL,                       -- 用户ID
    book_id INT NOT NULL,                       -- 书籍ID
    
    -- 第一个外键：关联 users 表
    CONSTRAINT fk_shujia_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE CASCADE
        ON UPDATE RESTRICT,
    
    -- 第二个外键：关联 books 表
    CONSTRAINT fk_shujia_book
        FOREIGN KEY (book_id)
        REFERENCES books(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    -- 推荐添加：同一个用户不能重复添加同一本书
    UNIQUE KEY uniq_user_book (user_id, book_id)
) ENGINE=InnoDB;

-- 类型表
DROP TABLE IF EXISTS lei_xing;  -- 测试时可选

CREATE TABLE lei_xing (
    id INT AUTO_INCREMENT PRIMARY KEY,
    leixing_name VARCHAR(50) NOT NULL,
    UNIQUE KEY uniq_name (leixing_name)  -- 推荐添加：类型名唯一，防止重复
) ENGINE=InnoDB;

-- 分类表
DROP TABLE IF EXISTS fen_lei;

CREATE TABLE fen_lei (
    book_id INT NOT NULL,                    -- 书籍ID
    leixing_id INT NOT NULL,                 -- 类型ID
    
    -- 外键1：关联 books 表
    CONSTRAINT fk_fenlei_book
        FOREIGN KEY (book_id)
        REFERENCES books(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    
    -- 外键2：关联 lei_xing 表
    CONSTRAINT fk_fenlei_leixing
        FOREIGN KEY (leixing_id)
        REFERENCES lei_xing(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    
    -- 复合主键：一本书只能属于一个类型一次（防止重复）
    PRIMARY KEY (book_id, leixing_id)
    
) ENGINE=InnoDB;


insert into users(username,email) value('hzhsec','162798839@qq.com'); --增
delete from users where id=2;--删
update users set username='huangzonghui' where id =3;--改
select * from users;--查

show tables;
select * from users;
select * from books;
select * from fen_lei;
select * from book_jia;
select * from lei_xing;

insert into users values(id,'hzhsec','email','123456',ro)
insert into books(book_name,author,description) values('老板漂流记','贝尔','一个老板漂流的故事')
delete from books where id =1;



