DROP TABLE IF EXISTS movimientos;
DROP TABLE IF EXISTS detalle_pedido;
DROP TABLE IF EXISTS pedidos;
DROP TABLE IF EXISTS productos;
DROP TABLE IF EXISTS usuarios;

CREATE TABLE usuarios(
id		INTEGER PRIMARY KEY AUTOINCREMENT,
nombre 	TEXT NOT NULL,
email 	TEXT NOT NULL UNIQUE,
password TEXT NOT NULL,
rol TEXT NOT NULL CHECK(rol IN('admin', 'campesino', 'cliente')),
telefono TEXT,
municipio TEXT
);

CREATE TABLE productos(
id INTEGER PRIMARY KEY AUTOINCREMENT,
campesino_id INTEGER NOT NULL REFERENCES usuarios(id),
nombre TEXT NOT NULL,
categoria TEXT NOT NULL,
unidad TEXT NOT NULL,
precio INTEGER NOT NULL CHECK (precio>0),
stock INTEGER NOT NULL DEFAULT 0 CHECK (stock>=0)
);

CREATE TABLE pedidos(
id 			INTEGER PRIMARY KEY AUTOINCREMENT,
cliente_id  INTEGER NOT NULL REFERENCES usuarios(id),
direccion 	TEXT  NOT NULL,
total 		INTEGER NOT NULL,
fecha 	    TEXT NOT NULL
);

CREATE TABLE detalle_pedido(
id 			INTEGER PRIMARY KEY AUTOINCREMENT,
pedido_id 	INTEGER NOT NULL REFERENCES pedidos(id),
producto_id INTEGER NOT NULL REFERENCES productos(id),
cantidad 	INTEGER NOT NULL CHECK (cantidad>0),
precio 		INTEGER NOT NULL,
subtotal 	INTEGER NOT NULL
);

CREATE TABLE movimientos(
id 			INTEGER PRIMARY KEY AUTOINCREMENT,
producto_id INTEGER NOT NULL REFERENCES productos(id),
tipo  		TEXT NOT NULL CHECK(tipo IN('entrada' ,'salida')),
cantidad	INTEGER NOT NULL CHECK (cantidad>0),
motivo		TEXT,
fecha		TEXT
);


INSERT INTO usuarios (nombre, email, password, rol, telefono, municipio) 
VALUES
  ('Administrador',   'admin@cosecha.co', 'admin123',   'admin',     
'3000000000', NULL),
  ('Rosa Moreno',     'rosa@cosecha.co',  'campo123',   'campesino', 
'3125550101', 'Ventaquemada'),
  ('Jairo Castañeda', 'jairo@cosecha.co', 'campo123',   'campesino', 
'3165550103', 'Fusagasugá'),
  ('Ana Lucía Peña',  'ana@cosecha.co',   'campo123',   'campesino', 
'3145550102', 'Pitalito'),
  ('Laura Gómez',     'laura@correo.co',  'cliente123', 'cliente',   
'3105550142', NULL),
  ('Carlos Ruiz',     'carlos@correo.co', 'cliente123', 'cliente',   
'3205550187', NULL),
  ('Martha Díaz',     'martha@correo.co', 'cliente123', 'cliente',   
'3155550109', NULL),
  ('Pedro Salinas',   'pedro@correo.co',  'cliente123', 'cliente',   NULL,     
NULL);
INSERT INTO productos (campesino_id, nombre, categoria, unidad, precio, 
stock) VALUES
  (2, 'Papa pastusa',          'Tubérculos',       'bulto',  95000,  38),
  (2, 'Papa criolla',          'Tubérculos',       'bulto',  110000, 4),
  (2, 'Arveja verde',          'Hortalizas',       'kg',     5200,   22),
  (2, 'Huevos campesinos',     'Lácteos y huevos', 'cubeta', 16000,  0),
  (4, 'Café pergamino',        'Café',             'kg',     14500,  120),
  (4, 'Aguacate Hass',         'Frutas',           'kg',     6800,   85),
  (4, 'Mora de castilla',      'Frutas',           'kg',     4500,   15),
  (3, 'Jornal de recolección', 'Servicios',        'jornal', 70000,  6),
  (3, 'Transporte en camión',  'Servicios',        'viaje',  180000, 4),
  (3, 'Arado con bueyes',      'Servicios',        'hora',   60000,  10);
INSERT INTO pedidos (cliente_id, direccion, total, fecha) VALUES
  (5, 'Cra. 7 # 45-20, Tunja',    242000, '2026-11-20 09:15:00'),
  (6, 'Calle 19 # 9-33, Tunja',   92900,  '2026-11-22 16:40:00'),
  (5, 'Cra. 7 # 45-20, Tunja',    210000, '2026-11-28 08:05:00'),
  (7, 'Vereda El Carmen, Samacá', 389000, '2026-11-30 11:30:00'),
  (6, 'Calle 19 # 9-33, Tunja',   180000, '2026-12-01 14:10:00');
INSERT INTO detalle_pedido (pedido_id, producto_id, cantidad, precio, 
subtotal) VALUES
  (1, 1, 2,  95000,  190000),
  (1, 3, 10, 5200,   52000),
  (2, 5, 5,  14500,  72500),
  (2, 6, 3,  6800,   20400),
  (3, 8, 3,  70000,  210000),
  (4, 1, 4,  95000,  380000),
  (4, 7, 2,  4500,   9000),
  (5, 9, 1,  180000, 180000);
INSERT INTO movimientos (producto_id, tipo, cantidad, motivo, fecha) VALUES
  (1,  'entrada', 44,  'Stock inicial',           '2026-11-15 07:00:00'),
  (2,  'entrada', 4,   'Stock inicial',           '2026-11-15 07:00:00'),
  (3,  'entrada', 32,  'Stock inicial',           '2026-11-15 07:00:00'),
  (4,  'entrada', 12,  'Stock inicial',           '2026-11-15 07:00:00'),
  (5,  'entrada', 125, 'Stock inicial',           '2026-11-16 07:00:00'),
  (6,  'entrada', 88,  'Stock inicial',           '2026-11-16 07:00:00'),
  (7,  'entrada', 17,  'Stock inicial',           '2026-11-16 07:00:00'),
  (8,  'entrada', 9,   'Stock inicial',           '2026-11-17 07:00:00'),
  (9,  'entrada', 5,   'Stock inicial',           '2026-11-17 07:00:00'),
  (10, 'entrada', 10,  'Stock inicial',           '2026-11-17 07:00:00'),
  (1,  'salida',  2,   'Pedido #1',               '2026-11-20 09:15:00'),
  (3,  'salida',  10,  'Pedido #1',               '2026-11-20 09:15:00'),
  (5,  'salida',  5,   'Pedido #2',               '2026-11-22 16:40:00'),
  (6,  'salida',  3,   'Pedido #2',               '2026-11-22 16:40:00'),
  (4,  'salida',  12,  'Ajuste: cubetas dañadas', '2026-11-25 10:00:00'),
  (8,  'salida',  3,   'Pedido #3',               '2026-11-28 08:05:00'),
  (1,  'salida',  4,   'Pedido #4',               '2026-11-30 11:30:00'),
  (7,  'salida',  2,   'Pedido #4',               '2026-11-30 11:30:00'),
  (9,  'salida',  1,   'Pedido #5',               '2026-12-01 14:10:00');00