
--Acá se crean los esquemas pedidos por el ejercicio para ventas, logistica y analytics
CREATE SCHEMA ventas;
CREATE SCHEMA logistica;
CREATE SCHEMA analytics;



-- Luego, se pasan a crear las tablas, para crear una tabla dentro de un esquema se tiene que poner el 
--comando CREATE TABLE, luego el nombre del esquema
--seguido por un punto y el nombre de la tabla, para luego introducir las columnas con el tipo de dato
CREATE TABLE ventas.clientes (
id_cliente INT PRIMARY KEY,
nombre VARCHAR,
fecha_registro DATE
);
CREATE TABLE logistica.envios (
id_envio INT,
destino VARCHAR,
fecha_envio DATE
);
CREATE TABLE analytics.reportes (
id_reporte INT PRIMARY KEY,
descripcion VARCHAR,
fecha_creacion DATE
);

-- Crear roles para cada área
CREATE ROLE rol_ventas;
CREATE ROLE rol_logistica;
CREATE ROLE rol_analytics;

-- Asignar permisos a los roles sobre las tablas correspondientes

GRANT SELECT, INSERT, UPDATE, DELETE ON ventas.clientes TO rol_ventas;
GRANT SELECT, INSERT, UPDATE, DELETE ON logistica.envios TO rol_logistica;
GRANT SELECT ON analytics.reportes TO rol_analytics;

