use company;

insert into cities (city_name) values
('Fortaleza'), ('São Paulo'), ('Rio de Janeiro'), ('Belo Horizonte'),
('Recife'), ('Curitiba'), ('Salvador'), ('Manaus');

-- Departamento por cidade
-- Fortaleza (city_id = (select ...)): Engenharia, Vendas, TI
insert into departments (dept_name, city_id)
select 'Engenharia', city_id from cities where city_name='Fortaleza';
insert into departments (dept_name, city_id)
select 'Vendas', city_id from cities where city_name='Fortaleza';
insert into departments (dept_name, city_id)
select 'TI', city_id from cities where city_name='Fortaleza';

-- São Paulo: Marketing, Financeiro, Operações, Logística, RH
insert into departments (dept_name, city_id)
select 'Marketing', city_id from cities where city_name='São Paulo';
insert into departments (dept_name, city_id)
select 'Financeiro', city_id from cities where city_name='São Paulo';
insert into departments (dept_name, city_id)
select 'Operações', city_id from cities where city_name='São Paulo';
insert into departments (dept_name, city_id)
select 'Logística', city_id from cities where city_name='São Paulo';
insert into departments (dept_name, city_id)
select 'RH', city_id from cities where city_name='São Paulo';

-- Rio de Janeiro: Suporte, Vendas, Engenharia
insert into departments (dept_name, city_id)
select 'Suporte', city_id from cities where city_name='Rio de Janeiro';
insert into departments (dept_name, city_id)
select 'Vendas', city_id from cities where city_name='Rio de Janeiro';
insert into departments (dept_name, city_id)
select 'Engenharia', city_id from cities where city_name='Rio de Janeiro';

-- Belo Horizonte: Engenharia, Financeiro
insert into departments (dept_name, city_id)
select 'Engenharia', city_id from cities where city_name='Belo Horizonte';
insert into departments (dept_name, city_id)
select 'Financeiro', city_id from cities where city_name='Belo Horizonte';

-- Recife: Suporte, Operações
insert into departments (dept_name, city_id)
select 'Suporte', city_id from cities where city_name='Recife';
insert into departments (dept_name, city_id)
select 'Operações', city_id from cities where city_name='Recife';

-- Curitiba: TI, Logística
insert into departments (dept_name, city_id)
select 'TI', city_id from cities where city_name='Curitiba';
insert into departments (dept_name, city_id)
select 'Logística', city_id from cities where city_name='Curitiba';

-- Salvador: Marketing, Vendas, RH
insert into departments (dept_name, city_id)
select 'Marketing', city_id from cities where city_name='Salvador';
insert into departments (dept_name, city_id)
select 'Vendas', city_id from cities where city_name='Salvador';
insert into departments (dept_name, city_id)
select 'RH', city_id from cities where city_name='Salvador';

-- Manaus: Operações, Suporte
insert into departments (dept_name, city_id)
select 'Operações', city_id from cities where city_name='Manaus';
insert into departments (dept_name, city_id)
select 'Suporte', city_id from cities where city_name='Manaus';

-- Empregados (muitos, distribuídos) usando subqueries para resolver dept_id
-- Fortaleza - Engenharia
insert into employees (first_name, last_name, dept_id, hire_date) values
 ('Ana','Lima',     (select d.dept_id from departments d join cities c on c.city_id=d.city_id
    where c.city_name='Fortaleza' and d.dept_name='Engenharia'), '2023-04-10'),
 ('Bruno','Santos', (select d.dept_id from departments d join cities c on c.city_id=d.city_id
    where c.city_name='Fortaleza' and d.dept_name='Engenharia'), '2022-11-02'),
 ('Carla','Oliveira',(select d.dept_id from departments d join cities c on c.city_id=d.city_id
    where c.city_name='Fortaleza' and d.dept_name='Engenharia'), '2024-01-15'),
 ('Daniel','Rosa',  (select d.dept_id from departments d join cities c on c.city_id=d.city_id
    where c.city_name='Fortaleza' and d.dept_name='Engenharia'), '2021-08-21');

