use university;

insert into students (first_name, last_name, email) values
 ('Ana','Lima','ana.lima@uni.edu'),
 ('Bruno','Santos','bruno.santos@uni.edu'),
 ('Carla','Oliveira','carla.oliveira@uni.edu');

insert into courses (course_code, course_name) values
 ('BD101','Banco de Dados I'),
 ('POO200','Programação Orientada a Objetos'),
 ('ALG110','Algoritmos e Lógica');

insert into enrollments (student_id, course_id, enroll_date) values
 (1, 1, '2024-08-01'),
 (1, 2, '2024-08-03'),
 (2, 1, '2024-08-05');
