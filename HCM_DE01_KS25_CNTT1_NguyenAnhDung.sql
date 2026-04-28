create  database SalesManagement;
use  SalesManagement;

-- phan  1

create table Product (
	ma_san_pham varchar(50) primary key,
    ten_san_pham varchar(50) NOT NULL,
    hang_san_xuat varchar(50),
    don_gia decimal(15, 2),
    so_luong_ton_kho int
);

create  table Customer (
	ma_khach_hang varchar(50)  primary key,
    ho_ten varchar(100) NOT NULL,
    email varchar(50),
    so_dien_thoai varchar(12),
    dia_chi varchar(255)
);

create table `Order` (
	ma_don_hang varchar(50) PRIMARY KEY,
    ma_khach_hang varchar(50),
    ngay_dat_hang date,
    tong_tien decimal(15, 2),
    foreign key(ma_khach_hang) references Customer(ma_khach_hang)
);

create table Order_Detail  (
	ma_don_hang varchar(50),
    ma_san_pham varchar(50),
    so_luong_mua int,
    gia_ban_thoi_diem_do decimal(15, 2),
    primary key(ma_don_hang, ma_san_pham),
    foreign key(ma_don_hang)  references  `Order`(ma_don_hang),
    foreign key(ma_san_pham) references Product(ma_san_pham)
);

alter table `Order` add Note TEXT;

alter table Product change hang_san_xuat nha_san_xuat varchar(50);

-- drop table Order_Detail;
-- drop table `Order`;

-- phan  2

insert into Customer(ma_khach_hang,  ho_ten, email, so_dien_thoai, dia_chi)  values
('KH001',  'Nguyen Nam Van',  'namvan1234@gmail.com',  '0214583586', '120 Yen Lang'),
('KH002',  'Nguyen Van B',  'vana1234@gmail.com',  '0214583586', '121 Yen Lang'),
('KH003',  'Nguyen Van C',  'vanb1234@gmail.com',  '0123456789', '122 Yen Lang'),
('KH004',  'Nguyen Van D',  'vanc1234@gmail.com',  '0123454389', '123 Yen Lang'),
('KH005',  'Nguyen Van E',  'vand1234@gmail.com',  '0122656789', '124 Yen Lang');

insert  into Product(ma_san_pham, ten_san_pham, nha_san_xuat, don_gia, so_luong_ton_kho) values
('SP001',  'Laptop HP', 'HP',  16500000, 200),
('SP002',  'Laptop Acer', 'Acer',  19600000, 200),
('SP003',  'Laptop Asus', 'Asus',  20500000, 200),
('SP004',  'Laptop MSI', 'MSI',  26500000, 200),
('SP005',  'Laptop Gigay', 'Gigay',  14000000, 200);

insert into `Order`(ma_don_hang, ma_khach_hang, ngay_dat_hang, tong_tien, Note) values
('DH001',  'KH001', '2023-07-20', 19600000, NULL),
('DH002',  'KH002', '2020-02-02', 20500000, NULL),
('DH003',  'KH005', '2023-01-04', 14000000, NULL),
('DH004',  'KH004', '2025-05-05', 26500000, NULL),
('DH005',  'KH003', '2024-08-07', 14000000, NULL);

insert into Order_Detail(ma_don_hang, ma_san_pham, so_luong_mua, gia_ban_thoi_diem_do) values
('DH001',  'SP001', 1,  16500000),
('DH002',  'SP003', 1,  20500000),
('DH003',  'SP004', 1,  26500000),
('DH004',  'SP002', 1,  19600000),
('DH005',  'SP005', 1,  14000000);

update Product set don_gia = don_gia * 1.10 where nha_san_xuat  =  'Apple';

delete from Customer  where so_dien_thoai is null;

-- Phan 3
select *  from Product where don_gia between 14000000 and  20000000;

select c.ho_ten, o.ma_don_hang from Customer c join `Order` o on c.ma_khach_hang
where month(o.ngay_dat_hang) = 3 and year(o.ngay_dat_hang) = 2026;

select p.ten_san_pham from Product p join Order_Detail od on p.ma_san_pham = od.ma_san_pham
where  od.ma_san_pham = 'DH001';