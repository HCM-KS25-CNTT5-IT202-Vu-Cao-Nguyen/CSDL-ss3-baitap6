create table products (
    product_id   char(3),
    product_name varchar(100),
    size         varchar(10),
    price        decimal(12, 2)
);
 
 
insert into products (product_id, product_name, size, price) values
    ('P01', 'Ao so mi trang', 'L',   250000),
    ('P02', 'Quan Jean xanh', 'M',   450000),
    ('P03', 'Ao thun Basic',  'XL',  150000),
    ('P04', 'Ao hoodie',      'S',   350000),
    ('P05', 'Ao khoac da',    'L',   550000),
    ('P06', 'Quan short',     'M',   180000),
    ('P07', 'Dam hoa nho',    'S',   320000),
    ('P08', 'Ao len cao co',  'XL',  420000),
    ('P09', 'Chan vay mini',  'M',   270000),
    ('P10', 'Bo the thao',    'L',   480000),
    ('P11', 'Ao croptop',     NULL,  160000),
    ('P12', 'Quan kaki',      NULL,  390000),
    ('P13', 'Ao bomber',      'L',  -510000),
    ('P14', 'Dam suong',      'XL', -290000),
    ('P15', 'Ao gi let',      NULL,  -99000);
 
 
set @tang_gia = 1.10;
 
update products
set price = price * @tang_gia;
 
 
delete from products
where size is null
   or price <= 0;
 
 
select * from products;