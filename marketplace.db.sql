BEGIN TRANSACTION;
CREATE TABLE IF NOT EXISTS "detalle_pedido" (
	"id"	INTEGER,
	"pedido_id"	INTEGER NOT NULL,
	"producto_id"	INTEGER NOT NULL,
	"cantidad"	INTEGER NOT NULL CHECK("cantidad" > 0),
	"precio"	INTEGER NOT NULL,
	"subtotal"	INTEGER NOT NULL,
	PRIMARY KEY("id" AUTOINCREMENT),
	FOREIGN KEY("pedido_id") REFERENCES "pedidos"("id"),
	FOREIGN KEY("producto_id") REFERENCES "productos"("id")
);
CREATE TABLE IF NOT EXISTS "movimientos" (
	"id"	INTEGER,
	"producto_id"	INTEGER NOT NULL,
	"tipo"	TEXT NOT NULL CHECK("tipo" IN ('entrada', 'salida')),
	"cantidad"	INTEGER NOT NULL CHECK("cantidad" > 0),
	"motivo"	TEXT,
	"fecha"	TEXT,
	PRIMARY KEY("id" AUTOINCREMENT),
	FOREIGN KEY("producto_id") REFERENCES "productos"("id")
);
CREATE TABLE IF NOT EXISTS "pedidos" (
	"id"	INTEGER,
	"cliente_id"	INTEGER NOT NULL,
	"direccion"	TEXT NOT NULL,
	"total"	INTEGER NOT NULL,
	"fecha"	TEXT NOT NULL,
	PRIMARY KEY("id" AUTOINCREMENT),
	FOREIGN KEY("cliente_id") REFERENCES "usuarios"("id")
);
CREATE TABLE IF NOT EXISTS "productos" (
	"id"	INTEGER,
	"campesino_id"	INTEGER NOT NULL,
	"nombre"	TEXT NOT NULL,
	"categoria"	TEXT NOT NULL,
	"unidad"	TEXT NOT NULL,
	"precio"	INTEGER NOT NULL CHECK("precio" > 0),
	"stock"	INTEGER NOT NULL DEFAULT 0 CHECK("stock" >= 0),
	PRIMARY KEY("id" AUTOINCREMENT),
	FOREIGN KEY("campesino_id") REFERENCES "usuarios"("id")
);
CREATE TABLE IF NOT EXISTS "usuarios" (
	"id"	INTEGER,
	"nombre"	TEXT NOT NULL,
	"email"	TEXT NOT NULL UNIQUE,
	"password"	TEXT NOT NULL,
	"rol"	TEXT NOT NULL CHECK("rol" IN ('admin', 'campesino', 'cliente')),
	"telefono"	TEXT,
	"municipio"	TEXT,
	PRIMARY KEY("id" AUTOINCREMENT)
);
INSERT INTO "detalle_pedido" VALUES (1,1,1,2,95000,190000);
INSERT INTO "detalle_pedido" VALUES (2,1,3,10,5200,52000);
INSERT INTO "detalle_pedido" VALUES (3,2,5,5,14500,72500);
INSERT INTO "detalle_pedido" VALUES (4,2,6,3,6800,20400);
INSERT INTO "detalle_pedido" VALUES (5,3,8,3,70000,210000);
INSERT INTO "detalle_pedido" VALUES (6,4,1,4,95000,380000);
INSERT INTO "detalle_pedido" VALUES (7,4,7,2,4500,9000);
INSERT INTO "detalle_pedido" VALUES (8,5,9,1,180000,180000);
INSERT INTO "movimientos" VALUES (1,1,'entrada',44,'Stock inicial','2026-11-15 07:00:00');
INSERT INTO "movimientos" VALUES (2,2,'entrada',4,'Stock inicial','2026-11-15 07:00:00');
INSERT INTO "movimientos" VALUES (3,3,'entrada',32,'Stock inicial','2026-11-15 07:00:00');
INSERT INTO "movimientos" VALUES (4,4,'entrada',12,'Stock inicial','2026-11-15 07:00:00');
INSERT INTO "movimientos" VALUES (5,5,'entrada',125,'Stock inicial','2026-11-16 07:00:00');
INSERT INTO "movimientos" VALUES (6,6,'entrada',88,'Stock inicial','2026-11-16 07:00:00');
INSERT INTO "movimientos" VALUES (7,7,'entrada',17,'Stock inicial','2026-11-16 07:00:00');
INSERT INTO "movimientos" VALUES (8,8,'entrada',9,'Stock inicial','2026-11-17 07:00:00');
INSERT INTO "movimientos" VALUES (9,9,'entrada',5,'Stock inicial','2026-11-17 07:00:00');
INSERT INTO "movimientos" VALUES (10,10,'entrada',10,'Stock inicial','2026-11-17 07:00:00');
INSERT INTO "movimientos" VALUES (11,1,'salida',2,'Pedido #1','2026-11-20 09:15:00');
INSERT INTO "movimientos" VALUES (12,3,'salida',10,'Pedido #1','2026-11-20 09:15:00');
INSERT INTO "movimientos" VALUES (13,5,'salida',5,'Pedido #2','2026-11-22 16:40:00');
INSERT INTO "movimientos" VALUES (14,6,'salida',3,'Pedido #2','2026-11-22 16:40:00');
INSERT INTO "movimientos" VALUES (15,4,'salida',12,'Ajuste: cubetas dañadas','2026-11-25 10:00:00');
INSERT INTO "movimientos" VALUES (16,8,'salida',3,'Pedido #3','2026-11-28 08:05:00');
INSERT INTO "movimientos" VALUES (17,1,'salida',4,'Pedido #4','2026-11-30 11:30:00');
INSERT INTO "movimientos" VALUES (18,7,'salida',2,'Pedido #4','2026-11-30 11:30:00');
INSERT INTO "movimientos" VALUES (19,9,'salida',1,'Pedido #5','2026-12-01 14:10:00');
INSERT INTO "pedidos" VALUES (1,5,'Cra. 7 # 45-20, Tunja',242000,'2026-11-20 09:15:00');
INSERT INTO "pedidos" VALUES (2,6,'Calle 19 # 9-33, Tunja',92900,'2026-11-22 16:40:00');
INSERT INTO "pedidos" VALUES (3,5,'Cra. 7 # 45-20, Tunja',210000,'2026-11-28 08:05:00');
INSERT INTO "pedidos" VALUES (4,7,'Vereda El Carmen, Samacá',389000,'2026-11-30 11:30:00');
INSERT INTO "pedidos" VALUES (5,6,'Calle 19 # 9-33, Tunja',180000,'2026-12-01 14:10:00');
INSERT INTO "productos" VALUES (1,2,'Papa pastusa','Tubérculos','bulto',95000,38);
INSERT INTO "productos" VALUES (2,2,'Papa criolla','Tubérculos','bulto',110000,4);
INSERT INTO "productos" VALUES (3,2,'Arveja verde','Hortalizas','kg',5200,22);
INSERT INTO "productos" VALUES (4,2,'Huevos campesinos','Lácteos y huevos','cubeta',16000,0);
INSERT INTO "productos" VALUES (5,4,'Café pergamino','Café','kg',14500,120);
INSERT INTO "productos" VALUES (6,4,'Aguacate Hass','Frutas','kg',6800,85);
INSERT INTO "productos" VALUES (7,4,'Mora de castilla','Frutas','kg',4500,15);
INSERT INTO "productos" VALUES (8,3,'Jornal de recolección','Servicios','jornal',70000,6);
INSERT INTO "productos" VALUES (9,3,'Transporte en camión','Servicios','viaje',180000,4);
INSERT INTO "productos" VALUES (10,3,'Arado con bueyes','Servicios','hora',60000,10);
INSERT INTO "usuarios" VALUES (1,'Administrador','admin@cosecha.co','admin123','admin','3000000000',NULL);
INSERT INTO "usuarios" VALUES (2,'Rosa Moreno','rosa@cosecha.co','campo123','campesino','3125550101','Ventaquemada');
INSERT INTO "usuarios" VALUES (3,'Jairo Castañeda','jairo@cosecha.co','campo123','campesino','3165550103','Fusagasugá');
INSERT INTO "usuarios" VALUES (4,'Ana Lucía Peña','ana@cosecha.co','campo123','campesino','3145550102','Pitalito');
INSERT INTO "usuarios" VALUES (5,'Laura Gómez','laura@correo.co','cliente123','cliente','3105550142',NULL);
INSERT INTO "usuarios" VALUES (6,'Carlos Ruiz','carlos@correo.co','cliente123','cliente','3205550187',NULL);
INSERT INTO "usuarios" VALUES (7,'Martha Díaz','martha@correo.co','cliente123','cliente','3155550109',NULL);
INSERT INTO "usuarios" VALUES (8,'Pedro Salinas','pedro@correo.co','cliente123','cliente',NULL,NULL);
COMMIT;
