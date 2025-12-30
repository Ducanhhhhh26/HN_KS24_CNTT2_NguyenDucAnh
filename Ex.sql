Create database EXAM_PRACTICE ;
Use EXAM_PRACTICE ;

Create table Student(
	student_id int auto_increment primary key,
    full_name varchar(50) not null,
    phone varchar(50) not null unique,
    email varchar(50)  not null unique
);
Create table Course(
	course_id int auto_increment primary key,
    course_name varchar(50) not null,
    credits int not null check(credits > 0)
);
Create table Enrollment(
	student_id int,
    course_id int,
    grade decimal(4,2) not null default(0),
    primary key(student_id,course_id),
    foreign key(student_id) references Student(student_id),
    foreign key(course_id) references Course(course_id)
);
Insert into Student( full_name, phone, email) value
('Nguyen Duc Anh','0393189244','ducanhcualo2403@gmail.com'),
('Dinh Quang Huy','0393189245','huyquangcualo2403@gmail.com'),
('Phan Thuan Thanh','0393189246','thuanthanhcualo2403@gmail.com'),
('Nguyen Dinh Son','0393189247','soncualo2403@gmail.com'),
('Do Hoang Anh','0393189248','hoanganhcualo2403@gmail.com');
insert into Course( course_name, credits) values
('Cau truc du lieu giai thuat',4),
('Co so du lieu - IT202',3),
('Lap trinh React',5),
('JavaScript',2),
('Lap trinh frontend co ban',1);
insert into Enrollment(student_id,course_id,grade) values
(1,1,8.5),
(1,1,9),
(2,3,7),
(1,4,9.5),
(1,5,7.5);

update enrollment
set grade = 9
where student_id = 2 and course_id = 3;

select * from enrollment;

select full_name'Ho ten', email'Email', phone'So dien thoai' from student;

delete from Course 
where course_id = 101;
