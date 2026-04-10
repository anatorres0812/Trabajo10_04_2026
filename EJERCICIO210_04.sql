/* Poner en uso la base de datos dbGamarraMarket */
USE dbGamarraMarket;

/* Insertar 1 registro en la tabla CLIENTE */
INSERT INTO cliente
(tipo_documento, numero_documento, nombres, apellidos, email, celular, fecha_nacimiento)
VALUES
('DNI', '77889955', 'Alberto', 'Solano Pariona', 'alberto.pariona@gmail.com', '998456323', STR_TO_DATE('10/02/1970', '%d/%m/%Y')),
('DNI', '45781233', 'Alicia', 'Garcia Campos', STR_TO_DATE('10/02/1970', '%d/%m/%Y')),
('CNE', '315487922', 'Juana', 'Avila Chumpitaz', 'juana.avila@gmail.com', '923568741', STR_TO_DATE('10/02/1970', '%d/%m/%Y'));



/* Insertar varios registros en la tabla CLIENTE */
INSERT INTO cliente
(tipo_documento, numero_documento, nombres, apellidos, email, celular, fecha_nacimiento)
VALUES
('DNI', '77889955', 'Alberto', 'Solano Pariona', 'alberto.pariona@gmail.com', '998456323', STR_TO_DATE('10/02/1970', '%d/%m/%Y')),
('CNE', '457812330', 'Alicia', 'García Campos', STR_TO_DATE('20/03/1980', '%d/%m/%Y')),
('DNI', '15487922', 'Juana', 'Ávila Chumpitaz', 'juana.avila@gmail.com', '923568741', STR_TO_DATE('06/06/1986', '%d/%m/%Y'));