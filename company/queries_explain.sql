use company;

-- 1) Departamento com maior número de pessoas
explain
select
  d.dept_id,
  d.dept_name,
  c.city_name,
  count(*) as total_employees
from employees e
join departments d on d.dept_id = e.dept_id
join cities c on c.city_id = d.city_id
group by d.dept_id, d.dept_name, c.city_name
order by total_employees desc
limit 1;

explain extended
select
  d.dept_id,
  d.dept_name,
  c.city_name,
  count(*) as total_employees
from employees e
join departments d on d.dept_id = e.dept_id
join cities c on c.city_id = d.city_id
group by d.dept_id, d.dept_name, c.city_name
order by total_employees desc
limit 1;

-- 2) Departamentos por cidade
explain
select
  c.city_name,
  group_concat(d.dept_name order by d.dept_name separator ', ') as departamentos
from departments d
join cities c on c.city_id = d.city_id
group by c.city_id, c.city_name
order by c.city_name;

explain extended
select
  c.city_name,
  group_concat(d.dept_name order by d.dept_name separator ', ') as departamentos
from departments d
join cities c on c.city_id = d.city_id
group by c.city_id, c.city_name
order by c.city_name;

-- 3) Relação de empregados por departamento
explain
select
  c.city_name,
  d.dept_name,
  e.emp_id,
  e.first_name,
  e.last_name,
  e.hire_date
from employees e
join departments d on d.dept_id = e.dept_id
join cities c on c.city_id = d.city_id
order by c.city_name, d.dept_name, e.last_name, e.first_name;

explain extended
select
  c.city_name,
  d.dept_name,
  e.emp_id,
  e.first_name,
  e.last_name,
  e.hire_date
from employees e
join departments d on d.dept_id = e.dept_id
join cities c on c.city_id = d.city_id
order by c.city_name, d.dept_name, e.last_name, e.first_name;
