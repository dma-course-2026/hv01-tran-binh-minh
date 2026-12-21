select * from public.hw13_products
order by product_id asc;


select product_id, product_name, unit_price, stock_quantity 
from public.hw13_products where unit_price >= 80000 and stock_quantity>0 order by product_id asc;

select product_id, product_name, unit_price, stock_quantity
from public.hw13_products where unit_price between 10000 and 100000
order by product_id asc, unit_price desc
limit 3;

select product_id, product_name,note
from public.hw13_products where note is null order by product_id asc


select product_id, product_name, unit_price, stock_quantity, (unit_price*stock_quantity)as inventory_value 
from public.hw13_products
order by product_id asc


select product_id, product_name, category, stock_quantity from public.hw13_products where(category='Văn phòng phẩm'or category='Gia dụng')and stock_quantity>0
order by product_id asc
