CREATE TABLE apartments(
id SERIAL PRIMARY KEY,
name VARCHAR(50),
address VARCHAR(100),
city VARCHAR(50),
postal_code VARCHAR(10),
bedrooms INT,
area_m2 NUMERIC(6,2),
price NUMERIC(10,2),
available BOOLEAN,
published_date DATE
);

INSERT INTO apartments(name, address, city, postal_code,
bedrooms, area_m2, price, available, published_date)
VALUES ('metejon', 'rivadavia 9876','corrintes',
'3400',3,70,800000,TRUE,CURRENT_DATE);

SELECT * FROM apartments;

INSERT INTO apartments (name, address, city, postal_code, bedrooms, area_m2, price, available, published_date) VALUES
('Depto Centro 1', 'Junín 1250', 'Corrientes', '3400', 2, 54.50, 450000.00, TRUE, '2025-01-10'),
('Depto Costanera', 'Av. Costanera 320', 'Corrientes', '3400', 3, 88.00, 920000.00, TRUE, '2025-01-15'),
('Depto Cambá Cuá', 'San Luis 740', 'Corrientes', '3400', 1, 38.00, 310000.00, FALSE, '2025-02-01'),
('Depto Libertad', 'Av. 3 de Abril 1510', 'Corrientes', '3400', 2, 58.00, 510000.00, TRUE, '2025-02-12'),
('Depto La Cruz', 'Salta 980', 'Corrientes', '3400', 2, 60.00, 540000.00, TRUE, '2025-02-20'),
('Depto Sarmiento', 'Av. Sarmiento 450', 'Resistencia', '3500', 2, 52.00, 420000.00, TRUE, '2025-01-18'),
('Depto Plaza 25', 'Frondizi 210', 'Resistencia', '3500', 1, 35.50, 290000.00, TRUE, '2025-01-25'),
('Depto Güemes Res', 'Güemes 630', 'Resistencia', '3500', 3, 95.00, 780000.00, FALSE, '2025-02-05'),
('Depto San Martín', 'Av. 9 de Julio 1120', 'Resistencia', '3500', 2, 68.00, 490000.00, TRUE, '2025-03-01'),
('Depto Palermo', 'Honduras 4820', 'Buenos Aires', 'C1414', 2, 56.00, 1250000.00, TRUE, '2025-01-08'),
('Depto Recoleta', 'Av. Santa Fe 2150', 'Buenos Aires', 'C1123', 3, 110.00, 1950000.00, TRUE, '2025-01-20'),
('Depto Belgrano', 'Av. Cabildo 1890', 'Buenos Aires', 'C1426', 2, 64.50, 1180000.00, FALSE, '2025-02-03'),
('Depto Caballito', 'Av. Rivadavia 5120', 'Buenos Aires', 'C1424', 1, 40.00, 750000.00, TRUE, '2025-02-14'),
('Depto Almagro', 'Av. Corrientes 3980', 'Buenos Aires', 'C1194', 2, 49.00, 890000.00, TRUE, '2025-02-22'),
('Depto San Telmo', 'Defensa 890', 'Buenos Aires', 'C1065', 3, 59.50, 1050000.00, FALSE, '2025-03-04'),
('Depto Nueva Cba', 'Av. Hipólito Yrigoyen 340', 'Córdoba', 'X5000', 1, 42.00, 520000.00, TRUE, '2025-01-12'),
('Depto General Paz', '24 de Septiembre 1050', 'Córdoba', 'X5004', 2, 57.50, 680000.00, TRUE, '2025-01-29'),
('Depto Alberdi', 'Av. Colón 1620', 'Córdoba', 'X5000', 2, 65.00, 610000.00, FALSE, '2025-02-09'),
('Depto Güemes Cba', 'Belgrano 780', 'Córdoba', 'X5000', 1, 36.00, 480000.00, TRUE, '2025-02-18'),
('Depto Cerro', 'Av. Rafael Núñez 4100', 'Córdoba', 'X5009', 4, 130.00, 1400000.00, TRUE, '2025-03-06'),
('Depto Pichincha', 'Bv. Oroño 220', 'Rosario', 'S2000', 2, 55.00, 720000.00, TRUE, '2025-01-14'),
('Depto Monumento', 'Córdoba 850', 'Rosario', 'S2000', 3, 85.00, 960000.00, FALSE, '2025-01-27'),
('Depto Echesortu', 'Mendoza 3920', 'Rosario', 'S2002', 2, 59.00, 640000.00, TRUE, '2025-02-11'),
('Depto Fisherton', 'Av. Eva Perón 7800', 'Rosario', 'S2008', 3, 102.00, 1150000.00, TRUE, '2025-02-25'),
('Depto Abasto Ros', 'Av. Pellegrini 1430', 'Rosario', 'S2000', 1, 39.00, 495000.00, TRUE, '2025-03-08'),
('Depto Quinta Sec', 'Av. Emilio Civit 510', 'Mendoza', 'M5500', 3, 98.00, 1100000.00, TRUE, '2025-01-19'),
('Depto Arístides', 'Arístides Villanueva 380', 'Mendoza', 'M5500', 2, 53.00, 710000.00, TRUE, '2025-02-02'),
('Depto Godoy Cruz', 'San Martín Sur 940', 'Mendoza', 'M5501', 2, 62.00, 650000.00, FALSE, '2025-02-16'),
('Depto Chacras', 'Viamonte 4920', 'Mendoza', 'M5505', 4, 145.00, 1600000.00, TRUE, '2025-03-10');

