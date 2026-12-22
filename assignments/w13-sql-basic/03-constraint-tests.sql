--Core G
INSERT INTO public.hw13_products (product_id, product_code, product_name, category, unit_price)
VALUES (1, 'P101', 'Sản phẩm thử T1', 'Thời trang', 50000);.
SELECT * FROM public.hw13_products
ORDER BY product_id ASC;
 

INSERT INTO public.hw13_products (product_id, product_code, product_name, category, unit_price)
VALUES (102, 'P001', 'Sản phẩm thử T1', 'Thời trang', 50000);
SELECT * FROM public.hw13_products
ORDER BY product_id ASC;

INSERT INTO public.hw13_products (product_id, product_code, product_name, category, unit_price)
VALUES (103, 'P103', NULL, 'Văn phòng phẩm', 20000);
SELECT * FROM public.hw13_products
ORDER BY product_id ASC;

INSERT INTO public.hw13_products (product_id, product_code, product_name, category, unit_price)
VALUES (104, 'P104', 'Sản phẩm thử T4', 'Gia dụng', -10000);
SELECT * FROM public.hw13_products
ORDER BY product_id ASC;