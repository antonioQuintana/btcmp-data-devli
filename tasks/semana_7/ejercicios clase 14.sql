/*clase 14 - restaurar northwind y consulta de verificacion*/
--comandos ejecutados en powershell:
-- docker exec my_postgres_bootcamp createdb -U myuser northwind
-- docker cp .\datasets\northwind.sql my_postgres_bootcamp:/tmp/northwind.sql
-- docker exec my_postgres_bootcamp psql -U myuser -d northwind -q -f /tmp/northwind.sql
-- docker exec my_postgres_bootcamp psql -U myuser -d northwind -c "\dt"

--consulta de verificacion
select
    (select count(*) from customers) as customers,
    (select count(*) from orders) as orders,
    (select count(*) from order_details) as order_details,
    (select count(*) from products) as products,
    (select count(*) from employees) as employees;
--resultado: customers=91 | orders=830 | order_details=2155 | products=77 | employees=9
