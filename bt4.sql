-- Tạo database
drop database if exists Hospital_Pharmacy;
create database Hospital_Pharmacy;
use Hospital_Pharmacy;

-- Tạo bảng Pharmacy_Inventory
create table Pharmacy_Inventory (
    Inventory_ID int primary key auto_increment,
    Drug_Name varchar(255) not null,
    Batch_Number varchar(100) not null,
    Expiry_Date date not null,
    Quantity int not null
);

-- Thêm dữ liệu mẫu
insert into Pharmacy_Inventory 
(Drug_Name, Batch_Number, Expiry_Date, Quantity)
values
('Paracetamol 500mg', 'PARA001', '2026-01-15', 500),
('Paracetamol 500mg', 'PARA002', '2025-12-01', 320),
('Paracetamol 500mg', 'PARA003', '2025-09-20', 210),

('Amoxicillin 250mg', 'AMOX001', '2025-11-11', 150),
('Amoxicillin 250mg', 'AMOX002', '2026-03-10', 400),
('Amoxicillin 250mg', 'AMOX003', '2025-08-18', 280),

('Vitamin C', 'VITC001', '2027-05-12', 600),
('Vitamin C', 'VITC002', '2025-07-01', 120),
('Vitamin C', 'VITC003', '2026-10-30', 350),

('Ibuprofen 400mg', 'IBU001', '2025-06-15', 200),
('Ibuprofen 400mg', 'IBU002', '2026-02-22', 450),

('Aspirin 81mg', 'ASP001', '2025-09-09', 700),
('Aspirin 81mg', 'ASP002', '2026-12-19', 520),

('Cefixime 200mg', 'CEF001', '2025-10-05', 180),
('Cefixime 200mg', 'CEF002', '2026-04-25', 260),

('Metformin 500mg', 'MET001', '2025-08-08', 300),
('Metformin 500mg', 'MET002', '2026-07-17', 420),

('Omeprazole 20mg', 'OME001', '2025-11-30', 150),
('Omeprazole 20mg', 'OME002', '2026-05-21', 280),

('Losartan 50mg', 'LOS001', '2025-12-12', 310),
('Losartan 50mg', 'LOS002', '2026-09-14', 470);

-- =========================
-- 1. Tạo 2 index đơn lẻ
-- =========================
create index idx_drug_name
on Pharmacy_Inventory(Drug_Name);

create index idx_expiry_date
on Pharmacy_Inventory(Expiry_Date);

-- =========================
-- 2. Composite Index
-- =========================
create index idx_drug_expiry
on Pharmacy_Inventory(Drug_Name, Expiry_Date);

-- =========================
-- 3. Truy vấn tìm kiếm
-- =========================
select *
from Pharmacy_Inventory
where Drug_Name = 'Paracetamol 500mg'
and Expiry_Date <= '2025-12-31';

-- =========================
-- 4. Phân tích hiệu năng
-- =========================
explain
select *
from Pharmacy_Inventory
where Drug_Name = 'Paracetamol 500mg'
and Expiry_Date <= '2025-12-31';

-- =========================
-- 5. Ví dụ LIKE làm vô hiệu hóa index
-- =========================
explain analyze
select *
from Pharmacy_Inventory
where Drug_Name like '%Para%';

-- Vì có ký tự % ở đầu nên MySQL phải quét toàn bộ bảng
-- => Index không được sử dụng hiệu quả

-- =========================
-- 6. LIKE tối ưu hơn
-- =========================
explain analyze 
select *
from Pharmacy_Inventory
where Drug_Name like 'Para%';

-- Trường hợp này Index vẫn có thể hoạt động

-- =========================
-- 7. Full-text Search
-- =========================
alter table Pharmacy_Inventory
add fulltext(Drug_Name);

-- Tìm kiếm gần đúng bằng Full-text
select *
from Pharmacy_Inventory
where match(Drug_Name)
against('Paracetamol');
