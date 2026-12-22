<<<<<<< HEAD
CHUẨN BỊ DỮ LIỆU ĐẦU VÀO
Sử dụng lại 2 bảng có sẵn từ Bài 01 là public.product_categories và public.dml_products nối với nhau bằng category_id.
Sài select count(*) để kiểm tra lại số dòng
Tạo thêm bảng public.stock_receipts có khóa ngoại product_id chỏ về public.dml_products(product_id) 
KẾT QUẢ Q1-Q3
Q1: 4 dòng. Áo xuất hiện 2 lần.
Q2: 6 dòng 
Q3: 2 dòng (túi và mũ)
VÌ SAO ÁO XUẤT HIỆN 2 LẦN TRONG Q1 NHƯNG KHÔNG PHẢI LỖI TRÙNG DƯ LIỆU
Trong Q1, mỗi dòng kết quả đại diện cho một lần nhập hàng grain là 1 dòng của bảng stock_receipts, phân loại bằng khóa chính receipt_id
Sản phẩm Áo (product_id = 1) thực tế có 2 lần nhập khác nhau: lần 101 vào ngày 2026-01-05 và lần 102 vào ngày 2026-01-08. Vì vậy khi nối từ stock_receipts sang dml_products và product_categories, Áo xuất hiện ở 2 dòng với 2 mã receipt_id khác nhau là đúng với dữ liệu thực tế, không phải lỗi nhân bản hay trùng dữ liệu do JOIN
=======
Chuẩn bị dữ liệu đầu vào
Sử dụng lại 2 bảng có sẵn từ Bài 01 là public.product_categories và public.dml_products nối với nhau bằng category_id.
Sài select count(*) để kiểm tra lại số dòng
Tạo thêm bảng public.stock_receipts có khóa ngoại product_id chỏ về public.dml_products(product_id) 
KẾT QUẢ Q1-Q3
Q1: 4 dòng. Áo xuất hiện 2 lần.
Q2: 6 dòng 
Q3: 2 dòng (túi và mũ)
Vì sao "Áo" xuất hiện hai lần trong Q1 nhưng không phải lỗi trùng dữ liệu?
Trong Q1, mỗi dòng kết quả đại diện cho một lần nhập hàng (grain là 1 dòng của bảng stock_receipts, phân loại bằng khóa chính receipt_id
Sản phẩm Áo (product_id = 1) thực tế có 2 lần nhập khác nhau: lần 101 vào ngày 2026-01-05 và lần 102 vào ngày 2026-01-08. Vì vậy khi nối từ stock_receipts sang dml_products và product_categories, Áo xuất hiện ở 2 dòng với 2 mã receipt_id khác nhau là đúng với dữ liệu thực tế, không phải lỗi nhân bản hay trùng dữ liệu do JOI
>>>>>>> 9e4d578626337c7b0e33f6fd04e09632a45c9255
