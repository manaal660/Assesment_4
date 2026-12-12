CREATE DATABASE product_assessment;

USE product_assessment;

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    price DECIMAL(10,2),
    quantity INT,
    category_id INT
);

INSERT INTO products
(product_id, product_name, price, quantity, category_id)
VALUES
(1, 'Laptop', 50000, 10, 1),
(2, 'Mouse', 500, 50, 1),
(3, 'Keyboard', 1200, 30, 1),
(4, 'Office Chair', 6000, 15, 2),
(5, 'Study Table', 8000, 8, 2),
(6, 'Notebook', 100, 100, 3),
(7, 'Pen', 20, 200, 3),
(8, 'Headphones', 2500, 20, 1),
(9, 'Water Bottle', 300, 40, 4),
(10, 'Smartwatch', 7000, 12, 5);


-- Second Table for Joins

CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(50)
);

INSERT INTO categories
(category_id, category_name)
VALUES
(1, 'Electronics'),
(2, 'Furniture'),
(3, 'Stationery'),
(4, 'Accessories'),
(5, 'Wearables'),
(6, 'Books');

select * from products;
select* from categories;

select *
from products 
where product_name like 'o%' and quantity> 10;

select *
from products
order by price desc 
limit 5; 

select count(*) as total_number_products, avg(price) as average_price, max(price) as highest_price, min(price) as lowest_price
from products;

select round(avg(price),2) as rounded_two_place
from products;

select category_id, count(category_id) as total_number_products 
from products 
group by category_id;

select * 
from categories
where category_id >=2;

select products.product_name, products.price, categories.category_name, categories.category_id
from products 
inner join categories 
on categories.category_id= products.category_id;

select categories.category_name, categories.category_id, count(products.product_name) as number_of_products
from products
right join categories 
on categories.category_id= products.category_id
group by categories.category_id;

select product_name, price
from products 
where price > (select avg(price)
from products);

select product_name, price
from products 
where price = ( select max(price) as highest_price from products);

select categories.category_name, categories.category_id, count(products.product_name) as total_number_products, round(avg(products.price),2) as average_price
from products
right join categories
on categories.category_id= products.category_id
group by categories.category_id 
order by round(avg(products.price),2) desc 