select count(*) from apartments;
--ejercicio 1
select * from apartments order by price;
--ejercico 2
select avg(price) as precio_promedio from apartments;
--ejercicio 3
select name, address, city,
bedrooms, area_m2, price, available from apartments
where (bedrooms>=2 and area_m2<60);

/*parte 2*/
CREATE TABLE sales (
    id SERIAL PRIMARY KEY,
    product VARCHAR(50),
    category VARCHAR(30),
    price NUMERIC,
    quantity INT,
    sale_date DATE
);
INSERT INTO sales (product, category, price, quantity, sale_date) VALUES
('Mouse', 'Electronics', 15, 4, '2023-07-10'),
('Keyboard', 'Electronics', 30, 2, '2023-07-11'),
('Notebook', 'Stationery', 8, 10, '2023-07-12'),
('Pen', 'Stationery', 2, 25, '2023-07-13'),
('Headphones', 'Electronics', 40, 3, '2023-07-14'),
('Monitor', 'Electronics', 120, 1, '2023-07-15'),
('Desk Chair', 'Furniture', 85, 2, '2023-07-16'),
('Notebook Case', 'Accessories', 25, 3, '2023-07-17'),
('Printer Paper', 'Stationery', 6, 15, '2023-07-18'),
('USB Drive', 'Electronics', 12, 5, '2023-07-19'),
('Desk Lamp', 'Furniture', 35, 4, '2023-07-20'),
('Stapler', 'Stationery', 7, 6, '2023-07-21'),
('Calculator', 'Electronics', 20, 3, '2023-07-22'),
('Water Bottle', 'Accessories', 10, 8, '2023-07-23'),
('Laptop Stand', 'Accessories', 45, 2, '2023-07-24'),
('Office Desk', 'Furniture', 150, 1, '2023-07-25'),
('Whiteboard', 'Furniture', 60, 1, '2023-07-26'),
('Marker Set', 'Stationery', 5, 12, '2023-07-27'),
('Mouse Pad', 'Accessories', 8, 7, '2023-07-28'),
('Webcam', 'Electronics', 50, 2, '2023-07-29'),
('Smartphone', 'Electronics', 300, 1, '2023-07-30'),
('Notebook Pro', 'Electronics', 900, 1, '2023-07-31'),
('File Cabinet', 'Furniture', 120, 1, '2023-08-01'),
('Backpack', 'Accessories', 40, 3, '2023-08-02'),
('Binder', 'Stationery', 4, 20, '2023-08-03'),
('Headset Stand', 'Accessories', 15, 5, '2023-08-04'),
('Desk Organizer', 'Accessories', 12, 6, '2023-08-05'),
('Laptop Sleeve', 'Accessories', 30, 2, '2023-08-06'),
('Paper Clips', 'Stationery', 1, 50, '2023-08-07'),
('Surge Protector', 'Electronics', 25, 3, '2023-08-08'),
('Pen Holder', 'Accessories', 5, 10, '2023-08-09');

--ejercicio 1
SELECT * FROM sales
WHERE category='Electronics';
--ejer 2
SELECT SUM(price*quantity) as total_categoria, category 
from sales group by category;
--ejer3
SELECT SUM(price*quantity) as total_categoria, category
from sales group by category
order by total_categoria desc limit 1;
--ejer4
select *from sales where price >20;
--ejer 5
select sum(quantity) as cantidad_vedida, product
from sales group by product;
--ejer 6
select avg(price*quantity) as promedio_venta, product
from sales group by product;
--ejer7
select sum(quantity) as cantidad_vedida, product
from sales group by product
order by cantidad_vedida desc limit 3;
--agrego otra venta para ver si esta agrupando bien
INSERT INTO sales (product, category, price, quantity, sale_date)
VALUES('Binder', 'Stationery', 4, 20, '2023-08-03');--si anduvo
--ejer 8
select *from sales where sale_date >'2023-06-12';
--ejer 9
select category, sum(price*quantity) as ingreso_total
from sales
group by category
having sum(price*quantity)>600 ;
--puse 500 porque todas son mayor a 50, se sabe del ejer 2
--ejer 10
select * from sales
where product like('H%');
--ejer 11
select round(avg(quantity),2) as cantidad_prom, category
from sales group by category;
--ejer 12
select id as venta_nro,product,category, price*quantity as total_fila
from sales order by total_fila desc;
--ejer 13
select * from sales
where category='Electronics' and quantity>2 and price<40;
