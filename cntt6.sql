-- Xóa bảng cũ nếu có để tránh lỗi
SELECT * FROM student;
drop table if exists student;
drop table if exists class;

CREATE table class(
    class_id INT primary key,
    class_name varchar(50) not null unique,
    specialized varchar(100) not null
);

create table student(
    student_id INT,
    student_name varchar(100) NOT NULL,
    gender tinyint,
    email varchar(100),
    class_id INT NOT NULL,
    primary key(student_id),
    foreign key (class_id) references class(class_id)
);
-- bài tập tổng hợp
create table book (
book_id char(5),
book_name varchar(200) not null,
quantity int check(quantity >= 0),
rent  decimal(10,2) default 5000,
primary key( book_id)
);
create  table borrow_book (
borrow_book_id int auto_increment,
book_id char(5)  not null,
book_date timestamp default current_timestamp(),
primary key ( borrow_book_id),
foreign key  (book_id)  references book( book_id)
);
-- Thêm cột vào trong bảng 
Alter table book
add column import_date date;
