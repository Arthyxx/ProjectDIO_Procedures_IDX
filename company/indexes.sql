use company;

create index idx_employees_dept_name
	on employees (dept_id, last_name, first_name);
    
create index idx_departments_city_name
	on departments (city_id, dept_name);
