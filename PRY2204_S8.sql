-- inicio de script 
-- minimarket doña marta

-- drop de tablas para limpieza

DROP TABLE DETALLE_VENTA;
DROP TABLE VENTA;
DROP TABLE VENDEDOR;
DROP TABLE ADMINISTRATIVO;
DROP TABLE PRODUCTO;
DROP TABLE PROVEEDOR;
DROP TABLE EMPLEADO;
DROP TABLE COMUNA;
DROP TABLE MARCA;
DROP TABLE CATEGORIA;
DROP TABLE MEDIO_PAGO;
DROP TABLE SALUD;
DROP TABLE AFP;
DROP TABLE REGION;
DROP SEQUENCE EMPLEADO_SEQ;
DROP SEQUENCE SALUD_SEQ;

-- caso 1  creación de tablas y restricciones

CREATE TABLE REGION (
    id_region       NUMBER(4)       NOT NULL,
    nom_region      VARCHAR2(255)   NOT NULL
);
ALTER TABLE REGION ADD CONSTRAINT REGION_PK PRIMARY KEY (id_region);

CREATE TABLE AFP (
-- id inicia en 210 e incrementa en 6
    id_afp          NUMBER(5)       GENERATED ALWAYS AS IDENTITY (START WITH 210 INCREMENT BY 6) NOT NULL,
    nom_afp         VARCHAR2(255)   NOT NULL
);
ALTER TABLE AFP ADD CONSTRAINT AFP_PK PRIMARY KEY (id_afp);

CREATE TABLE SALUD (
    id_salud        NUMBER(4)       NOT NULL,
    nom_salud       VARCHAR2(40)    NOT NULL
);
ALTER TABLE SALUD ADD CONSTRAINT SALUD_PK PRIMARY KEY (id_salud);

CREATE TABLE MEDIO_PAGO (
    id_mpago        NUMBER(3)       NOT NULL,
    nombre_mpago    VARCHAR2(50)    NOT NULL
);
ALTER TABLE MEDIO_PAGO ADD CONSTRAINT MEDIO_PAGO_PK PRIMARY KEY (id_mpago);

CREATE TABLE CATEGORIA (
    id_categoria    NUMBER(3)       NOT NULL,
    nombre_categoria VARCHAR2(255)  NOT NULL
);
ALTER TABLE CATEGORIA ADD CONSTRAINT CATEGORIA_PK PRIMARY KEY (id_categoria);

CREATE TABLE MARCA (
    id_marca        NUMBER(3)       NOT NULL,
    nombre_marca    VARCHAR2(25)    NOT NULL
);
ALTER TABLE MARCA ADD CONSTRAINT MARCA_PK PRIMARY KEY (id_marca);

CREATE TABLE COMUNA (
    id_comuna       NUMBER(4)       NOT NULL,
    nom_comuna      VARCHAR2(100)   NOT NULL,
    cod_region      NUMBER(4)       NOT NULL
);
ALTER TABLE COMUNA ADD CONSTRAINT COMUNA_PK PRIMARY KEY (id_comuna);
ALTER TABLE COMUNA ADD CONSTRAINT COMUNA_FK_REGION FOREIGN KEY (cod_region) REFERENCES REGION (id_region);

CREATE TABLE EMPLEADO (
    id_empleado         NUMBER(4)       NOT NULL,
    rut_empleado        VARCHAR2(11)    NOT NULL,
    nombre_empleado     VARCHAR2(25)    NOT NULL,
    apellido_paterno    VARCHAR2(25)    NOT NULL,
    apellido_materno    VARCHAR2(25)    NOT NULL,
    fecha_contratacion  DATE            NOT NULL,
    sueldo_base         NUMBER(10)      NOT NULL,
    bono_jefatura       NUMBER(10),
    activo              CHAR(1)         NOT NULL,
    tipo_empleado       VARCHAR2(25)    NOT NULL,
    cod_empleado        NUMBER(4),      
    cod_salud           NUMBER(4),      
    cod_afp             NUMBER(5)       NOT NULL
);
ALTER TABLE EMPLEADO ADD CONSTRAINT EMPLEADO_PK PRIMARY KEY (id_empleado);
ALTER TABLE EMPLEADO ADD CONSTRAINT EMPLEADO_UN_RUT UNIQUE (rut_empleado);
ALTER TABLE EMPLEADO ADD CONSTRAINT EMPLEADO_CK_ACTIVO CHECK (activo IN ('S', 'N'));
ALTER TABLE EMPLEADO ADD CONSTRAINT EMPLEADO_FK_SALUD FOREIGN KEY (cod_salud) REFERENCES SALUD (id_salud);
ALTER TABLE EMPLEADO ADD CONSTRAINT EMPLEADO_FK_AFP FOREIGN KEY (cod_afp) REFERENCES AFP (id_afp);
ALTER TABLE EMPLEADO ADD CONSTRAINT EMPLEADO_FK_EMPLEADO FOREIGN KEY (cod_empleado) REFERENCES EMPLEADO (id_empleado);

