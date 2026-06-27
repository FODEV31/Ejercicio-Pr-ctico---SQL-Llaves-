-- pregunta 3
select cu.id_cuenta, cu.saldo, cl.nombre, cl.edad
from Cuentas cu
join Clientes cl on cu.id_cliente = cl.id_cliente
where cl.edad = (select max(edad) from Clientes);

--pregunta 4

select avg(cl.edad) as Promedio_edad_negativos
from Clientes cl
join Cuentas cu on cl.id_cliente = cu.id_cliente
where cu.saldo <0;

--pregunta 5

SELECT cl.nombre, COUNT(*) AS cantidad_cuentas
FROM Clientes cl
JOIN Cuentas cu ON cl.id_cliente = cu.id_cliente
GROUP BY cl.id_cliente, cl.nombre
HAVING COUNT(*) > 1;

-- Consulta 6
SELECT cl.nombre, SUM(cu.saldo) AS saldo_combinado
FROM Clientes cl
JOIN Cuentas cu ON cl.id_cliente = cu.id_cliente
GROUP BY cl.id_cliente, cl.nombre
HAVING COUNT(*) > 1;

-- pregunta 7

select cl.nombre, sum(cu.saldo) as saldo
from Clientes cl
join Cuentas cu on cl.id_cliente = cu.id_cliente
where cl.id_cliente in(
	select distinct id_cliente from Cuentas where saldo <0
)
group by cl.id_cliente, cl.nombre
--having count(*) >= 1;