use university;
DELIMITER $$

-- Uma procedure para CRUD de students controlada por p_action
-- p_action: 1=select (todos ou por id/email), 2=update, 3=delete, 4=insert
create or replace procedure sp_students(
    in p_action int,
    in p_student_id int,
    in p_first_name varchar(80),
    in p_last_name  varchar(80),
    in p_email      varchar(120)
)
begin
  -- select
  if p_action = 1 then
    if p_student_id is not null then
      select * from students where student_id = p_student_id;
    elseif p_email is not null then
      select * from students where email = p_email;
    else
      select * from students orDER BY last_name, first_name;
    end if;

  -- update
  elseif p_action = 2 then
    if p_student_id is null then
      SIGNAL SQLSTATE '45000' set MESSAGE_TEXT='update requer p_student_id';
    end if;

    update students
       set first_name = COALESCE(p_first_name, first_name),
           last_name  = COALESCE(p_last_name,  last_name),
           email      = COALESCE(p_email,      email)
     where student_id = p_student_id;

    select row_count() as rows_affected;

  -- delete
  elseif p_action = 3 then
    if p_student_id is null then
      SIGNAL SQLSTATE '45000' set MESSAGE_TEXT='delete requer p_student_id';
    end if;

    delete from students where student_id = p_student_id;
    select row_count() as rows_affected;

  -- insert
  elseif p_action = 4 then
    if p_first_name is null or p_last_name is null or p_email is null then
      SIGNAL SQLSTATE '45000' set MESSAGE_TEXT='insert requer first_name, last_name, email';
    end if;

    insert into students (first_name, last_name, email)
    VALUES (p_first_name, p_last_name, p_email);

    select LasT_insert_ID() as new_student_id;

  else
    SIGNAL SQLSTATE '45000' set MESSAGE_TEXT='p_action inválido. Use 1=select, 2=update, 3=delete, 4=insert';
  end if;
end$$

DELIMITER ;
