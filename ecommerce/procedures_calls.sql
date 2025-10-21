use ecommerce;

-- SELECT (todos)
call sp_products(1, null, null, null, null, null, null);

-- SELECT (por SKU)
call sp_products(1, null, 'SKU-BOOK-010', null, null, null, null);

-- INSERT
call sp_products(4, null, 'SKU-GAME-999', 'Headset Gamer', 3, 299.90, 15);

-- UPDATE (ajustar estoque e preço do produto recém inserido; supondo id=5)
call sp_products(2, 5, null, null, null, 279.90, 20);

-- DELETE (apagar o produto id=5)
call sp_products(3, 5, null, null, null, null, null);

-- SELECT final
call sp_products(1, null, null, null, null, null, null);