CREATE TABLE PROVEEDOR (
    id_proveedor    NUMBER(5)       NOT NULL,
    nombre_proveedor VARCHAR2(150)  NOT NULL,
    rut_proveedor   VARCHAR2(10)    NOT NULL,
    telefono        NUMBER(10),
    email           VARCHAR2(200)   NOT NULL,
    direccion       VARCHAR2(200),
    cod_comuna      NUMBER(4)       NOT NULL
);
ALTER TABLE PROVEEDOR ADD CONSTRAINT PROVEEDOR_PK PRIMARY KEY (id_proveedor);
ALTER TABLE PROVEEDOR ADD CONSTRAINT PROVEEDOR_FK_COMUNA FOREIGN KEY (cod_comuna) REFERENCES COMUNA (id_comuna);

CREATE TABLE PRODUCTO (
    id_producto         NUMBER(10)      NOT NULL,
    nombre_producto     VARCHAR2(100)   NOT NULL,
    precio_unitario     NUMBER(10)      NOT NULL,
    origen_nacional     CHAR(1)         NOT NULL,
    stock_minimo        NUMBER(5)       NOT NULL,
    activo              CHAR(1)         NOT NULL,
    cod_marca           NUMBER(3)       NOT NULL,
    cod_categoria       NUMBER(3)       NOT NULL,
    cod_proveedor       NUMBER(5)       NOT NULL
);
ALTER TABLE PRODUCTO ADD CONSTRAINT PRODUCTO_PK PRIMARY KEY (id_producto);
ALTER TABLE PRODUCTO ADD CONSTRAINT PRODUCTO_CK_ACTIVO CHECK (activo IN ('S', 'N'));
ALTER TABLE PRODUCTO ADD CONSTRAINT PRODUCTO_CK_ORIGEN CHECK (origen_nacional IN ('S', 'N'));
ALTER TABLE PRODUCTO ADD CONSTRAINT PRODUCTO_FK_MARCA FOREIGN KEY (cod_marca) REFERENCES MARCA (id_marca);
ALTER TABLE PRODUCTO ADD CONSTRAINT PRODUCTO_FK_CATEGORIA FOREIGN KEY (cod_categoria) REFERENCES CATEGORIA (id_categoria);
ALTER TABLE PRODUCTO ADD CONSTRAINT PRODUCTO_FK_PROVEEDOR FOREIGN KEY (cod_proveedor) REFERENCES PROVEEDOR (id_proveedor);

CREATE TABLE ADMINISTRATIVO (
    id_empleado     NUMBER(4)       NOT NULL
);
ALTER TABLE ADMINISTRATIVO ADD CONSTRAINT ADMINISTRATIVO_PK PRIMARY KEY (id_empleado);
ALTER TABLE ADMINISTRATIVO ADD CONSTRAINT ADMINISTRATIVO_FK_EMPLEADO FOREIGN KEY (id_empleado) REFERENCES EMPLEADO (id_empleado);

CREATE TABLE VENDEDOR (
    id_empleado     NUMBER(4)       NOT NULL,
    comision_venta  NUMBER(5,2)     NOT NULL
);
ALTER TABLE VENDEDOR ADD CONSTRAINT VENDEDOR_PK PRIMARY KEY (id_empleado);
ALTER TABLE VENDEDOR ADD CONSTRAINT VENDEDOR_FK_EMPLEADO FOREIGN KEY (id_empleado) REFERENCES EMPLEADO (id_empleado);

CREATE TABLE VENTA (
-- id inicia en 5050 e incrementa en 3
    id_venta        NUMBER(4)       GENERATED ALWAYS AS IDENTITY (START WITH 5050 INCREMENT BY 3) NOT NULL,
    fecha_venta     DATE            NOT NULL,
    total_venta     NUMBER(10)      NOT NULL,
    cod_mpago       NUMBER(3)       NOT NULL,
    cod_empleado    NUMBER(4)       NOT NULL -- un vendedor
);
ALTER TABLE VENTA ADD CONSTRAINT VENTA_PK PRIMARY KEY (id_venta);
ALTER TABLE VENTA ADD CONSTRAINT VENTA_FK_MPAGO FOREIGN KEY (cod_mpago) REFERENCES MEDIO_PAGO (id_mpago);
ALTER TABLE VENTA ADD CONSTRAINT VENTA_FK_EMPLEADO FOREIGN KEY (cod_empleado) REFERENCES VENDEDOR (id_empleado); 

