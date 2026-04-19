create database if not exists online_learning_system;
use online_learning_system;

create table teacher (
    teacher_id int primary key auto_increment,
    full_name varchar(100) not null,
    email varchar(100) unique not null
);

create table course (
    course_id int primary key auto_increment,
    course_name varchar(200) not null,
    description text,
    lessons_count int check (lessons_count > 0),
    teacher_id int,
    foreign key (teacher_id) references teacher(teacher_id)
);

create table student (
    student_id int primary key auto_increment,
    full_name varchar(100) not null,
    birth_date date,
    email varchar(100) unique not null
);

create table enrollment (
    enrollment_id int primary key auto_increment,
    student_id int,
    course_id int,
    enroll_date date default (current_date),
    foreign key (student_id) references student(student_id),
    foreign key (course_id) references course(course_id),
    unique (student_id, course_id)
);

create table score (
    score_id int primary key auto_increment,
    student_id int,
    course_id int,
    midterm_score decimal(4,2) check (midterm_score between 0 and 10),
    final_score decimal(4,2) check (final_score between 0 and 10),
    foreign key (student_id) references student(student_id),
    foreign key (course_id) references course(course_id),
    unique (student_id, course_id)
);

insert into teacher (full_name, email) values 
('nguyen van a', 'anv@university.edu.vn'),
('le thi b', 'belt@university.edu.vn'),
('tran van c', 'ctv@university.edu.vn'),
('pham minh d', 'dpm@university.edu.vn'),
('hoang xuan e', 'ehx@university.edu.vn');

insert into course (course_name, description, lessons_count, teacher_id) values 
('sql co ban', 'hoc ve truy van du lieu', 12, 1),
('lap trinh c++', 'ngon ngu nhap mon', 15, 2),
('web front-end', 'html, css, js', 20, 3),
('cau truc du lieu', 'giai thuat va cau truc', 18, 1),
('tri tue nhan tao', 'co ban ve ai', 24, 4);

insert into student (full_name, birth_date, email) values 
('nguyen duy manh', '2007-05-20', 'manhnd@gmail.com'),
('le thu thao', '2007-08-15', 'thaolt@gmail.com'),
('tran minh hoang', '2007-01-10', 'hoangtm@gmail.com'),
('pham ngoc anh', '2007-12-05', 'anhpn@gmail.com'),
('vo van nam', '2007-03-25', 'namvv@gmail.com');

insert into enrollment (student_id, course_id, enroll_date) values 
(1, 1, '2026-04-01'),
(1, 2, '2026-04-01'),
(2, 1, '2026-04-02'),
(3, 3, '2026-04-03'),
(4, 5, '2026-04-05');

insert into score (student_id, course_id, midterm_score, final_score) values 
(1, 1, 8.5, 9.0),
(2, 1, 7.0, 8.0),
(3, 3, 6.5, 7.5);

update student set email = 'duymanh.new@gmail.com' where student_id = 1;
update course set description = 'khoa hoc chuyen sau ve sql' where course_id = 1;
update score set final_score = 9.5 where student_id = 1 and course_id = 1;

delete from score where student_id = 4 and course_id = 5;
delete from enrollment where student_id = 4 and course_id = 5;

select * from student;
select * from teacher;
select * from course;
select * from enrollment;
select * from score;