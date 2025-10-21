use ecommerce;
DELIMITER $$

-- Uma procedure para CRUD de products controlada por p_action
-- p_action: 1=select (todos/por id/sku), 2=update, 3=delete, 4=insert
create or replace procedure sp_products(
    in p_action int,
    in p_product_id int,
    in p_product_sku varchar(40),
    in p_product_name varchar(120),
    in p_category_id int,
    in p_price decimal(10,2),
    in p_stock int
)
begin
  -- select
  if p_action = 1 then
    if p_product_id is not null then
      select p.*, c.category_name
        from products p join categories c on c.category_id=p.category_id
       where p.product_id = p_product_id;
    elseif p_product_sku is not null then
      select p.*, c.category_name
        from products p join categories c on c.category_id=p.category_id
       where p.product_sku = p_product_sku;
    else
      select p.*, c.category_name
        from products p join categories c on c.category_id=p.category_id
       order by p.product_name;
    end if;

  -- update
  elseif p_action = 2 then
    if p_product_id is null then
      SIGNAL SQLSTATE '45000' set MESSAGE_TEXT='UPDATE requer p_product_id';
    end if;

    update products
       set product_sku  = COALESCE(p_product_sku,  product_sku),
           product_name = COALESCE(p_product_name, product_name),
           category_id  = COALESCE(p_category_id,  category_id),
           price        = COALESCE(p_price,        price),
           stock        = COALESCE(p_stock,        stock)
     where product_id = p_product_id;

    select ROW_COUNT() as rows_affected;

  -- delete
  elseif p_action = 3 then
    if p_product_id is null then
      SIGNAL SQLSTATE '45000' set MESSAGE_TEXT='DELETE requer p_product_id';
    end if;

    delete from products where product_id = p_product_id;
    select ROW_COUNT() as rows_affected;

  -- insert
  elseif p_action = 4 then
    if p_product_sku is null or p_product_name is null
       or p_category_id is null or p_price is null or p_stock is null then
      SIGNAL SQLSTATE '45000' set MESSAGE_TEXT='INSERT requer sku, name, category_id, price, stock';
    end if;

    insert into products (product_sku, product_name, category_id, price, stock)
    values (p_product_sku, p_product_name, p_category_id, p_price, p_stock);

    select LAST_insert_ID() as new_product_id;

  else
    SIGNAL SQLSTATE '45000' set MESSAGE_TEXT='p_action inválido. Use 1=select, 2=update, 3=delete, 4=insert';
  end if;
end$$

DELIMITER ;
