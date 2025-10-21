-- Cria base e tabelas simples de universidade
drop database if exists university;
create database university;
use university;

create table students (
  student_id int primary key auto_increment,
  first_name varchar(80) not null,
  last_name  varchar(80) not null,
  email      varchar(120) not null unique
);

create table courses (
  course_id int primary key auto_increment,
  course_code varchar(20) not null unique,
  course_name varchar(120) not null
);

create table enrollments (
  enroll_id int primary key auto_increment,
  student_id int not null,
  course_id int not null,
  enroll_date date not null default (CURRENT_DATE),
  constraint fk_enroll_student foreign key (student_id) references students(student_id),
  constraint fk_enroll_course foreign key (course_id) references courses(course_id),
  constraint uq_student_course unique (student_id, course_id)
);