-- Fortaleza - Vendas
insert into employees (first_name, last_name, dept_id, hire_date) values
 ('Eva','Silva',   (select d.dept_id from departments d join cities c on c.city_id=d.city_id
    where c.city_name='Fortaleza' and d.dept_name='Vendas'), '2024-06-20'),
 ('Diego','Moura', (select d.dept_id from departments d join cities c on c.city_id=d.city_id
    where c.city_name='Fortaleza' and d.dept_name='Vendas'), '2025-02-03'),
 ('Iago','Barreto', (select d.dept_id from departments d join cities c on c.city_id=d.city_id
    where c.city_name='Fortaleza' and d.dept_name='Vendas'), '2023-12-09');

-- Fortaleza - TI
insert into employees (first_name, last_name, dept_id, hire_date) values
 ('Fábio','Pereira',(select d.dept_id from departments d join cities c on c.city_id=d.city_id
    where c.city_name='Fortaleza' and d.dept_name='TI'), '2023-09-12'),
 ('Gabi','Araujo',  (select d.dept_id from departments d join cities c on c.city_id=d.city_id
    where c.city_name='Fortaleza' and d.dept_name='TI'), '2025-03-22'),
 ('Heitor','Lopes', (select d.dept_id from departments d join cities c on c.city_id=d.city_id
    where c.city_name='Fortaleza' and d.dept_name='TI'), '2024-12-01');

-- São Paulo - Marketing / Financeiro / Operações / Logística / RH
insert into employees (first_name, last_name, dept_id, hire_date) values
 ('Iris','Nunes',   (select d.dept_id from departments d join cities c on c.city_id=d.city_id
    where c.city_name='São Paulo' and d.dept_name='Marketing'), '2021-05-05'),
 ('João','Barros',  (select d.dept_id from departments d join cities c on c.city_id=d.city_id
    where c.city_name='São Paulo' and d.dept_name='Marketing'), '2022-08-18'),
 ('Katia','Ribeiro',(select d.dept_id from departments d join cities c on c.city_id=d.city_id
    where c.city_name='São Paulo' and d.dept_name='Financeiro'), '2020-10-30'),
 ('Leo','Costa',    (select d.dept_id from departments d join cities c on c.city_id=d.city_id
    where c.city_name='São Paulo' and d.dept_name='Financeiro'), '2021-07-14'),
 ('Mari','Souza',   (select d.dept_id from departments d join cities c on c.city_id=d.city_id
    where c.city_name='São Paulo' and d.dept_name='Operações'), '2022-01-23'),
 ('Nilo','Queiroz', (select d.dept_id from departments d join cities c on c.city_id=d.city_id
    where c.city_name='São Paulo' and d.dept_name='Operações'), '2020-03-19'),
 ('Olga','Freitas', (select d.dept_id from departments d join cities c on c.city_id=d.city_id
    where c.city_name='São Paulo' and d.dept_name='Logística'), '2024-02-11'),
 ('Pablo','Mendes', (select d.dept_id from departments d join cities c on c.city_id=d.city_id
    where c.city_name='São Paulo' and d.dept_name='Logística'), '2025-05-09'),
 ('Quésia','Alencar',(select d.dept_id from departments d join cities c on c.city_id=d.city_id
    where c.city_name='São Paulo' and d.dept_name='RH'), '2023-10-10'),
 ('Rafa','Carvalho',(select d.dept_id from departments d join cities c on c.city_id=d.city_id
    where c.city_name='São Paulo' and d.dept_name='RH'), '2022-04-04');

select city_id, city_name from cities where city_name='Rio de Janeiro';
select d.dept_id, d.dept_name, c.city_name
from departments d
join cities c on c.city_id = d.city_id
where c.city_name='Rio de Janeiro';

