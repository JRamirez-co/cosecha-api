-- CONSULTAS --
SELECT nombre, email, rol
FROM usuarios
WHERE rol <> 'campesino';
-- ¿Qué frutas se ofrecen en el sitio?--
SELECT nombre categoria
FROM productos
WHERE categoria = 'Frutas'
-- Qué productos -están agotados-
SELECT nombre, categoria, stock
FROM productos
WHERE stock = 0;
--¿Qué productos cuestan menos de 10000?'
SELECT nombre, categoria, precio
FROM productos
WHERE precio < 10000 AND categoria='Hortalizas'
--¿Qué pedidos se hicieron desde el 28 de noviembre?
SELECT *
FROM pedidos
WHERE fecha >= '2026-11-28'
--IN, BETWEEN --
SELECT nombre, precio, categoria
FROM productos
WHERE categoria IN('Frutas','Café','Servicios')
--
SELECT nom, precio, categoria, precio
FROM productos
WHERE precio BETWEEN 50000 AND 100000
--like--
SELECT nombre, precio, categoria, precio
FROM productos
WHERE nombre LIKE 'Papa%' -- %papa selecciona lo que termina con papa / papa% lo que empieza con papa / %de% lo que tenga en su mitad la palabra de--
--NULL--
SELECT *
FROM usuarios
WHERE telefono IS NULL --NULL selecciona lo que esté null, telefono, municipio entre otros--
--- ordenar por precio---
SELECT *
FROM productos 
WHERE categoria <>'Servicios' --WHERE Opcional  si quiero filtrar--
ORDER BY precio DESC --ORDER BY opcional siquiero ordenar--
LIMIT 5; --Selecciona los 5 más costosos, LIMIT es una condición-- --LIMIT opcional si quiero registrar el numero de datos que me vaya a devolver
SELECT *
FROM pedidos
ORDER BY total DESC
LIMIT 1

SELECT nombre, precio, stock, precio * stock AS valor_inventario -- * toma el precio por el stock y con AS nombramos a la columna, es un alias--
FROM productos
WHERE campesino_id=2 

--CONTAR, SUMAR, 
SELECT COUNT(*) --COUNT, Contamos cuantos registros existen en la taba productos
FROM productos;
SELECT SUM(total) AS Total_ventas -- SUM, sumamos, el ampo que quiero sumar(total)
FROM pedidos; --sumamos desde la tabla pedidos--
SELECT AVG(total) AS promedio_ventas --AVG es average/promedio
FROM pedidos
SELECT Min(precio), MAX(precio)
FROM productos
--Cuánto en total $ ha comprado Laura Gómez--
SELECT SUM(total)
FROM pedidos
WHERE cliente_id=5;

SELECT * FROM pedidos
SELECT * FROM usuarios

--Unir dos tablas JOIN--
--Productos con la información del campesino al que pertenecen--

SELECT productos.nombre, productos.categoria, usuarios.nombre
FROM productos JOIN usuarios ON usuarios.id = productos.campesino_id --Toma la tabla productos y únela con la tabla usuarios, emparejando cada producto con el usuario cuyo id sea igual al campesino_id del producto.--
WHERE  usuarios.nombre= 'Rosa Moreno';

SELECT usuarios.nombre, usuarios.rol, pedidos.total, pedidos.fecha
FROM pedidos JOIN usuarios ON usuarios.id = pedidos.cliente_id
WHERE usuarios.nombre= 'Laura Gómez';
-- Las frutas con el nombre del campesino que las vence y su municipio--
SELECT * FROM productos;
SELECT usuarios.nombre, usuarios.municipio, productos.categoria, productos.nombre
FROM usuarios JOIN productos ON usuarios.id = productos.campesino_id
WHERE productos.categoria = 'Frutas';
--Los productos de los campesinos que están en Ventaquemada--
SELECT usuarios.nombre, usuarios.municipio, productos.nombre, productos.categoria, productos.unidad, productos.precio, productos.stock
FROM usuarios JOIN productos ON usuarios.id = productos.campesino_id
WHERE usuarios.municipio = 'Ventaquemada'; 
-- != Funciona igual a <> que es diferente a, es este caso diferente a campesino-







