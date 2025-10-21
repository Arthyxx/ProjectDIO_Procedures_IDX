drop database if exists ecommerce;
create database ecommerce;
use ecommerce;

create table categories (
  category_id int primary key AUTO_INCREMENT,
  category_name varchar(100) not null unique
);

create table products (
  product_id int primary key AUTO_INCREMENT,
  product_sku  varchar(40) not null unique,
  product_name varchar(120) not null,
  category_id  int not null,
  price decimal(10,2) not null check (price >= 0),
  stock int not null default 0 check (stock >= 0),
  constraint fk_product_category foreign key (category_id) references categories(category_id)
);

create table orders (
  order_id int primary key AUTO_INCREMENT,
  order_date datetime not null default CURRENT_TIMESTAMP
);

create table order_items (
  order_item_id int primary key AUTO_INCREMENT,
  order_id  int not null,
  product_id int not null,
  quantity int not null check (quantity > 0),
  unit_price decimal(10,2) not null check (unit_price >= 0),
  constraint fk_item_order  foreign key (order_id)  references orders(order_id),
  constraint fk_item_product foreign key (product_id) references products(product_id)
);
