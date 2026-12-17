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
se quiere comparar la cantidad de ventas segun vendedor, por lo que un grafico de barras con eje desde que inicia en 0 permite comparar diferencias facilmente.
elegi barras horizontales ordenadas de mayor a menor para que los nombres de los vendedores queden legibles sin cortarse o inclinarsem,
descarté el grafico de torta porque no se esta busando comparar cantidades relativas ni porcentajes sino más bien cantidades absolutas,
y descartado tambien grafico de linea porque son conjunto de datos independientes y no una evolucion en el tiempo.*/