-- Rio de Janeiro - Suporte / Vendas / Engenharia
insert into employees (first_name, last_name, dept_id, hire_date) values
 ('Sara','Teixeira',(select d.dept_id from departments d join cities c on c.city_id=d.city_id
    where c.city_name='Rio de Janeiro' AND d.dept_name='Suporte'), '2021-02-02'),
 ('Tadeu','Ferraz', (select d.dept_id from departments d join cities c on c.city_id=d.city_id
    where c.city_name='Rio de Janeiro' AND d.dept_name='Suporte'), '2025-01-12'),
 ('Ursula','Dias',  (select d.dept_id from departments d join cities c on c.city_id=d.city_id
    where c.city_name='Rio de Janeiro' AND d.dept_name='Vendas'), '2022-09-29'),
 ('Vic','Campos',   (select d.dept_id from departments d join cities c on c.city_id=d.city_id
    where c.city_name='Rio de Janeiro' AND d.dept_name='Vendas'), '2020-12-31'),
 ('Will','Gomes',   (select d.dept_id from departments d join cities c on c.city_id=d.city_id
    where c.city_name='Rio de Janeiro' AND d.dept_name='Engenharia'), '2024-07-07');

-- Belo Horizonte - Engenharia / Financeiro
insert into employees (first_name, last_name, dept_id, hire_date) values
 ('Xena','Prado',   (select d.dept_id from departments d join cities c on c.city_id=d.city_id
    where c.city_name='Belo Horizonte' AND d.dept_name='Engenharia'), '2023-03-03'),
 ('Yasmin','Lira',  (select d.dept_id from departments d join cities c on c.city_id=d.city_id
    where c.city_name='Belo Horizonte' AND d.dept_name='Financeiro'), '2022-05-16'),
 ('Zeca','Assis',   (select d.dept_id from departments d join cities c on c.city_id=d.city_id
    where c.city_name='Belo Horizonte' AND d.dept_name='Engenharia'), '2024-11-11');

-- Recife - Suporte / Operações
insert into employees (first_name, last_name, dept_id, hire_date) values
 ('Alice','Maia',   (select d.dept_id from departments d join cities c on c.city_id=d.city_id
    where c.city_name='Recife' AND d.dept_name='Suporte'), '2025-06-06'),
 ('Bia','Duarte',   (select d.dept_id from departments d join cities c on c.city_id=d.city_id
    where c.city_name='Recife' AND d.dept_name='Operações'), '2021-09-17'),
 ('Caio','Frota',   (select d.dept_id from departments d join cities c on c.city_id=d.city_id
    where c.city_name='Recife' AND d.dept_name='Operações'), '2020-01-01');

-- Curitiba - TI / Logística
insert into employees (first_name, last_name, dept_id, hire_date) values
 ('Dora','Neves',   (select d.dept_id from departments d join cities c on c.city_id=d.city_id
    where c.city_name='Curitiba' AND d.dept_name='TI'), '2023-08-08'),
 ('Edu','Tavares',  (select d.dept_id from departments d join cities c on c.city_id=d.city_id
    where c.city_name='Curitiba' AND d.dept_name='Logística'), '2024-10-20'),
 ('Filipe','Queiroz',(select d.dept_id from departments d join cities c on c.city_id=d.city_id
    where c.city_name='Curitiba' AND d.dept_name='TI'), '2022-02-14');

-- Salvador - Marketing / Vendas / RH
insert into employees (first_name, last_name, dept_id, hire_date) values
 ('Gi','Ramos',     (select d.dept_id from departments d join cities c on c.city_id=d.city_id
    where c.city_name='Salvador' AND d.dept_name='Marketing'), '2021-07-27'),
 ('Hugo','Barros',  (select d.dept_id from departments d join cities c on c.city_id=d.city_id
    where c.city_name='Salvador' AND d.dept_name='Vendas'), '2020-04-12'),
 ('Irene','Cavalcanti',(select d.dept_id from departments d join cities c on c.city_id=d.city_id
    where c.city_name='Salvador' AND d.dept_name='RH'), '2024-09-09');

-- Manaus - Operações / Suporte
insert into employees (first_name, last_name, dept_id, hire_date) values
 ('Jonas','Paz',    (select d.dept_id from departments d join cities c on c.city_id=d.city_id
    where c.city_name='Manaus' AND d.dept_name='Operações'), '2023-05-15'),
 ('Karla','Nóbrega',(select d.dept_id from departments d join cities c on c.city_id=d.city_id
    where c.city_name='Manaus' AND d.dept_name='Suporte'), '2025-04-04'),
 ('Lia','Andrade',  (select d.dept_id from departments d join cities c on c.city_id=d.city_id
    where c.city_name='Manaus' AND d.dept_name='Operações'), '2022-06-30');
