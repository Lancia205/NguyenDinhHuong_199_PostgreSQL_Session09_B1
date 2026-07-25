drop table if exists Products cascade;
CREATE TABLE Products
(
    product_id     SERIAL PRIMARY KEY,
    category_id    INT,
    price          NUMERIC(10, 2),
    stock_quantity INT
);

INSERT INTO Products (category_id, price, stock_quantity)
SELECT (random() * 20)::INT,
       ROUND((random() * 1000)::NUMERIC, 2),
       (random() * 100)::INT
FROM generate_series(1, 100000);

create index idx_product_category on Products(category_id);
cluster Products using idx_product_category;
create index idx_product_price on Products(price);

EXPLAIN ANALYZE
select * from Products
where category_id = 5
order by price;