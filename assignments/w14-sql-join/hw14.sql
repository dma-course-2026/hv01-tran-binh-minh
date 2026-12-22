rollback
SELECT current_database(), current_user;
CREATE TABLE public.dml_products (
    product_id INTEGER PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0),
    stock_quantity INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    note TEXT
);
select * from public.dml_products
BEGIN;

DROP TABLE IF EXISTS public.dml_products;
DROP TABLE IF EXISTS public.product_categories;

CREATE TABLE public.product_categories (
    category_id INTEGER PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL UNIQUE,
    category_description TEXT NOT NULL
);

INSERT INTO public.product_categories (category_id, category_name, category_description)
VALUES
    (1, 'Thời trang', 'Quần áo và phụ kiện'),
    (2, 'Văn phòng phẩm', 'Đồ dùng học tập và làm việc'),
    (3, 'Gia dụng', 'Đồ dùng trong nhà');

CREATE TABLE public.dml_products (
    product_id INTEGER PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category_id INTEGER REFERENCES public.product_categories (category_id),
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0),
    stock_quantity INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    note TEXT
);

INSERT INTO public.dml_products
    (product_id, product_name, category_id, unit_price, stock_quantity, note)
VALUES
    (1, 'Áo', 1, 100000, 5, NULL),
    (2, 'Túi', 1, 150000, 0, 'Mẫu mới'),
    (3, 'Bút', 2, 10000, 10, NULL),
    (4, 'Sổ', 2, 30000, 8, 'Bìa cứng'),
    (5, 'Mũ', 1, 80000, 3, NULL);

COMMIT;
SELECT product_id, product_name, category_id
FROM public.dml_products
ORDER BY product_id;

SELECT category_id, category_name, category_description
FROM public.product_categories
ORDER BY category_id;

SELECT product_id, product_name, stock_quantity
FROM public.dml_products
WHERE stock_quantity > 0
ORDER BY product_id;


SELECT COUNT(*) AS total_categories FROM public.product_categories;
SELECT COUNT(*) AS total_products FROM public.dml_products;


--Core 
create table public.stock_receipts
receipt_id integer primary key,
product_id integer not null references public.dml_products(product_id),
received_on date not null,
quantity integer not null (quantity > 0)
);
INSERT INTO public.stock_receipts (receipt_id, product_id, received_on, quantity)
VALUES 
    (101, 1, '2026-01-05', 6),
    (102, 1, '2026-01-08', 4),
    (103, 3, '2026-01-07', 10),
    (104, 4, '2026-01-08', 8),
    (105, 4, '2026-01-09', 2);

SELECT receipt_id, product_id, received_on, quantity
FROM public.stock_receipts
ORDER BY receipt_id;


-- 3. Core — Sửa, xóa và đọc lại
SELECT * FROM public.stock_receipts
WHERE receipt_id = 102;


UPDATE public.stock_receipts
SET quantity =5
WHERE receipt_id = 102


SELECT * FROM public.stock_receipts
WHERE receipt_id = 105;



DELETE FROM public.stock_receipts
WHERE receipt_id = 105


SELECT * FROM public.stock_receipts
WHERE receipt_id = 105;

SELECT COUNT(*) AS total_receipts
FROM public.stock_receipts

SELECT receipt_id, product_id, received_on, quantity
FROM public.stock_receipts
ORDER BY received_on DESC, receipt_id DESC
LIMIT 2;


-- 4. Core — Trả lời bằng JOIN
SELECT r.receipt_id, r.received_on, r.quantity, p.product_name, c.category_description
FROM public.stock_receipts AS r
INNER JOIN public.dml_products AS p
     ON r.product_id =p.product_id
INNER JOIN public.product_categories AS c
     ON p.category_id= c.category_id
ORDER BY r.receipt_id ASC;


SELECT
    p.product_id,
    p.product_name,
    r.receipt_id,
    r.received_on
FROM public.dml_products AS p
LEFT JOIN public.stock_receipts AS r
    ON p.product_id = r.product_id
ORDER BY p.product_id ASC, r.receipt_id ASC;

SELECT
    p.product_id,
    p.product_name
FROM public.dml_products AS p
LEFT JOIN public.stock_receipts AS r
    ON p.product_id = r.product_id
WHERE r.receipt_id IS NULL
ORDER BY p.product_id ASC;





