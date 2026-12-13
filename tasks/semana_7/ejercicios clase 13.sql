/*vistas*/
--ejercicio 1
create or replace view vista_detalle_ventas as
select v.id as venta_id, v.fecha,
c.nombre as cliente,
mp.nombre as metodo_pago,
p.nombre as producto,
pr.nombre as proveedor,
vp.cantidad, vp.precio_unitario,
vp.cantidad*vp.precio_unitario as subtotal
from ventas v
inner join clientes c on c.id=v.cliente_id
inner join metodos_pago mp on mp.id=v.metodo_pago_id
inner join venta_productos vp on vp.venta_id=v.id
inner join productos p on p.id=vp.producto_id
inner join proveedores pr on pr.id=p.proveedor_id;

select * from vista_detalle_ventas limit 15;

--ejer 2
--total gastado por cliente
select cliente, sum(subtotal) as total_gastado
from vista_detalle_ventas
group by cliente
order by total_gastado desc;

--productos mas vendidos en unidades
select producto, sum(cantidad) as unidades_vendidas
from vista_detalle_ventas
group by producto
order by unidades_vendidas desc;

--ejer 3
create or replace view vista_stock_bajo as
select p.id, p.nombre, p.stock,
pr.nombre as proveedor, pr.telefono
from productos p
inner join proveedores pr on pr.id=p.proveedor_id
where p.stock<10;

select * from vista_stock_bajo order by stock;

--ejer 4
create materialized view mv_ventas_por_mes as
select date_trunc('month', fecha)::date as mes,
count(*) as cantidad_ventas,
sum(total) as total_vendido
from ventas
group by 1;

select * from mv_ventas_por_mes order by mes;

insert into ventas (cliente_id, metodo_pago_id, fecha, total)
values (1, 3, '2025-12-05 11:20:00', 25.00);

select * from mv_ventas_por_mes order by mes;
--no cambio nada porque la vista materializada guarda el resultado fijo y no se actualiza sola

refresh materialized view mv_ventas_por_mes;

select * from mv_ventas_por_mes order by mes; --ahora si aparece diciembre

/*indices*/
--ejer 5
select tablename, indexname, indexdef
from pg_indexes
where schemaname='public'
order by tablename;
/*ya tienen indice los id de todas las tablas, la pk compuesta (venta_id, producto_id)
de venta_productos y email en clientes, porque postgres crea indices automaticamente
para las primary key y las restricciones unique (para las fk no)*/

--ejer 6
create table prueba_indices as
select g as id,
(random()*1000)::int as cliente_id,
now() - random()*interval '365 days' as fecha,
round((random()*100)::numeric, 2) as total
from generate_series(1, 1000000) as g;

explain analyze
select * from prueba_indices where cliente_id=42;
--sin indice: Parallel Seq Scan on prueba_indices | Execution Time: 2957.115 ms

create index idx_prueba_cliente_id on prueba_indices(cliente_id);

explain analyze
select * from prueba_indices where cliente_id=42;
--con indice: Bitmap Heap Scan / Bitmap Index Scan on idx_prueba_cliente_id | Execution Time: 529.712 ms

drop table prueba_indices;

--ejer 7
create index idx_ventas_cliente_id on ventas(cliente_id);
create index idx_venta_productos_producto on venta_productos(producto_id);
create index idx_ventas_fecha on ventas(fecha);

select tablename, indexname, indexdef
from pg_indexes
where schemaname='public'
order by tablename, indexname;

/*funciones y procedimientos*/
--ejer 8
create or replace function fn_total_gastado(p_cliente_id int)
returns numeric
language sql
as $$
    select coalesce(sum(vp.cantidad*vp.precio_unitario), 0)
    from ventas v
    inner join venta_productos vp on vp.venta_id=v.id
    where v.cliente_id=p_cliente_id;
$$;

select id, nombre, fn_total_gastado(id) as total_gastado
from clientes
order by total_gastado desc;

--ejer 9
create or replace procedure sp_aumentar_precios(p_proveedor_id int, p_porcentaje numeric)
language plpgsql
as $$
declare
    v_filas int;
begin
    update productos
    set precio = round(precio*(1 + p_porcentaje/100), 2)
    where proveedor_id=p_proveedor_id;

    get diagnostics v_filas = row_count;
    raise notice 'se actualizaron % productos', v_filas;
end;
$$;

--lacteos del valle es id 8 (antes)
select id, nombre, precio from productos where proveedor_id=8 order by id;

call sp_aumentar_precios(8, 10);

--despues del aumento del 10%
select id, nombre, precio from productos where proveedor_id=8 order by id;

/*triggers*/
--ejer 10
create or replace function fn_descontar_stock()
returns trigger
language plpgsql
as $$
begin
    update productos
    set stock = stock - new.cantidad
    where id=new.producto_id;

    return new;
end;
$$;

create trigger trg_descontar_stock
after insert on venta_productos
for each row
execute function fn_descontar_stock();

--stock de leche entera (id 1) antes: 100
select id, nombre, stock from productos where id=1;

insert into ventas (cliente_id, metodo_pago_id)
values (1, 3)
returning id; --devuelve 152 (la 151 se creo en el ejer 4)

insert into venta_productos (venta_id, producto_id, cantidad, precio_unitario)
values (152, 1, 3, 1.50);

--stock despues: 97
select id, nombre, stock from productos where id=1;

--ejer 11
--jamon cocido (id 25) tiene stock 0
-- insert into venta_productos (venta_id, producto_id, cantidad, precio_unitario)
-- values (152, 25, 2, 3.10);
-- ERROR:  new row for relation "productos" violates check constraint "productos_stock_check"

select * from venta_productos where venta_id=152;
/*no se guardo la linea en venta_productos: al dispararse el trigger intenta dejar
el stock en -2, falla la constraint check (stock >= 0) de productos y como el insert
y el trigger corren en la misma transaccion se deshace todo junto*/
