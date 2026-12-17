/*clase 16 - kpi de negocio y visualizacion en metabase*/

--1. kpi elegido: ventas netas por vendedor (empleado)
--pregunta de negocio: ¿cuanto facturo cada vendedor y quienes lideran las ventas de northwind?

--2. query en metabase sobre el schema analitico northwind_olap
select
    e.first_name || ' ' || e.last_name as vendedor,
    sum(f.total_amount) as ventas_netas
from northwind_olap.fact_sales f
inner join northwind_olap.dim_employee e on f.employee_id = e.employee_id
group by e.employee_id, vendedor
order by ventas_netas desc;

--3. grafico elegido: barras horizontales (fila), ordenado de mayor a menor.

/*4. justificacion:
la pregunta busca comparar magnitudes y armar un ranking entre vendedores ("¿quien vendio mas?"), por lo que un grafico de barras con eje desde 0 permite comparar diferencias de un vistazo.
elegi barras horizontales ordenadas de mayor a menor para que los nombres completos se lean sin cortarse ni inclinarse; descarte torta/dona porque con 9 vendedores cuesta distinguir proporciones parecidas, y linea porque son categorias independientes y no una evolucion en el tiempo.*/
