/*exploracion de northwind*/
--1. listar todos los clientes
select * from customers;

--2. nombre de producto y precio unitario
select product_name, unit_price
from products;

--3. productos con precio mayor a 50
select product_name, unit_price
from products
where unit_price > 50;

--4. clientes ordenados por pais
select company_name, country
from customers
order by country;

--5. cantidad total de pedidos
select count(*) as total_pedidos
from orders;

--6. productos con stock bajo (menos de 10 unidades)
select product_name, units_in_stock
from products
where units_in_stock < 10;

--7. join simple: productos y su proveedor
select p.product_name, s.company_name as proveedor
from products p
inner join suppliers s on p.supplier_id=s.supplier_id;

--8. join con filtro: productos caros y su categoria
select p.product_name, c.category_name, p.unit_price
from products p
inner join categories c on p.category_id=c.category_id
where p.unit_price > 50;

--9. join multiple: pedidos con cliente y empleado
select o.order_id,
c.company_name as cliente,
e.first_name || ' ' || e.last_name as empleado
from orders o
inner join customers c on o.customer_id=c.customer_id
inner join employees e on o.employee_id=e.employee_id;

--10. join multiple con filtro: pedidos enviados a alemania
select c.company_name as cliente,
p.product_name,
od.quantity,
o.ship_country
from orders o
inner join customers c on o.customer_id=c.customer_id
inner join order_details od on o.order_id=od.order_id
inner join products p on od.product_id=p.product_id
where o.ship_country='Germany';

--11. self join: cada empleado y su jefe
select e.first_name || ' ' || e.last_name as empleado,
j.first_name || ' ' || j.last_name as jefe
from employees e
left join employees j on e.reports_to=j.employee_id
order by jefe, empleado;

--12. pregunta de negocio: cuanto vendimos por categoria
select c.category_name,
round(sum(od.quantity*od.unit_price*(1 - od.discount))::numeric, 2) as total_ventas
from order_details od
inner join products p on od.product_id=p.product_id
inner join categories c on p.category_id=c.category_id
group by c.category_name
order by total_ventas desc;

/*modelo estrella - schema analitico northwind_olap*/
drop schema if exists northwind_olap cascade;
create schema if not exists northwind_olap;

--tabla de hechos: fact_sales (granularidad: 1 linea de pedido)
create table northwind_olap.fact_sales as
select
    od.order_id,
    o.order_date,
    o.customer_id,
    o.employee_id,
    o.ship_via as shipper_id,
    od.product_id,
    od.quantity,
    od.unit_price,
    od.discount,
    (od.quantity*od.unit_price*(1 - od.discount))::numeric(10,2) as total_amount
from public.order_details od
inner join public.orders o on od.order_id=o.order_id;

select * from northwind_olap.fact_sales limit 15;

--validacion de filas origen vs fact_sales (ambas 2155)
select
    (select count(*) from public.order_details) as lineas_origen,
    (select count(*) from northwind_olap.fact_sales) as lineas_fact;

--dimensiones
--dim_customer
create table northwind_olap.dim_customer as
select
    customer_id,
    company_name,
    contact_name,
    country,
    city,
    region
from public.customers;

--dim_product (desnormaliza products + categories + suppliers)
create table northwind_olap.dim_product as
select
    p.product_id,
    p.product_name,
    c.category_name,
    s.company_name as supplier_name
from public.products p
left join public.categories c on p.category_id=c.category_id
left join public.suppliers s on p.supplier_id=s.supplier_id;

--dim_employee
create table northwind_olap.dim_employee as
select
    employee_id,
    first_name,
    last_name,
    title,
    city,
    country
from public.employees;

--dim_shipper
create table northwind_olap.dim_shipper as
select
    shipper_id,
    company_name as shipper_name
from public.shippers;

--dim_date
create table northwind_olap.dim_date as
select distinct
    order_date::date as date_key,
    extract(year from order_date)::int as year,
    extract(quarter from order_date)::int as quarter,
    extract(month from order_date)::int as month,
    to_char(order_date, 'FMMonth') as month_name,
    extract(day from order_date)::int as day,
    extract(dow from order_date)::int as weekday,
    to_char(order_date, 'FMDay') as weekday_name
from public.orders
where order_date is not null;

/*consultas analiticas sobre northwind_olap*/
--ventas por categoria
select p.category_name,
sum(f.total_amount) as total_sales
from northwind_olap.fact_sales f
inner join northwind_olap.dim_product p on f.product_id=p.product_id
group by p.category_name
order by total_sales desc;

--ventas totales por producto
select p.product_name,
sum(f.total_amount) as total_sales
from northwind_olap.fact_sales f
inner join northwind_olap.dim_product p on f.product_id=p.product_id
group by p.product_name
order by total_sales desc;

--ventas por pais del cliente
select c.country,
sum(f.total_amount) as total_sales
from northwind_olap.fact_sales f
inner join northwind_olap.dim_customer c on f.customer_id=c.customer_id
group by c.country
order by total_sales desc;

--ventas por empleado
select e.first_name || ' ' || e.last_name as employee_name,
sum(f.total_amount) as total_sales,
count(distinct f.order_id) as orders_handled
from northwind_olap.fact_sales f
inner join northwind_olap.dim_employee e on f.employee_id=e.employee_id
group by employee_name
order by total_sales desc;

--ventas mensuales
select d.year, d.month, d.month_name,
sum(f.total_amount) as total_sales
from northwind_olap.fact_sales f
inner join northwind_olap.dim_date d on f.order_date=d.date_key
group by d.year, d.month, d.month_name
order by d.year, d.month;

--top 10 clientes
select c.company_name as customer,
sum(f.total_amount) as total_sales
from northwind_olap.fact_sales f
inner join northwind_olap.dim_customer c on f.customer_id=c.customer_id
group by c.company_name
order by total_sales desc
limit 10;

--ventas por empresa de envio
select s.shipper_name,
sum(f.total_amount) as total_sales,
count(distinct f.order_id) as total_orders
from northwind_olap.fact_sales f
inner join northwind_olap.dim_shipper s on f.shipper_id=s.shipper_id
group by s.shipper_name
order by total_sales desc;
