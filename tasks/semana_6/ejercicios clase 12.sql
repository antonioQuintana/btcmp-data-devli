--ejercicio 1
select pr.nombre as proveedor, p.nombre as producto
from proveedores pr
inner join productos p on p.proveedor_id=pr.id
order by pr.nombre, p.nombre;

--ejer 2
select pr.nombre as proveedor, count(p.id) as cant_productos
from proveedores pr
left join productos p on p.proveedor_id=pr.id
group by pr.id, pr.nombre
order by cant_productos desc;

--ejer3
select v.id, v.cliente_id, v.fecha, v.total
from ventas v
left join venta_productos vp on vp.venta_id=v.id
where vp.venta_id is null
order by v.id;

--ejer 4
select mp.nombre as metodo_pago, count(v.id) as cant_ventas
from ventas v
right join metodos_pago mp on v.metodo_pago_id=mp.id
group by mp.id, mp.nombre
order by cant_ventas desc;

--ejer 5
select p.id, p.nombre as producto, p.precio, p.stock
from productos p
full outer join venta_productos vp on vp.producto_id=p.id
where vp.producto_id is null
order by p.id;

--ejer 6
select p.nombre as producto, p.precio, mp.nombre as metodo_pago
from productos p
cross join metodos_pago mp
order by p.nombre, mp.nombre;
--devuelve 336 filas porque hace todas las combinaciones posibles: 42 productos x 8 metodos de pago

/*joins multiples*/
--ejer 7
select v.id as venta_nro, c.nombre as cliente, v.fecha,
sum(vp.cantidad) as total_unidades
from ventas v
inner join clientes c on c.id=v.cliente_id
inner join venta_productos vp on vp.venta_id=v.id
group by v.id, c.nombre, v.fecha
order by v.fecha;

--ejer 8
select pr.nombre as proveedor, sum(vp.cantidad*vp.precio_unitario) as total_facturado
from proveedores pr
inner join productos p on p.proveedor_id=pr.id
inner join venta_productos vp on vp.producto_id=p.id
group by pr.id, pr.nombre
order by total_facturado desc;

--ejer 9
select p.nombre as producto, pr.nombre as proveedor,
coalesce(sum(vp.cantidad),0) as unidades_vendidas
from productos p
inner join proveedores pr on pr.id=p.proveedor_id
left join venta_productos vp on vp.producto_id=p.id
group by p.id, p.nombre, pr.nombre
order by unidades_vendidas desc;

--ejer 10
select v.id as venta_nro, c.nombre as cliente, mp.nombre as metodo_pago,
count(distinct vp.producto_id) as cant_productos
from ventas v
inner join clientes c on c.id=v.cliente_id
inner join metodos_pago mp on mp.id=v.metodo_pago_id
left join venta_productos vp on vp.venta_id=v.id
group by v.id, c.nombre, mp.nombre
order by cant_productos asc, v.id;

--ejer 11
select pr.nombre as proveedor, count(distinct vp.venta_id) as cant_ventas
from proveedores pr
left join productos p on p.proveedor_id=pr.id
left join venta_productos vp on vp.producto_id=p.id
group by pr.id, pr.nombre
order by cant_ventas asc;

--cambiando el 2do left por inner
select pr.nombre as proveedor, count(distinct vp.venta_id) as cant_ventas
from proveedores pr
left join productos p on p.proveedor_id=pr.id
inner join venta_productos vp on vp.producto_id=p.id
group by pr.id, pr.nombre
order by cant_ventas asc;
/*desaparecen bebidas del litoral y panificadora san juan (quedan 9 de los 11),
porque como no tienen productos cargados quedan en null en el primer left join
y al meter el inner join despues descarta los null y solo deja los que vendieron*/
