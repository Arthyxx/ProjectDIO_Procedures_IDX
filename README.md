# Desafio DIO — Índices e Procedures (MySQL / MariaDB)

## 📘 Parte 1 — Índices (Company)
Responde às consultas:
1. Departamento com maior número de pessoas.
2. Departamentos por cidade.
3. Relação de empregados por departamento.

### Passos de execução
1. Rodar `schema.sql` e `data.sql` (em `company/`).
2. Testar `queries.sql`.
3. Usar `queries_explain.sql` (antes dos índices).
4. Criar índices com `indexes.sql`.
5. Reexecutar `queries_explain.sql` (comparar planos).

### Índices criados
- `employees(dept_id, last_name, first_name)` → melhora JOIN e ORDER BY.  
- `departments(city_id, dept_name)` → melhora GROUP BY por cidade.  
- `cities` já tem `UNIQUE(city_name)` (sem necessidade extra).

---

## 📗 Parte 2 — Procedures
Procedures criadas com variável de controle (`p_action`):
- `university/sp_students`
- `ecommerce/sp_products`

### Ações
1 = SELECT | 2 = UPDATE | 3 = DELETE | 4 = INSERT

### Execução
Rodar:
1. `schema.sql`
2. `data.sql`
3. `procedures_*.sql`
4. `procedures_calls.sql` (para testar)

---

## ✅ Estrutura do repositório
```
/company
  schema.sql
  data.sql
  queries.sql
  queries_explain.sql
  indexes.sql
/university
  schema.sql
  data.sql
  procedures_university.sql
  procedures_calls.sql
/ecommerce
  schema.sql
  data.sql
  procedures_ecommerce.sql
  procedures_calls.sql
```

---
Autor: *Arthur Gonçalves*