CREATE TABLE DETALLE_VENTA (
    cod_venta       NUMBER(4)       NOT NULL,
    cod_producto    NUMBER(10)      NOT NULL,
    cantidad        NUMBER(5)       NOT NULL
);
ALTER TABLE DETALLE_VENTA ADD CONSTRAINT DETALLE_VENTA_PK PRIMARY KEY (cod_venta, cod_producto);
ALTER TABLE DETALLE_VENTA ADD CONSTRAINT DETALLE_VENTA_FK_VENTA FOREIGN KEY (cod_venta) REFERENCES VENTA (id_venta);
ALTER TABLE DETALLE_VENTA ADD CONSTRAINT DETALLE_VENTA_FK_PRODUCTO FOREIGN KEY (cod_producto) REFERENCES PRODUCTO (id_producto);

-- caso 2 modificaciones, restricciones check y unique

ALTER TABLE EMPLEADO ADD CONSTRAINT EMPLEADO_CK_SUELDO_BASE CHECK (sueldo_base >= 400000);

ALTER TABLE VENDEDOR ADD CONSTRAINT VENDEDOR_CK_COMISION CHECK (comision_venta BETWEEN 0 AND 0.25);

ALTER TABLE PRODUCTO ADD CONSTRAINT PRODUCTO_CK_STOCK_MINIMO CHECK (stock_minimo >= 3);

ALTER TABLE PROVEEDOR ADD CONSTRAINT PROVEEDOR_UN_EMAIL UNIQUE (email);

ALTER TABLE MARCA ADD CONSTRAINT MARCA_UN_NOMBRE UNIQUE (nombre_marca);

ALTER TABLE DETALLE_VENTA ADD CONSTRAINT DETALLE_VENTA_CK_CANTIDAD CHECK (cantidad > 1);

-- caso 3 poblamiento del modelo con secuencias e insert

-- creación de secuencias
CREATE SEQUENCE SALUD_SEQ
START WITH 2050
INCREMENT BY 10
NOCACHE;

CREATE SEQUENCE EMPLEADO_SEQ
START WITH 750
INCREMENT BY 3
NOCACHE;

-- poblamiento de REGION 
INSERT INTO REGION (id_region, nom_region) VALUES (1, 'Región Metropolitana');
INSERT INTO REGION (id_region, nom_region) VALUES (2, 'Valparaíso');
INSERT INTO REGION (id_region, nom_region) VALUES (3, 'Biobío');
INSERT INTO REGION (id_region, nom_region) VALUES (4, 'Los Lagos');

-- poblamiento de AFP (el id_afp se genera automáticamente por el IDENTITY) 
INSERT INTO AFP (nom_afp) VALUES ('AFP Habitat');
INSERT INTO AFP (nom_afp) VALUES ('AFP Cuprum');
INSERT INTO AFP (nom_afp) VALUES ('AFP Provida');
INSERT INTO AFP (nom_afp) VALUES ('AFP PlanVital');

-- poblamiento de SALUD

INSERT INTO SALUD (id_salud, nom_salud) VALUES (SALUD_SEQ.NEXTVAL, 'Fonasa');
INSERT INTO SALUD (id_salud, nom_salud) VALUES (SALUD_SEQ.NEXTVAL, 'Isapre Colmena');
INSERT INTO SALUD (id_salud, nom_salud) VALUES (SALUD_SEQ.NEXTVAL, 'Isapre Banmédica');
INSERT INTO SALUD (id_salud, nom_salud) VALUES (SALUD_SEQ.NEXTVAL, 'Isapre Cruz Blanca');

-- Poblamiento de MEDIO_PAGO 
INSERT INTO MEDIO_PAGO (id_mpago, nombre_mpago) VALUES (11, 'Efectivo');
INSERT INTO MEDIO_PAGO (id_mpago, nombre_mpago) VALUES (12, 'Tarjeta Débito');
INSERT INTO MEDIO_PAGO (id_mpago, nombre_mpago) VALUES (13, 'Tarjeta Crédito');
INSERT INTO MEDIO_PAGO (id_mpago, nombre_mpago) VALUES (14, 'Cheque');

-- Poblamiento de EMPLEADO usando la secuencia
INSERT INTO EMPLEADO (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp)
VALUES (EMPLEADO_SEQ.NEXTVAL, '758111111-1', 'Marcela', 'González', 'Pérez', DATE '2022-03-15', 950000, 80000, 'S', 'Administrativo', NULL, 2050, 210);

INSERT INTO EMPLEADO (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp)
VALUES (EMPLEADO_SEQ.NEXTVAL, '753222222-2', 'José', 'Muñoz', 'Ramírez', DATE '2021-07-18', 900000, 75000, 'S', 'Administrativo', NULL, 2060, 216);

