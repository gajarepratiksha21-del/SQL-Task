create database shopping_db;
use shopping_db;

-- 30. Create the customer_info table with appropriate constraints.
CREATE TABLE customer_info(cid int primary key,cname varchar(25),email varchar(25),
							mobile_no int ,city varchar(25));
-- 31. Create the product_info table with appropriate constraints.
CREATE TABLE product_info(pid int primary key,pname varchar(25),
                          price float,quantity int);
-- 32. Create the order_info table with appropriate constraints.
CREATE TABLE order_info(oid int PRIMARY KEY, order_date date,
                        total_amt decimal(10,2),status varchar(25));

-- 33. Display all tables.
show tables;
-- 34. Describe all three tables.
describe customer_info;
describe product_info;
describe order_info;
-- 35. Add a pincode column to customer_info.
ALTER TABLE customer_info ADD column pincode int;
-- 36. Add a CHECK constraint to ensure the product price is greater than zero.
alter table product_info add constraint chk_price  check(price>0);
-- 37. Modify the datatype of the total_amount column.
alter table order_info modify column total_amt float;
-- 38. Change the column name status to order_status.
alter table  order_info rename column status to order_status;
-- 39. Add an AUTO_INCREMENT property to an ID column.
alter table customer_info modify column cid int auto_increment;
alter table product_info modify column pid int auto_increment;
alter table order_info modify column oid int auto_increment;
-- 40. Set the next AUTO_INCREMENT value to 101.
alter table customer_info auto_increment=101;
alter table product_info auto_increment=101;
alter table order_info auto_increment=111;







