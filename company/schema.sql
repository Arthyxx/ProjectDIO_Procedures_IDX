show databases;
drop database if exists company;
create database company;
use company;

create table cities (
	city_id int primary key auto_increment,
    city_name varchar(100) not null,
    constraint uq_city_name unique (city_name)
);

create table departments (
	dept_id int primary key auto_increment,
    dept_name varchar(100) not null,
    city_id int not null,
    constraint uq_dept_name_city unique (dept_name, city_id),
    constraint fk_dept_city foreign key (city_id) references cities(city_id)
);

create table employees (
	emp_id int primary key auto_increment,
    first_name varchar(80) not null,
    last_name varchar(80) not null,
    dept_id int not null,
    hire_date date default current_timestamp,
    constraint fk_emp_dept foreign key (dept_id) references departments(dept_id)
);

create or replace view vw_employee_full as
select
	e.emp_id, e.first_name, e.last_name, e.hire_date,
	d.dept_id, d.dept_name,
    c.city_id, c.city_name
from employees e
join departments d on d.dept_id = e.dept_id
join cities c on c.city_id = d.city_id;
