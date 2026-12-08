-- 1. Un correo que ya existe
INSERT INTO usuarios(nombre, email, password, rol)
VALUES ('Otra Rosa', 'rosa@cosecha.co', '123', 'cliente');
-- 2. Un rol que no existe
INSERT INTO usuarios(nombre,email, password, rol)
VALUES ('Juan', 'juan@cosecha.co', '123', 'vendedor');
-- 3. Un producto de un campesino que no existe
INSERT INTO productos(campesino_id, nombre, categoria, unidad, precio)
VALUES (99, 'Yuca', 'Tubérculos', 'kg', 3000);
--- 4. Un producto con precio cero
INSERT INTO productos(campesino_id, nombre, categoria, unidad, precio)
VALUES ( 2,'Yuca', 'Tubérculos', 'kg', 0);
-- 5. Un pedido sin fecha
INSERT INTO pedidos(cliente_id, direccion, total)
VALUES ( 5, 'Cra 7 #45-20, Tunja', 50000);