use university;

-- SELECT (todos)
call sp_students(1, null, null, null, null);

-- SELECT (por email)
call sp_students(1, null, null, null, 'carla.oliveira@uni.edu');

-- INSERT
call sp_students(4, null, 'Diego', 'Moura', 'diego.moura@uni.edu');

-- UPDATE (mudar email do Bruno)
call sp_students(2, 2, null, null, 'bruno.upd@uni.edu');

-- DELETE (apagar Diego recém inserido)
-- (pegar id dele primeiro, se necessário)
-- Exemplo: supondo que retornou 4
call sp_students(3, 4, null, null, null);

-- SELECT final
call sp_students(1, null, null, null, null);
