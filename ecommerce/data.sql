use ecommerce;

insert into categories (category_name) values
 ('Eletrônicos'), ('Livros'), ('Games'), ('Escritório');

insert into products (product_sku, product_name, category_id, price, stock) values
 ('SKU-USB-001','Cabo USB-C 1m',          1, 29.90, 150),
 ('SKU-BOOK-010','MySQL para Iniciantes', 2, 79.00,  40),
 ('SKU-GAME-777','Controle Bluetooth',    3, 199.90, 25),
 ('SKU-OFF-123','Caderno 200 folhas',     4, 12.50, 300);
