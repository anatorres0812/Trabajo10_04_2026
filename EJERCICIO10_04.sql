/*Crear base de datos dbGamarraMarket */
DROP DATABASE IF EXISTS dbGamarraMarket;
CREATE DATABASE dbGamarraMarket
DEFAULT CHARACTER SET utf8;

USE dbGamarraMarket;

DROP DATABASE dbGamarraMarket;

/*CREAR TABLAS*/
CREATE TABLE CLIENTE(
id int,
tipo_documento char(3),
numero_documento char(9),
nombres varchar(60),
apellidos varchar(90),
email varchar(80),
celular char(9),
fecha_nacimiento date,
activo bool,
CONSTRAINT cliente_pk PRIMARY KEY(id)
);
SHOW COLUMNS IN CLIENTE;
SHOW TABLES;

CREATE TABLE VENTA(
 id int,
 fecha_hora timestamp,
 activo bool,
 cliente_id int,
 venderdor_id int,
CONSTRAINT venta_pk PRIMARY KEY(id)
);
SHOW COLUMNS IN VENTA;
SHOW TABLES;
/*CREAR RELACION VENTA_CLIENTE*/
ALTER TABLE VENTA
	ADD CONSTRAINT VENTA_CLIENTE FOREIGN KEY (cliente_id)
    REFERENCES CLIENTE (id)
    ON UPDATE CASCADE
	ON DELETE CASCADE
;
ALTER TABLE VENTA
	ADD CONSTRAINT VENTA_VENDEDOR FOREIGN KEY (cliente_id)
    REFERENCES VENDEDOR (id)
    ON UPDATE CASCADE
	ON DELETE CASCADE
;

CREATE TABLE VENDEDOR(
id int,
tipo_documento char(3),
numero_documento char(15),
nombres varchar(60),
apellidos varchar(90),
salario decimal(8.2),
celular char(9),
email varchar(80),
activo bool,
CONSTRAINT vendedor_pk PRIMARY KEY(id)
);
SHOW COLUMNS IN VENDEDOR;
SHOW TABLES;

CREATE TABLE VENTA_DETALLE(
id int,
cantidad int,
venta_id int,
prenda_id INT,
CONSTRAINT venta_detalle_pk PRIMARY KEY(id)
);
SHOW COLUMNS IN VENTA_DETALLE;
SHOW TABLES;
ALTER TABLE VENTA_DETALLE
	ADD CONSTRAINT VENTA_DETALLE_VENTA FOREIGN KEY (cliente_id)
    REFERENCES VENTA (id)
    ON UPDATE CASCADE
	ON DELETE CASCADE
;
ALTER TABLE VENTA_DETALLE
	ADD CONSTRAINT VENTA_DETALLE_PRENDA FOREIGN KEY (cliente_id)
    REFERENCES PRENDA (id)
    ON UPDATE CASCADE
	ON DELETE CASCADE
;

CREATE TABLE PRENDA(
id int,
descripcion varchar(90),
marca varchar(60),
cantidad int,
talla varchar(10),
precio decimal(8.2),
activo bool,
CONSTRAINT prenda_pk PRIMARY KEY(id)
);
SHOW COLUMNS IN PRENDA;
SHOW TABLES;