INSERT INTO EMPLEADO (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp)
VALUES (EMPLEADO_SEQ.NEXTVAL, '756333333-3', 'Verónica', 'Soto', 'Alarcón', DATE '2020-01-05', 880000, 70000, 'S', 'Vendedor', 750, 2060, 228);

INSERT INTO EMPLEADO (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp)
VALUES (EMPLEADO_SEQ.NEXTVAL, '759444444-4', 'Luis', 'Reyes', 'Fuentes', DATE '2023-04-01', 560000, NULL, 'S', 'Vendedor', 750, 2070, 228);

INSERT INTO EMPLEADO (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp)
VALUES (EMPLEADO_SEQ.NEXTVAL, '762555555-5', 'Claudia', 'Fernández', 'Lagos', DATE '2023-04-15', 600000, NULL, 'S', 'Vendedor', 753, 2070, 216);

INSERT INTO EMPLEADO (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp)
VALUES (EMPLEADO_SEQ.NEXTVAL, '765666666-6', 'Carlos', 'Navarro', 'Vega', DATE '2023-05-01', 610000, NULL, 'S', 'Administrativo', 753, 2060, 210);

INSERT INTO EMPLEADO (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp)
VALUES (EMPLEADO_SEQ.NEXTVAL, '768777777-7', 'Javiera', 'Pino', 'Rojas', DATE '2023-05-10', 650000, NULL, 'S', 'Administrativo', 750, 2050, 210);

INSERT INTO EMPLEADO (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp)
VALUES (EMPLEADO_SEQ.NEXTVAL, '771888888-8', 'Diego', 'Mella', 'Contreras', DATE '2023-05-12', 620000, NULL, 'S', 'Vendedor', 750, 2070, 228);

INSERT INTO EMPLEADO (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp)
VALUES (EMPLEADO_SEQ.NEXTVAL, '774999999-9', 'Fernanda', 'Salas', 'Herrera', DATE '2023-05-18', 570000, NULL, 'S', 'Vendedor', 753, 2070, 228);

INSERT INTO EMPLEADO (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp)
VALUES (EMPLEADO_SEQ.NEXTVAL, '777101010-0', 'Tomás', 'Vidal', 'Espinoza', DATE '2023-06-01', 530000, NULL, 'S', 'Vendedor', NULL, 2050, 222);

-- Poblamiento de VENDEDOR
INSERT INTO VENDEDOR (id_empleado, comision_venta) VALUES (756, 0.20); -- Verónica
INSERT INTO VENDEDOR (id_empleado, comision_venta) VALUES (759, 0.15); -- Luis
INSERT INTO VENDEDOR (id_empleado, comision_venta) VALUES (762, 0.10); -- Claudia
INSERT INTO VENDEDOR (id_empleado, comision_venta) VALUES (771, 0.25); -- Diego
INSERT INTO VENDEDOR (id_empleado, comision_venta) VALUES (774, 0.05); -- Fernanda
INSERT INTO VENDEDOR (id_empleado, comision_venta) VALUES (777, 0.12); -- Tomás

-- Poblamiento de VENTA (el id_venta se genera automáticamente por el IDENTITY) 
INSERT INTO VENTA (fecha_venta, total_venta, cod_mpago, cod_empleado)
VALUES (DATE '2023-05-12', 225990, 12, 771); -- tarjeta de débito 12

INSERT INTO VENTA (fecha_venta, total_venta, cod_mpago, cod_empleado)
VALUES (DATE '2023-10-23', 524990, 13, 777); -- tarjeta de crédito 13

INSERT INTO VENTA (fecha_venta, total_venta, cod_mpago, cod_empleado)
VALUES (DATE '2023-02-17', 466990, 11, 759);  -- efectivo 11

-- caso 4 recuperación de datos

-- simulación de sueldo total estimado
SELECT
    id_empleado AS IDENTIFICADOR,
    nombre_empleado || ' ' || apellido_paterno || ' ' || apellido_materno AS "NOMBRE COMPLETO",
    sueldo_base AS SALARIO,
    bono_jefatura AS BONIFICACION,
    (sueldo_base + bono_jefatura) AS "SALARIO SIMULADO"
FROM
    EMPLEADO
WHERE
    activo = 'S'
    AND bono_jefatura IS NOT NULL
ORDER BY
    "SALARIO SIMULADO" DESC,
    apellido_paterno DESC;
    
-- simulación de aumento salarial (sueldo entre $550.000 y $800.000)
SELECT
    nombre_empleado || ' ' || apellido_paterno || ' ' || apellido_materno AS EMPLEADO,
    sueldo_base AS SUELDO,
    (sueldo_base * 0.08) AS "POSIBLE AUMENTO",
    (sueldo_base * 1.08) AS "SUELDO SIMULADO"
FROM
    EMPLEADO
WHERE
    sueldo_base BETWEEN 550000 AND 800000
ORDER BY
    SUELDO ASC;