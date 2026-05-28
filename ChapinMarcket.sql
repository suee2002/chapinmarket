--------------------------------------------------------
-- Archivo creado  - miércoles-mayo-13-2026   
--------------------------------------------------------
--------------------------------------------------------
--  DDL for Sequence SEQ_CARRITO
--------------------------------------------------------

   CREATE SEQUENCE  "CHAPINMARKET"."SEQ_CARRITO"  MINVALUE 1 MAXVALUE 9999999999999999999999999999 INCREMENT BY 1 START WITH 32 NOCACHE  NOORDER  NOCYCLE  NOKEEP  NOSCALE  GLOBAL ;
--------------------------------------------------------
--  DDL for Sequence SEQ_CARRITO_ITEM
--------------------------------------------------------

   CREATE SEQUENCE  "CHAPINMARKET"."SEQ_CARRITO_ITEM"  MINVALUE 1 MAXVALUE 9999999999999999999999999999 INCREMENT BY 1 START WITH 94 NOCACHE  NOORDER  NOCYCLE  NOKEEP  NOSCALE  GLOBAL ;
--------------------------------------------------------
--  DDL for Sequence SEQ_CATEGORIA
--------------------------------------------------------

   CREATE SEQUENCE  "CHAPINMARKET"."SEQ_CATEGORIA"  MINVALUE 1 MAXVALUE 9999999999999999999999999999 INCREMENT BY 1 START WITH 117 NOCACHE  NOORDER  NOCYCLE  NOKEEP  NOSCALE  GLOBAL ;
--------------------------------------------------------
--  DDL for Sequence SEQ_DIRECCION
--------------------------------------------------------

   CREATE SEQUENCE  "CHAPINMARKET"."SEQ_DIRECCION"  MINVALUE 1 MAXVALUE 9999999999999999999999999999 INCREMENT BY 1 START WITH 1240 CACHE 20 NOORDER  NOCYCLE  NOKEEP  NOSCALE  GLOBAL ;
--------------------------------------------------------
--  DDL for Sequence SEQ_DIRECCIONES
--------------------------------------------------------

   CREATE SEQUENCE  "CHAPINMARKET"."SEQ_DIRECCIONES"  MINVALUE 1 MAXVALUE 9999999999999999999999999999 INCREMENT BY 1 START WITH 21 CACHE 20 NOORDER  NOCYCLE  NOKEEP  NOSCALE  GLOBAL ;
--------------------------------------------------------
--  DDL for Sequence SEQ_FAVORITO
--------------------------------------------------------

   CREATE SEQUENCE  "CHAPINMARKET"."SEQ_FAVORITO"  MINVALUE 1 MAXVALUE 9999999999999999999999999999 INCREMENT BY 1 START WITH 23 NOCACHE  NOORDER  NOCYCLE  NOKEEP  NOSCALE  GLOBAL ;
--------------------------------------------------------
--  DDL for Sequence SEQ_PEDIDO
--------------------------------------------------------

   CREATE SEQUENCE  "CHAPINMARKET"."SEQ_PEDIDO"  MINVALUE 1 MAXVALUE 9999999999999999999999999999 INCREMENT BY 1 START WITH 12 NOCACHE  NOORDER  NOCYCLE  NOKEEP  NOSCALE  GLOBAL ;
--------------------------------------------------------
--  DDL for Sequence SEQ_PEDIDO_ITEM
--------------------------------------------------------

   CREATE SEQUENCE  "CHAPINMARKET"."SEQ_PEDIDO_ITEM"  MINVALUE 1 MAXVALUE 9999999999999999999999999999 INCREMENT BY 1 START WITH 25 NOCACHE  NOORDER  NOCYCLE  NOKEEP  NOSCALE  GLOBAL ;
--------------------------------------------------------
--  DDL for Sequence SEQ_PRODUCTO
--------------------------------------------------------

   CREATE SEQUENCE  "CHAPINMARKET"."SEQ_PRODUCTO"  MINVALUE 1 MAXVALUE 9999999999999999999999999999 INCREMENT BY 1 START WITH 2035 NOCACHE  NOORDER  NOCYCLE  NOKEEP  NOSCALE  GLOBAL ;
--------------------------------------------------------
--  DDL for Sequence SEQ_RESENA
--------------------------------------------------------

   CREATE SEQUENCE  "CHAPINMARKET"."SEQ_RESENA"  MINVALUE 1 MAXVALUE 9999999999999999999999999999 INCREMENT BY 1 START WITH 7 NOCACHE  NOORDER  NOCYCLE  NOKEEP  NOSCALE  GLOBAL ;
--------------------------------------------------------
--  DDL for Sequence SEQ_TARJETA
--------------------------------------------------------

   CREATE SEQUENCE  "CHAPINMARKET"."SEQ_TARJETA"  MINVALUE 1 MAXVALUE 9999999999999999999999999999 INCREMENT BY 1 START WITH 201 CACHE 20 NOORDER  NOCYCLE  NOKEEP  NOSCALE  GLOBAL ;
--------------------------------------------------------
--  DDL for Sequence SEQ_TARJETAS
--------------------------------------------------------

   CREATE SEQUENCE  "CHAPINMARKET"."SEQ_TARJETAS"  MINVALUE 1 MAXVALUE 9999999999999999999999999999 INCREMENT BY 1 START WITH 21 CACHE 20 NOORDER  NOCYCLE  NOKEEP  NOSCALE  GLOBAL ;
--------------------------------------------------------
--  DDL for Sequence SEQ_TEMPORADA
--------------------------------------------------------

   CREATE SEQUENCE  "CHAPINMARKET"."SEQ_TEMPORADA"  MINVALUE 1 MAXVALUE 9999999999999999999999999999 INCREMENT BY 1 START WITH 5 NOCACHE  NOORDER  NOCYCLE  NOKEEP  NOSCALE  GLOBAL ;
--------------------------------------------------------
--  DDL for Sequence SEQ_TRANSACCION
--------------------------------------------------------

   CREATE SEQUENCE  "CHAPINMARKET"."SEQ_TRANSACCION"  MINVALUE 1 MAXVALUE 9999999999999999999999999999 INCREMENT BY 1 START WITH 9 NOCACHE  NOORDER  NOCYCLE  NOKEEP  NOSCALE  GLOBAL ;
--------------------------------------------------------
--  DDL for Sequence SEQ_USUARIO
--------------------------------------------------------

   CREATE SEQUENCE  "CHAPINMARKET"."SEQ_USUARIO"  MINVALUE 1 MAXVALUE 9999999999999999999999999999 INCREMENT BY 1 START WITH 19 NOCACHE  NOORDER  NOCYCLE  NOKEEP  NOSCALE  GLOBAL ;
--------------------------------------------------------
--  DDL for Sequence SEQ_USUARIOS
--------------------------------------------------------

   CREATE SEQUENCE  "CHAPINMARKET"."SEQ_USUARIOS"  MINVALUE 1 MAXVALUE 9999999999999999999999999999 INCREMENT BY 1 START WITH 1 NOCACHE  NOORDER  NOCYCLE  NOKEEP  NOSCALE  GLOBAL ;
--------------------------------------------------------
--  DDL for Table CALIFICACIONES
--------------------------------------------------------

  CREATE TABLE "CHAPINMARKET"."CALIFICACIONES" 
   (	"PRODUCTO_ID" NUMBER, 
	"USUARIO_ID" NUMBER, 
	"CALIFICACION" NUMBER(1,0), 
	"FECHA" DATE DEFAULT SYSDATE
   ) SEGMENT CREATION IMMEDIATE 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Table CARRITO_ITEMS
--------------------------------------------------------

  CREATE TABLE "CHAPINMARKET"."CARRITO_ITEMS" 
   (	"ID" NUMBER DEFAULT "CHAPINMARKET"."SEQ_CARRITO_ITEM"."NEXTVAL", 
	"CARRITO_ID" NUMBER, 
	"PRODUCTO_ID" NUMBER, 
	"CANTIDAD" NUMBER, 
	"SELECCIONADO" NUMBER(1,0) DEFAULT 1
   ) SEGMENT CREATION IMMEDIATE 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Table CARRITOS
--------------------------------------------------------

  CREATE TABLE "CHAPINMARKET"."CARRITOS" 
   (	"ID" NUMBER DEFAULT NULL, 
	"USUARIO_ID" NUMBER, 
	"FECHA_ULTIMA_ACTUALIZACION" DATE DEFAULT SYSDATE, 
	"SESSION_ID" VARCHAR2(100 BYTE)
   ) SEGMENT CREATION IMMEDIATE 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;

   COMMENT ON COLUMN "CHAPINMARKET"."CARRITOS"."USUARIO_ID" IS 'ID del usuario logueado (NULL para carritos anónimos)';
   COMMENT ON COLUMN "CHAPINMARKET"."CARRITOS"."SESSION_ID" IS 'ID de sesión para carritos anónimos (no logueados)';
--------------------------------------------------------
--  DDL for Table CATEGORIAS
--------------------------------------------------------

  CREATE TABLE "CHAPINMARKET"."CATEGORIAS" 
   (	"ID" NUMBER DEFAULT "CHAPINMARKET"."SEQ_CATEGORIA"."NEXTVAL", 
	"NOMBRE" VARCHAR2(100 BYTE), 
	"PADRE_ID" NUMBER, 
	"ICONO" VARCHAR2(4000 BYTE)
   ) SEGMENT CREATION IMMEDIATE 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Table DIRECCIONES
--------------------------------------------------------

  CREATE TABLE "CHAPINMARKET"."DIRECCIONES" 
   (	"ID" NUMBER, 
	"USUARIO_ID" NUMBER, 
	"ETIQUETA" VARCHAR2(50 BYTE) DEFAULT 'Casa', 
	"LINEA1" VARCHAR2(300 BYTE), 
	"LINEA2" VARCHAR2(300 BYTE), 
	"CIUDAD" VARCHAR2(100 BYTE) DEFAULT 'Ciudad de Guatemala', 
	"DEPARTAMENTO" VARCHAR2(100 BYTE) DEFAULT 'Guatemala', 
	"CODIGO_POSTAL" VARCHAR2(20 BYTE), 
	"ES_PREDETERMINADA" NUMBER(1,0) DEFAULT 0
   ) SEGMENT CREATION IMMEDIATE 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Table FAVORITOS
--------------------------------------------------------

  CREATE TABLE "CHAPINMARKET"."FAVORITOS" 
   (	"ID" NUMBER, 
	"USUARIO_ID" NUMBER, 
	"PRODUCTO_ID" NUMBER, 
	"FECHA" DATE DEFAULT SYSDATE
   ) SEGMENT CREATION IMMEDIATE 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Table PEDIDO_ITEMS
--------------------------------------------------------

  CREATE TABLE "CHAPINMARKET"."PEDIDO_ITEMS" 
   (	"ID" NUMBER DEFAULT "CHAPINMARKET"."SEQ_PEDIDO_ITEM"."NEXTVAL", 
	"PEDIDO_ID" NUMBER, 
	"PRODUCTO_ID" NUMBER, 
	"CANTIDAD" NUMBER, 
	"PRECIO_UNITARIO" NUMBER(10,2)
   ) SEGMENT CREATION IMMEDIATE 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Table PEDIDOS
--------------------------------------------------------

  CREATE TABLE "CHAPINMARKET"."PEDIDOS" 
   (	"ID" NUMBER DEFAULT "CHAPINMARKET"."SEQ_PEDIDO"."NEXTVAL", 
	"USUARIO_ID" NUMBER, 
	"FECHA" DATE DEFAULT SYSDATE, 
	"TOTAL" NUMBER(10,2), 
	"ESTADO" VARCHAR2(20 BYTE) DEFAULT 'pendiente', 
	"DIRECCION_ENVIO" VARCHAR2(1000 BYTE), 
	"NOMBRE_CONTACTO" VARCHAR2(150 BYTE), 
	"CORREO_CONTACTO" VARCHAR2(150 BYTE), 
	"TELEFONO_CONTACTO" VARCHAR2(30 BYTE), 
	"SESSION_ID" VARCHAR2(100 BYTE)
   ) SEGMENT CREATION IMMEDIATE 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Table PRODUCTO_CATEGORIAS
--------------------------------------------------------

  CREATE TABLE "CHAPINMARKET"."PRODUCTO_CATEGORIAS" 
   (	"PRODUCTO_ID" NUMBER, 
	"CATEGORIA_ID" NUMBER
   ) SEGMENT CREATION IMMEDIATE 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Table PRODUCTOS
--------------------------------------------------------

  CREATE TABLE "CHAPINMARKET"."PRODUCTOS" 
   (	"ID" NUMBER DEFAULT "CHAPINMARKET"."SEQ_PRODUCTO"."NEXTVAL", 
	"NOMBRE" VARCHAR2(200 BYTE), 
	"DESCRIPCION" VARCHAR2(1000 BYTE), 
	"PRECIO" NUMBER(10,2), 
	"STOCK" NUMBER DEFAULT 0, 
	"IMAGENES" VARCHAR2(4000 BYTE)
   ) SEGMENT CREATION IMMEDIATE 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Table PRODUCTO_TEMPORADAS
--------------------------------------------------------

  CREATE TABLE "CHAPINMARKET"."PRODUCTO_TEMPORADAS" 
   (	"PRODUCTO_ID" NUMBER, 
	"TEMPORADA_ID" NUMBER
   ) SEGMENT CREATION IMMEDIATE 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Table RESENAS
--------------------------------------------------------

  CREATE TABLE "CHAPINMARKET"."RESENAS" 
   (	"ID" NUMBER, 
	"PRODUCTO_ID" NUMBER, 
	"USUARIO_ID" NUMBER, 
	"COMENTARIO" VARCHAR2(500 BYTE), 
	"FECHA" DATE DEFAULT SYSDATE
   ) SEGMENT CREATION IMMEDIATE 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Table TARJETAS
--------------------------------------------------------

  CREATE TABLE "CHAPINMARKET"."TARJETAS" 
   (	"ID" NUMBER, 
	"USUARIO_ID" NUMBER, 
	"TITULAR" VARCHAR2(100 BYTE), 
	"NUMERO_ENMASCARADO" VARCHAR2(20 BYTE), 
	"TIPO" VARCHAR2(50 BYTE) DEFAULT 'Tarjeta', 
	"VENCIMIENTO" VARCHAR2(10 BYTE)
   ) SEGMENT CREATION IMMEDIATE 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Table TEMPORADAS
--------------------------------------------------------

  CREATE TABLE "CHAPINMARKET"."TEMPORADAS" 
   (	"ID" NUMBER DEFAULT "CHAPINMARKET"."SEQ_TEMPORADA"."NEXTVAL", 
	"NOMBRE" VARCHAR2(100 BYTE), 
	"FECHA_INICIO" DATE, 
	"FECHA_FIN" DATE, 
	"DESCRIPCION" VARCHAR2(500 BYTE)
   ) SEGMENT CREATION IMMEDIATE 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Table TRANSACCIONES
--------------------------------------------------------

  CREATE TABLE "CHAPINMARKET"."TRANSACCIONES" 
   (	"ID" NUMBER DEFAULT "CHAPINMARKET"."SEQ_TRANSACCION"."NEXTVAL", 
	"PEDIDO_ID" NUMBER, 
	"TARJETA_ID" NUMBER, 
	"MONTO" NUMBER(10,2), 
	"ESTADO" VARCHAR2(20 BYTE) DEFAULT 'aprobada', 
	"FECHA_TRANSACCION" TIMESTAMP (6) DEFAULT SYSTIMESTAMP
   ) SEGMENT CREATION IMMEDIATE 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Table USUARIOS
--------------------------------------------------------

  CREATE TABLE "CHAPINMARKET"."USUARIOS" 
   (	"ID" NUMBER DEFAULT "CHAPINMARKET"."SEQ_USUARIO"."NEXTVAL", 
	"NOMBRE" VARCHAR2(100 BYTE), 
	"CORREO" VARCHAR2(100 BYTE), 
	"CONTRASENA" VARCHAR2(255 BYTE), 
	"DIRECCION" VARCHAR2(300 BYTE), 
	"ES_ADMIN" NUMBER(1,0) DEFAULT 0, 
	"PASSWORD_HASH" VARCHAR2(255 BYTE), 
	"TELEFONO" VARCHAR2(20 BYTE)
   ) SEGMENT CREATION IMMEDIATE 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
REM INSERTING into CHAPINMARKET.CALIFICACIONES
SET DEFINE OFF;
REM INSERTING into CHAPINMARKET.CARRITO_ITEMS
SET DEFINE OFF;
Insert into CHAPINMARKET.CARRITO_ITEMS (ID,CARRITO_ID,PRODUCTO_ID,CANTIDAD,SELECCIONADO) values (91,28,2,1,0);
Insert into CHAPINMARKET.CARRITO_ITEMS (ID,CARRITO_ID,PRODUCTO_ID,CANTIDAD,SELECCIONADO) values (93,28,3,1,0);
REM INSERTING into CHAPINMARKET.CARRITOS
SET DEFINE OFF;
Insert into CHAPINMARKET.CARRITOS (ID,USUARIO_ID,FECHA_ULTIMA_ACTUALIZACION,SESSION_ID) values (27,null,to_date('07/05/26','DD/MM/RR'),'32i8216r49a1qnr1dm5v47dgga');
Insert into CHAPINMARKET.CARRITOS (ID,USUARIO_ID,FECHA_ULTIMA_ACTUALIZACION,SESSION_ID) values (29,null,to_date('12/05/26','DD/MM/RR'),'mn1qshoej4mufsumtfdqfu64r0');
Insert into CHAPINMARKET.CARRITOS (ID,USUARIO_ID,FECHA_ULTIMA_ACTUALIZACION,SESSION_ID) values (30,18,to_date('12/05/26','DD/MM/RR'),null);
Insert into CHAPINMARKET.CARRITOS (ID,USUARIO_ID,FECHA_ULTIMA_ACTUALIZACION,SESSION_ID) values (31,null,to_date('13/05/26','DD/MM/RR'),'fgrpn9728eg28sp86q8opuj1p0');
Insert into CHAPINMARKET.CARRITOS (ID,USUARIO_ID,FECHA_ULTIMA_ACTUALIZACION,SESSION_ID) values (28,17,to_date('12/05/26','DD/MM/RR'),null);
Insert into CHAPINMARKET.CARRITOS (ID,USUARIO_ID,FECHA_ULTIMA_ACTUALIZACION,SESSION_ID) values (26,null,to_date('07/05/26','DD/MM/RR'),'vrvqdkn7317ce4edm67fv5iq5q');
REM INSERTING into CHAPINMARKET.CATEGORIAS
SET DEFINE OFF;
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (52,'Accesorios para celulares',39,'https://static.vecteezy.com/system/resources/thumbnails/069/731/730/small/3d-icon-of-a-blue-smartphone-with-a-red-button-isolated-on-transparent-background-png.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (55,'Gaming',39,'https://static.vecteezy.com/system/resources/thumbnails/036/331/335/small/video-game-controller-icon-png.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (58,'Adaptadores y conectividad',39,'https://cdn-icons-png.flaticon.com/512/1086/1086656.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (61,'Cuidado capilar',40,'https://png.pngtree.com/png-vector/20221016/ourmid/pngtree-hair-treatment-png-image_6341085.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (64,'Ropa deportiva',41,'https://cdn-icons-png.flaticon.com/256/545/545485.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (66,'Ejercicio y gimnasio',41,'https://images.icon-icons.com/2055/PNG/512/gym_icon_124498.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (69,'Higiene y cuidado animal',42,'https://png.pngtree.com/png-clipart/20230913/original/pngtree-hygiene-clipart-shampoo-brushes-towels-soap-soaps-vector-icons-set-cartoon-png-image_11064618.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (73,'Herramientas manuales',44,'https://cdn-icons-png.flaticon.com/512/8463/8463653.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (75,'Construcción',44,'https://cdn-icons-png.flaticon.com/512/2827/2827348.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (77,'Herramientas de medición',44,'https://cdn-icons-png.flaticon.com/512/2174/2174376.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (79,'Herramientas automotrices',45,'https://cdn-icons-png.freepik.com/512/11809/11809845.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (80,'Limpieza automotriz',45,'https://png.pngtree.com/png-vector/20250515/ourmid/pngtree-red-car-wash-clean-service-bubble-icon-logo-design-vector-png-image_16276238.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (84,'Higiene para bebé',46,'https://cdn-icons-png.flaticon.com/512/5576/5576839.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (87,'Juguetes para bebé',46,'https://cdn-icons-png.flaticon.com/512/4574/4574337.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (89,'Decoración exterior',47,'https://png.pngtree.com/png-clipart/20250116/original/pngtree-bright-and-unique-house-icon-featuring-expressive-elements-ideal-for-concepts-png-image_20204831.pngR');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (92,'Insumos de jardinería',47,'https://www.gardenia.ec/wp-content/uploads/2025/10/Mesa-de-1.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (93,'Bisutería',48,'https://cdn.iconscout.com/icon/premium/png-256-thumb/joyeria-icon-svg-download-png-2306340.png?f=webp&w=128');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (95,'Relojes y accesorios',48,'https://png.pngtree.com/png-vector/20250326/ourmid/pngtree-3d-repair-tools-icon-isolated-on-a-background-png-image_15871633.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (100,'Sets de joyería',48,'https://cdn-icons-png.flaticon.com/512/1062/1062908.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (101,'Relojes',48,'https://static.vecteezy.com/system/resources/thumbnails/069/593/098/small/watch-one-continuous-line-art-drawing-png.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (104,'Cultura pop',49,'https://png.pngtree.com/png-clipart/20240727/original/pngtree-lovely-runner-illustration-fan-art-ryu-sunjae-im-sol-korean-drama-png-image_15647098.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (39,'Tecnología y Electrónica',null,'https://cdn-icons-png.flaticon.com/512/10730/10730553.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (40,'Belleza y Cuidado Personal',null,'https://cdn-icons-png.flaticon.com/512/3901/3901586.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (41,'Deportes y Fitness',null,'https://cdn-icons-png.flaticon.com/512/2780/2780119.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (42,'Mascotas',null,'https://cdn-icons-png.freepik.com/512/8334/8334302.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (43,'Papelería y Oficina',null,'https://cdn-icons-png.flaticon.com/512/1370/1370366.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (44,'Herramientas y Ferretería',null,'https://cdn-icons-png.flaticon.com/512/11079/11079718.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (45,'Automotriz',null,'https://cdn3d.iconscout.com/3d/premium/thumb/mantenimiento-automotriz-3d-icon-png-download-10411091.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (46,'Bebés y Maternidad',null,'https://cdn-icons-png.flaticon.com/512/6205/6205054.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (47,'Jardín y Exterior',null,'https://png.pngtree.com/png-clipart/20230522/original/pngtree-courtyard-garden-png-image_9167613.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (48,'Accesorios y Joyería',null,'https://cdn-icons-png.freepik.com/512/1655/1655738.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (49,'Películas y Entretenimiento',null,'https://cdn-icons-png.flaticon.com/512/8636/8636861.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (50,'Accesorios de Cocina',null,'https://cdn-icons-png.flaticon.com/512/5234/5234799.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (51,'Medicina',null,'https://cdn-icons-png.flaticon.com/512/883/883309.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (53,'Audio y sonido',39,'https://images.vexels.com/media/users/3/150847/isolated/preview/346d0ea91a3589f7e0c48244d7617323-icono-de-altavoz-de-audio.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (54,'Computación',39,'https://cdn-icons-png.flaticon.com/512/2345/2345362.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (56,'Redes',39,'https://cdn-icons-png.flaticon.com/512/4187/4187336.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (57,'Almacenamiento digital',39,'https://cdn-icons-png.flaticon.com/512/12287/12287178.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (59,'Hogar inteligente',39,'https://cdn-icons-png.flaticon.com/512/3967/3967118.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (60,'Cuidado facial',40,'https://cdn-icons-png.flaticon.com/512/4614/4614148.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (62,'Maquillaje',40,'https://cdn-icons-png.flaticon.com/512/6075/6075201.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (63,'Perfumería',40,'https://images.icon-icons.com/94/PNG/512/hairstyling_16818.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (65,'Accesorios deportivos',41,'https://cdn-icons-png.flaticon.com/256/5540/5540420.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (67,'Alimentos para mascotas',42,'https://cdn-icons-png.flaticon.com/512/2553/2553673.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (68,'Accesorios para mascotas',42,'https://cdn-icons-png.freepik.com/512/1581/1581618.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (70,'Útiles escolares',43,'https://cdn-icons-png.flaticon.com/512/18447/18447647.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (71,'Material de oficina',43,'https://cdn-icons-png.flaticon.com/512/5234/5234949.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (72,'Arte y dibujo',43,'https://cdn-icons-png.flaticon.com/512/1987/1987925.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (74,'Electricidad',44,'https://cdn-icons-png.flaticon.com/512/5501/5501097.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (76,'Herramientas eléctricas',44,'https://cdn-icons-png.freepik.com/512/12978/12978192.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (78,'Accesorios para vehículos',45,'https://www.tecnologiamayorista.com/cdn/shop/collections/Accesorios_Vehiculos.png?v=1727816271');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (81,'Ropa para bebé',46,'https://images.vexels.com/media/users/3/346662/isolated/preview/ab559e91c970c6c2598c2aa5c2cca165-icono-de-traje-de-bebe-rosa.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (82,'Accesorios para bebé',46,'https://cdn-icons-png.flaticon.com/512/9338/9338581.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (83,'Cuidado infantil',46,'https://cdn-icons-png.freepik.com/512/10491/10491612.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (85,'Alimentación para bebé',46,'https://cdn-icons-png.freepik.com/512/1746/1746531.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (86,'Muebles para bebé',46,'https://cdn-icons-png.flaticon.com/512/2917/2917310.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (88,'Plantas y jardinería',47,'https://cdn-icons-png.flaticon.com/512/6351/6351703.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (90,'Herramientas de jardín',47,'https://png.pngtree.com/png-clipart/20210912/original/pngtree-garden-tools-vector-illustration-png-image_6736234.jpg');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (91,'Macetas',47,'https://images.icon-icons.com/2417/PNG/512/flowerpot_gardening_icon_146746.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (94,'Joyería artesanal',48,'https://png.pngtree.com/png-vector/20220913/ourmid/pngtree-handmade-pom-pom-jewelry-rgb-color-icon-handicraft-fun-flat-vector-png-image_39188814.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (96,'Collares',48,'https://cdn-icons-png.flaticon.com/512/491/491914.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (97,'Pulseras',48,'https://cdn-icons-png.flaticon.com/512/1319/1319854.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (98,'Anillos',48,'https://cdn-icons-png.flaticon.com/512/736/736561.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (99,'Aretes',48,'https://cdn-icons-png.flaticon.com/512/4745/4745093.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (102,'Películas',49,'https://cdn-icons-png.freepik.com/512/412/412785.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (103,'Series y coleccionables',49,'https://dreamspop.com/wp-content/uploads/2026/04/logo-series-funko-dreamspop.webp');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (105,'Limpieza',50,'https://cdn-icons-png.flaticon.com/512/994/994928.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (106,'Electrodomésticos',50,'https://cdn-icons-png.flaticon.com/512/10490/10490810.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (107,'Iluminación',50,'https://cdn-icons-png.flaticon.com/512/2419/2419481.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (108,'Almacenamiento',50,'https://cdn-icons-png.flaticon.com/512/1261/1261166.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (1,'Juguetes y Juegos Tradicionales',null,'https://cdn-icons-png.flaticon.com/512/1607/1607056.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (2,'Ropa y Textiles',null,'https://cdn-icons-png.flaticon.com/512/6001/6001131.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (3,'Artesanías',null,'https://cdn-icons-png.flaticon.com/512/3697/3697962.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (4,'Alimentos y Dulces Típicos',null,'https://cdn-icons-png.flaticon.com/512/4900/4900865.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (5,'Bebidas',null,'https://cdn-icons-png.freepik.com/256/2405/2405451.png?semt=ais_white_label');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (6,'Hogar y Cocina',null,'https://cdn-icons-png.flaticon.com/512/5234/5234799.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (7,'Salud',null,'https://images.icon-icons.com/52/PNG/256/signofhealth_medical_10742.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (8,'Música y Cultura',null,'https://cdn-icons-png.flaticon.com/512/2811/2811157.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (9,'Festividades y Tradiciones',null,'https://cdn-icons-png.flaticon.com/512/3656/3656949.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (10,'Libros y Cultura',null,'https://cdn-icons-png.flaticon.com/512/10012/10012529.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (11,'Juguetes tradicionales',1,'https://cdn-icons-png.flaticon.com/512/581/581729.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (12,'Juegos de mesa populares',1,'https://cdn-icons-png.flaticon.com/512/5569/5569273.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (13,'Trajes típicos',2,'https://cdn-icons-png.freepik.com/512/8197/8197014.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (14,'Calzado tradicional',2,'https://cdn-icons-png.flaticon.com/512/146/146270.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (15,'Accesorios textiles',2,'https://cdn-icons-png.flaticon.com/512/8716/8716809.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (16,'Ropa moderna con identidad guatemalteca',2,'https://cdn-icons-png.flaticon.com/512/4568/4568387.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (17,'Cerámica y barro',3,'https://cdn-icons-png.flaticon.com/512/10507/10507146.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (18,'Madera',3,'https://cdn-icons-png.flaticon.com/512/3373/3373869.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (19,'Textiles artesanales',3,'https://cdn-icons-png.flaticon.com/512/1018/1018051.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (20,'Jade',3,'https://cdn-icons-png.freepik.com/512/3894/3894275.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (21,'Dulces tradicionales',4,'https://cdn-icons-png.flaticon.com/512/7457/7457156.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (22,'Snacks guatemaltecos',4,'https://images.vexels.com/media/users/3/229211/isolated/preview/fb5c3cbdd3da6e8a2a87a3ca2386865c-pepian-flat-de-guatemala.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (23,'Panadería tradicional',4,'https://cdn-icons-png.flaticon.com/512/992/992710.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (24,'Bebidas tradicionales',5,'https://vectorseek.com/wp-content/uploads/2023/09/Cerveza-Gallo-Logo-Vector.svg-.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (25,'Café guatemalteco',5,'https://cafettocoffee.com/wp-content/uploads/2025/10/grano-cafe-icon.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (26,'Bebidas comerciales guatemaltecas',5,'https://cdn-icons-png.freepik.com/512/5721/5721739.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (27,'Cocina tradicional',6,'https://cdn-icons-png.flaticon.com/512/3696/3696354.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (28,'Utensilios del hogar',6,'https://cdn-icons-png.flaticon.com/512/1866/1866295.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (29,'Decoración',6,'https://cdn-icons-png.flaticon.com/512/1198/1198316.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (30,'Pomadas y medicina popular',7,'https://cdn-icons-png.flaticon.com/512/4039/4039240.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (31,'Productos naturales específicos',7,'https://cdn-icons-png.freepik.com/512/1015/1015318.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (32,'Instrumentos tradicionales',8,'https://images.freeimages.com/image/previews/33d/vibrant-maracas-music-icon-5707848.png?w=500');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (33,'Música',8,'https://cdn-icons-png.freepik.com/512/5662/5662059.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (34,'Barriletes',9,'https://cdn-icons-png.flaticon.com/512/2228/2228452.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (35,'Semana Santa',9,'https://images.icon-icons.com/590/PNG/512/Cross_icon-icons.com_55387.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (36,'Navidad',9,'https://cdn-icons-png.flaticon.com/512/3791/3791972.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (37,'Libros',10,'https://cdn-icons-png.flaticon.com/512/3429/3429149.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (38,'Idiomas mayas',10,'https://cdn-icons-png.flaticon.com/512/2483/2483851.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (109,'Baño',50,'https://png.pngtree.com/png-clipart/20250109/original/pngtree-toilets-simple-illustration-vector-png-image_18974097.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (110,'Climatización',50,'https://cdn-icons-png.flaticon.com/512/5133/5133325.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (111,'Control de plagas',50,'https://cdn-icons-png.flaticon.com/512/5262/5262537.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (112,'Descanso',50,'https://controldeplagaslevante.com/wp-content/uploads/2024/08/control-de-plagas-levante-favicon.webp');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (113,'Medicamentos de venta libre',51,'https://fumigatu.com/wp-content/uploads/2022/11/Pagina-Fumigacion-industrias-fabricas-y-bodegas-16-1.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (114,'Vitaminas y suplementos',51,'https://tecnocultivo.es/c/28-0_thumb/hormonas-y-estimuladores.jpg');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (115,'Aceites naturales y esenciales',51,'https://cdn-icons-png.flaticon.com/512/2535/2535224.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (116,'Cuidado y tratamiento tópico',51,'https://senshi.mx/wp-content/uploads/2019/10/senshi-rostro-radiante-flacidez-iconos2-min.png');
Insert into CHAPINMARKET.CATEGORIAS (ID,NOMBRE,PADRE_ID,ICONO) values (117,'MrBeast',null,'https://upload.wikimedia.org/wikipedia/en/thumb/1/1f/MrBeast_logo.svg/1200px-MrBeast_logo.svg.png');
REM INSERTING into CHAPINMARKET.DIRECCIONES
SET DEFINE OFF;
Insert into CHAPINMARKET.DIRECCIONES (ID,USUARIO_ID,ETIQUETA,LINEA1,LINEA2,CIUDAD,DEPARTAMENTO,CODIGO_POSTAL,ES_PREDETERMINADA) values (1200,17,'Casa','Chimaltenango, Guatemala',null,'Ciudad de Guatemala','Guatemala',null,1);
Insert into CHAPINMARKET.DIRECCIONES (ID,USUARIO_ID,ETIQUETA,LINEA1,LINEA2,CIUDAD,DEPARTAMENTO,CODIGO_POSTAL,ES_PREDETERMINADA) values (1220,18,'Casa','Zona 1, Guatemala',null,'Ciudad de Guatemala','Guatemala',null,1);
REM INSERTING into CHAPINMARKET.FAVORITOS
SET DEFINE OFF;
REM INSERTING into CHAPINMARKET.PEDIDO_ITEMS
SET DEFINE OFF;
Insert into CHAPINMARKET.PEDIDO_ITEMS (ID,PEDIDO_ID,PRODUCTO_ID,CANTIDAD,PRECIO_UNITARIO) values (22,10,8,1,40);
Insert into CHAPINMARKET.PEDIDO_ITEMS (ID,PEDIDO_ID,PRODUCTO_ID,CANTIDAD,PRECIO_UNITARIO) values (23,10,6,1,25);
Insert into CHAPINMARKET.PEDIDO_ITEMS (ID,PEDIDO_ID,PRODUCTO_ID,CANTIDAD,PRECIO_UNITARIO) values (24,11,8,1,40);
REM INSERTING into CHAPINMARKET.PEDIDOS
SET DEFINE OFF;
Insert into CHAPINMARKET.PEDIDOS (ID,USUARIO_ID,FECHA,TOTAL,ESTADO,DIRECCION_ENVIO,NOMBRE_CONTACTO,CORREO_CONTACTO,TELEFONO_CONTACTO,SESSION_ID) values (10,17,to_date('07/05/26','DD/MM/RR'),90,'pendiente','Chimaltenango, Guatemala, Ciudad de Guatemala, Guatemala','Walter Josué Ruiz Gálvez','wruizg1@miumg.edu.gt',null,null);
Insert into CHAPINMARKET.PEDIDOS (ID,USUARIO_ID,FECHA,TOTAL,ESTADO,DIRECCION_ENVIO,NOMBRE_CONTACTO,CORREO_CONTACTO,TELEFONO_CONTACTO,SESSION_ID) values (11,17,to_date('12/05/26','DD/MM/RR'),65,'pendiente','Chimaltenango, Guatemala, Ciudad de Guatemala, Guatemala','Walter Josué Ruiz Gálvez','wruizg1@miumg.edu.gt',null,null);
REM INSERTING into CHAPINMARKET.PRODUCTO_CATEGORIAS
SET DEFINE OFF;
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1716,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1717,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1718,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1719,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1720,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1721,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1722,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1723,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1724,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1725,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1726,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1727,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1728,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1729,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1730,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1731,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1732,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1733,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1734,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1735,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1736,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1737,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1738,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1739,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1740,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1741,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1742,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1743,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1744,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1745,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1746,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1747,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1748,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1749,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1750,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1751,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1752,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1753,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1754,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1755,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1756,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1757,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1758,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1759,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1760,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1761,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1762,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1763,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1764,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1765,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1766,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1767,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1768,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1769,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1770,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1771,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1772,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1773,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1774,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1775,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1776,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1777,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1778,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1779,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (219,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (220,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (221,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (222,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (223,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (224,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (225,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (226,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (227,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (228,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (229,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (230,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (231,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (232,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (233,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (419,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (479,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (480,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (481,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (482,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (483,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (484,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (485,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (486,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (487,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (488,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (489,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (490,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (491,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (492,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (493,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (494,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (495,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (496,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (497,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (498,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (499,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (500,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (501,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (502,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (503,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (504,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (505,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (506,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (507,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (508,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (509,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (510,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (511,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (512,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (513,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (514,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (515,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (516,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (517,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (518,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (519,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (520,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (521,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (522,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (523,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (524,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (525,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (526,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (527,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (528,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (529,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (530,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (531,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (532,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (533,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (534,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (535,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (536,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (537,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (538,9);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1855,4);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1856,4);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1858,4);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1859,4);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1860,4);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1862,4);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1863,4);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1864,4);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1865,4);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1866,4);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1867,4);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1868,4);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1869,4);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1870,4);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1871,4);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1872,4);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1873,4);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1874,4);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1875,4);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1876,4);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1877,4);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1878,4);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1879,4);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1880,4);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1881,4);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (56,5);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (57,5);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (58,5);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (59,5);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (60,5);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (61,5);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (62,5);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (63,5);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (64,5);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (65,5);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (66,5);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (67,5);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (25,6);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (26,6);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (68,6);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (69,6);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (70,6);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (72,6);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (73,6);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1518,7);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (85,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (88,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (89,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (102,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (105,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (292,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (359,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (360,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (361,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (362,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (363,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (364,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (365,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (366,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (367,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (368,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (369,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (372,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (373,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (374,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (375,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (376,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (377,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (378,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (459,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (460,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (461,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (462,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (463,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (474,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (475,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (476,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (477,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (478,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (501,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (567,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1112,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1113,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1114,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1156,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1160,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (107,20);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (108,20);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (111,20);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (126,20);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (127,20);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (128,20);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (112,16);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (113,16);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (114,13);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (115,13);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (116,13);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (117,14);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (118,17);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (119,17);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (120,17);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (121,18);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (122,18);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (123,19);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (124,19);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (125,19);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (129,21);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (130,21);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (131,21);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (132,21);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (133,21);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (134,21);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (135,23);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (136,21);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (137,21);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (138,21);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (139,22);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (329,22);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (330,22);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (331,22);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (332,22);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (333,22);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (334,22);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (335,22);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (336,22);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (337,22);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (338,22);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (354,90);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (581,52);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1179,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1180,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1181,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1182,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1183,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1184,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1185,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1186,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1187,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1188,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1189,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1190,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1191,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1192,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1194,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1195,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1196,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1197,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1198,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1199,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1200,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1215,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1216,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1217,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1218,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1219,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1220,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1221,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1222,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1223,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1224,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1225,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1226,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1227,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1228,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1229,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1230,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1231,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1232,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1233,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1234,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1235,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1236,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1237,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1242,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1243,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1244,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1245,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1246,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1247,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1248,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1249,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1250,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1251,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1252,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1253,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1254,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1256,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1257,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1258,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1259,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1260,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1261,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1262,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1263,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1264,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1265,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1266,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1267,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1268,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1269,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1270,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1271,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1272,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1277,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1279,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1280,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1281,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1282,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1283,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1284,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1285,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1286,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1287,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1288,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1289,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1290,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1293,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1294,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1295,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1296,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1297,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1298,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1299,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1300,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1301,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1302,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1303,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1304,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1305,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1306,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1307,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1308,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1309,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1310,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1312,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1313,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1314,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1315,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1316,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1317,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1318,53);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1319,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1320,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1321,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1322,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1323,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1324,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1325,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1326,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1327,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1328,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1329,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1330,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1331,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1332,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1333,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1334,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1335,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1336,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1337,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1338,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1339,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1340,73);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1341,73);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1342,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1343,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1344,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1345,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1346,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1347,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1348,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1349,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1350,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1351,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1353,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1354,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1355,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1356,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1357,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1358,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1359,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1360,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1361,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1362,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1363,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1364,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1365,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1366,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1367,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1368,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1369,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1370,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1371,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1372,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1373,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1374,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1375,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1376,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1377,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1378,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1539,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1549,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1550,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1551,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1552,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1553,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1554,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1555,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1556,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1557,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1579,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1584,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1587,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1588,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1589,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1590,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1591,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1592,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1593,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1594,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1595,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1596,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1597,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1598,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1599,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1600,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1601,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1602,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1603,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1604,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1605,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1606,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1609,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1610,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1611,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1618,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1619,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1620,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1621,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1622,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1624,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1625,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1626,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1627,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1628,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1629,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1540,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1541,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1542,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1543,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1544,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1545,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1546,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1547,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1548,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1558,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1559,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1560,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1561,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1562,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1563,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1564,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1565,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1566,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1567,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1568,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1569,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1570,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1571,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1572,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1573,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1574,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1575,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1576,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1577,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1578,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1580,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1581,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1582,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1583,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1585,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1586,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1607,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1608,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1612,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1613,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1614,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1615,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1616,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1617,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1630,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1631,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1632,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1633,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1634,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1635,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1636,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1658,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1659,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1660,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1661,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1662,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1663,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1664,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1665,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1780,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1781,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1782,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1783,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1784,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1785,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1786,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1787,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1788,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1789,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1790,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1791,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1792,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1793,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1794,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1795,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1796,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1797,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1798,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1799,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1800,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1801,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1802,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1803,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1804,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1805,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1806,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1807,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1808,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1809,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1810,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1811,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1812,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1813,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1814,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1815,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1816,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1817,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1818,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1819,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1820,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1821,114);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1822,114);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1823,116);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1824,116);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1825,116);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1826,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1827,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1828,116);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1829,116);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1830,115);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1840,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1841,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1842,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1843,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1844,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1845,63);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1846,63);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1847,63);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1848,63);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1849,63);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1850,29);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1851,29);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1852,29);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1853,29);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1854,29);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1882,29);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1883,29);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1884,29);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1885,29);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1886,29);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1887,27);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1888,27);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1889,27);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1891,27);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1892,27);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1893,27);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1894,27);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1896,27);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1897,27);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1898,27);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1899,27);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1900,27);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1901,27);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1902,27);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1903,27);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1904,27);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1906,27);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1907,27);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1908,27);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1909,27);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1910,27);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1911,27);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1912,27);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1913,27);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1914,27);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1915,27);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1916,27);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1890,106);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1895,106);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1905,106);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1917,54);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1918,54);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1919,54);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1920,54);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1921,54);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1922,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1923,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1924,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1925,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1926,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1927,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1928,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1929,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1930,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1931,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1932,101);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1933,101);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1934,101);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1935,101);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1936,101);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1937,101);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1938,53);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1939,52);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1940,53);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1941,52);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1942,53);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1943,52);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1944,52);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1945,52);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1946,53);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1947,52);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1948,52);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1949,52);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1950,52);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1951,52);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1952,45);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1953,45);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1954,45);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1955,45);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1956,45);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1957,60);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1958,60);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1959,60);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1960,52);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1961,52);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1962,52);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1963,52);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1964,52);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1965,52);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1966,52);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1967,52);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1968,52);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1969,52);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1970,52);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1971,52);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1972,52);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1973,52);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1974,52);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1975,52);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1976,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1977,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1978,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1979,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1980,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1981,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1982,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1983,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1984,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1985,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1986,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1987,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1988,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1989,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1990,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1991,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1992,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1993,93);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1994,93);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1995,93);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1996,93);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1997,93);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1998,54);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1999,54);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2000,54);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2001,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2002,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2003,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2004,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2005,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2006,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2007,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2008,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2009,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2010,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2011,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2012,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2013,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2014,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2015,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2016,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2017,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2018,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2019,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2020,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2021,99);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2022,99);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2023,99);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2024,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2025,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2026,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2027,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2028,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2029,101);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2030,101);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2031,101);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2032,101);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2033,101);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2034,101);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2035,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2036,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2037,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2042,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2043,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2044,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2045,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2046,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2047,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2051,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2052,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2053,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2055,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2056,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2057,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2059,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2061,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2062,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2064,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2065,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2067,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2068,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2070,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2071,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2073,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2074,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2076,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2077,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2079,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2080,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2082,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2083,1);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2038,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2039,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2040,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2041,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2048,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2049,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2050,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2054,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2058,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2060,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2063,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2066,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2069,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2072,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2075,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2078,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2081,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2084,4);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2085,4);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2086,4);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2087,4);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2088,4);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2089,4);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2090,4);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2091,4);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2092,4);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2093,4);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2094,4);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2095,4);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2096,4);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2097,4);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2098,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2099,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2100,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2084,117);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2085,117);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2086,117);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2087,117);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2088,117);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2089,117);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2090,117);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2091,117);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2092,117);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2093,117);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2094,117);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2095,117);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2096,117);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2097,117);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2098,117);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2099,117);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2100,117);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2101,54);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2101,55);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1,11);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (2,11);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (3,11);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (4,11);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (5,11);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (6,11);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (7,12);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (8,12);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (9,12);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (10,13);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (11,13);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (12,13);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (13,13);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (14,13);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (15,14);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (16,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (17,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (18,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (19,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (22,16);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (23,16);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (24,17);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (27,18);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (28,18);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (30,19);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (31,19);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (32,19);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (21,20);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (33,20);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (34,20);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (35,20);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (36,21);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (37,21);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (38,21);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (39,21);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (40,21);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (41,21);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (42,21);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (43,21);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (44,21);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (45,21);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (46,22);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (47,22);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (48,22);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (49,22);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (50,22);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (51,23);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (52,23);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (53,23);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (54,23);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (55,23);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (56,24);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (57,24);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (58,24);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (59,24);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (60,24);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (61,25);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (62,25);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (63,25);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (64,26);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (65,26);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (66,26);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (67,26);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (25,27);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (26,27);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (68,27);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (69,27);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (70,27);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (71,27);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (72,27);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (73,27);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (71,28);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (420,29);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (426,29);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (429,29);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (444,29);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (452,29);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (455,29);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (499,29);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (510,29);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (512,29);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (514,29);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (518,29);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (539,29);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (542,29);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (545,29);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (546,29);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (547,29);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (691,29);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (698,29);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (723,29);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (724,29);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (725,29);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (762,29);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (763,29);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (764,29);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (765,29);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1623,29);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (77,30);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1311,30);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (78,31);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (533,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (536,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (537,32);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1530,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1531,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1532,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1533,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1534,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1535,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1536,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1537,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1538,33);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (74,34);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (540,35);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (541,35);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (542,35);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (543,35);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (544,35);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (545,35);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (546,35);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (547,35);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (548,35);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (194,36);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (195,36);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (196,36);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (197,36);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (198,36);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (199,36);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (200,36);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (201,36);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (202,36);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (203,36);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (204,36);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (205,36);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (206,36);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (207,36);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (208,36);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (209,36);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (210,36);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (211,36);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (212,36);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (213,36);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (214,36);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (215,36);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (216,36);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (217,36);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (218,36);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (75,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (76,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (427,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (456,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (469,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (511,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (517,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1379,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1380,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1381,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1382,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1383,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1384,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1385,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1386,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1387,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1388,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1389,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1390,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1391,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1392,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1393,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1394,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1395,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1396,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1397,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1398,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1399,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1400,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1401,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1402,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1403,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1404,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1405,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1406,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1407,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1408,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1409,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1410,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1411,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1412,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1413,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1414,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1415,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1416,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1417,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1418,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1419,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1420,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1421,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1422,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1423,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1424,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1425,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1426,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1427,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1428,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1429,37);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (289,39);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (298,39);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (616,39);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (621,39);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (380,52);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (386,52);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (390,52);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (391,52);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (396,52);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (295,53);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (297,53);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (395,53);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (451,53);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (458,53);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (584,53);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (592,53);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (606,53);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (607,53);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (613,53);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (624,53);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (628,53);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (296,54);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (387,54);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (468,54);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (582,54);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (583,54);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (586,54);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (590,54);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (591,54);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (602,54);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (614,54);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (615,54);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (291,55);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (294,55);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (467,55);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (600,55);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (601,55);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (625,55);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (626,55);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (596,56);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (597,56);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (587,57);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (588,57);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (589,57);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (595,58);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (603,58);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (604,58);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (290,59);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (608,59);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (609,59);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (610,59);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (611,59);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (393,40);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (425,40);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1128,40);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (447,60);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (973,60);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (975,60);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (903,60);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (904,60);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (905,60);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (906,60);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (907,60);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (908,60);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (909,60);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (910,60);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (921,60);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (923,60);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (925,60);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (947,60);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (953,60);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (954,60);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (955,60);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (956,60);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (957,60);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (958,60);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (959,60);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (960,60);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1129,60);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1130,60);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (564,60);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (433,61);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (434,61);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (432,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (486,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (522,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (879,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (880,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (881,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (882,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (883,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (884,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (885,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (886,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (887,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (888,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (889,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (890,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (891,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (892,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (893,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (894,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (895,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (896,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (897,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (898,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (899,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (900,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (901,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (902,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (911,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (912,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (913,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (914,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (915,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (916,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (917,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (918,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (919,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (920,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (922,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (924,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (926,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (927,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (928,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (929,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (930,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (931,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (932,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (933,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (934,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (935,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (936,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (937,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (938,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (939,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (940,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (941,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (942,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (943,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (944,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (945,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (946,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (948,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (949,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (950,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (951,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (952,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (961,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (962,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (963,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (964,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (965,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (966,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (967,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (968,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (969,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (970,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (971,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (972,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (974,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (976,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (977,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (978,62);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (100,63);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (160,63);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (161,63);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (162,63);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (163,63);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (164,63);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (165,63);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (166,63);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (167,63);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (168,63);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (169,63);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (171,63);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (172,63);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (173,63);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (174,63);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (175,63);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (176,63);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (177,63);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (178,63);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (179,63);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (180,63);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (181,63);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (182,63);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (183,63);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (184,63);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (185,63);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (186,63);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (187,63);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (188,63);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (189,63);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (190,63);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (191,63);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (192,63);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (193,63);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (423,63);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (442,63);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (507,63);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (508,63);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (238,64);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (246,64);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (247,64);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (263,64);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (266,64);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (273,64);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (80,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (82,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (99,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (104,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (371,65);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (399,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (400,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (401,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (402,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (405,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (406,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (407,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (408,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (409,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (410,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (412,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (413,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (414,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (415,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (416,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (417,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (418,66);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1857,67);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1861,67);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (274,68);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (275,68);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (276,68);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (277,68);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (278,68);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (279,68);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (280,68);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (281,68);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (282,68);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (283,68);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (284,68);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (285,68);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (286,68);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (287,68);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (288,68);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (470,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (471,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (472,72);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (979,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (980,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (981,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (982,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (984,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (985,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (986,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (988,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (989,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (990,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (991,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (992,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (993,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (994,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (995,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (996,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (997,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (998,71);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (999,71);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1000,71);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1001,71);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1021,71);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1022,71);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1023,71);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1024,71);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1025,71);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1046,71);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1047,71);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1048,71);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1049,71);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1050,71);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1064,71);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1071,71);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1072,71);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1073,71);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1074,71);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (983,72);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (987,72);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1002,72);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1003,72);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1004,72);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1011,72);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1012,72);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1013,72);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1014,72);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1015,72);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1016,72);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1017,72);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1036,72);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1051,72);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1052,72);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1053,72);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1054,72);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1056,72);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1059,72);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1060,72);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1061,72);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1062,72);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1063,72);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1005,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1006,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1007,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1008,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1009,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1010,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1018,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1019,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1020,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1026,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1027,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1028,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1029,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1030,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1031,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1032,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1033,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1035,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1037,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1038,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1039,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1040,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1041,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1055,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1057,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1058,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1065,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1066,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1067,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1068,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1069,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1070,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1075,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1076,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1077,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1078,70);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (299,73);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (300,73);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (301,73);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (302,73);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (303,73);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (304,73);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (308,73);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (309,73);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (310,73);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (311,73);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (316,73);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (318,73);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (319,73);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (320,73);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (323,73);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (325,73);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (326,73);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (327,73);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (328,73);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (315,74);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (693,74);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (694,74);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (728,74);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (305,76);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (312,76);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (313,76);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (314,76);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (321,76);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (322,76);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (324,76);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (454,76);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (306,77);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (307,77);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (317,77);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (627,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1149,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1150,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1151,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1152,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1153,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1154,78);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1201,80);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1202,80);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1203,80);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1204,80);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1205,80);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1206,80);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1207,80);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1208,80);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1209,80);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1210,80);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1212,80);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1213,80);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1214,80);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1238,79);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1239,79);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1241,79);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1273,79);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1274,79);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1275,79);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1276,79);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1278,79);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (645,81);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (646,81);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (647,81);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (648,81);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (639,82);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (642,82);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (643,82);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (644,82);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (649,82);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (650,82);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (656,82);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (662,82);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (664,83);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (665,83);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (666,83);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (667,83);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (668,83);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (669,83);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (670,83);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (629,84);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (630,84);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (631,84);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (632,84);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (633,84);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (634,84);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (635,84);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (636,84);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (637,85);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (638,85);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (640,85);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (641,85);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (671,85);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (672,85);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (673,85);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (674,85);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (675,85);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (676,85);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (677,85);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (678,85);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (651,86);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (652,86);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (659,86);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (660,86);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (661,86);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (663,86);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (653,87);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (654,87);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (655,87);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (657,87);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (658,87);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (346,88);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (428,88);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (490,89);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1079,89);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1080,89);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1085,89);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1086,89);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1087,89);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1135,89);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1136,89);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1155,89);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1161,89);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1169,89);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1171,89);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1178,89);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (339,90);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (340,90);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (341,90);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (342,90);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (343,90);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (344,90);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (348,90);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (349,90);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (350,90);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (351,90);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (358,90);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1111,90);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (345,91);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (353,91);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (347,92);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (352,92);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (355,92);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (356,92);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (357,92);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (379,93);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (382,93);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (383,93);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (388,93);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (389,93);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (392,93);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (394,93);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (430,93);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (448,93);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (544,93);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (561,93);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1099,93);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1145,93);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1166,93);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (788,94);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (815,94);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (381,95);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (86,96);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (421,96);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (503,96);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (779,96);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (780,96);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (787,96);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (793,96);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (797,96);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (798,96);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (801,96);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (805,96);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (808,96);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (810,96);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (813,96);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (818,96);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (822,96);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (824,96);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (828,96);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (829,96);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (833,96);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (834,96);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (838,96);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (842,96);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (846,96);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (850,96);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (854,96);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (858,96);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (862,96);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (866,96);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (870,96);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (874,96);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (878,96);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (20,97);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (110,97);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (504,97);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (781,97);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (782,97);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (792,97);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (795,97);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (800,97);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (806,97);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (809,97);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (814,97);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (819,97);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (823,97);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (827,97);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (830,97);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (835,97);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (839,97);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (843,97);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (847,97);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (851,97);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (855,97);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (859,97);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (863,97);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (867,97);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (871,97);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (875,97);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (513,98);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (783,98);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (784,98);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (796,98);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (802,98);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (803,98);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (811,98);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (816,98);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (820,98);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (825,98);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (831,98);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (836,98);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (840,98);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (844,98);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (848,98);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (852,98);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (856,98);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (860,98);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (864,98);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (868,98);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (872,98);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (876,98);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (785,99);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (786,99);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (794,99);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (799,99);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (807,99);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (812,99);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (817,99);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (821,99);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (826,99);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (832,99);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (837,99);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (841,99);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (845,99);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (849,99);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (853,99);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (857,99);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (861,99);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (865,99);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (869,99);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (873,99);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (877,99);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (789,100);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (804,100);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (91,101);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (293,101);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (431,101);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (440,101);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (585,101);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (605,101);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (612,101);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (620,101);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (790,101);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (791,101);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1164,101);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1165,101);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1291,101);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1292,101);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1352,101);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (170,103);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (370,103);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (679,105);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (680,105);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (681,105);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (682,105);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (683,105);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (684,105);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (685,105);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (686,105);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (687,105);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (688,105);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (689,105);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (690,105);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (718,105);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (719,105);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (754,105);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (755,105);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (756,105);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (757,105);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (771,105);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (772,105);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (773,105);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (774,105);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (775,105);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (776,105);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (777,105);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (778,105);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (708,106);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (709,106);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (710,106);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (711,106);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (713,106);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (744,106);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (745,106);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (746,106);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (747,106);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1083,106);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1084,106);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1120,106);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1121,106);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (598,107);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (619,107);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (692,107);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (726,107);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (727,107);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1088,107);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1144,107);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (452,108);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (565,108);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (714,108);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (715,108);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (716,108);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (717,108);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (731,108);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (741,108);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (742,108);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (743,108);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (758,108);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (759,108);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (760,108);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (761,108);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1082,108);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1092,108);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1107,108);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1108,108);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1118,108);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1119,108);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1167,108);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1175,108);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1176,108);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (720,109);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (721,109);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (722,109);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (556,110);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (599,110);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (712,110);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (748,110);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (749,110);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (750,110);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (751,110);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (752,110);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (753,110);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1081,110);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1109,110);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1110,110);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1125,110);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (768,111);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (769,111);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (770,111);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1089,111);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (455,112);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (555,112);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (578,112);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (695,112);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (696,112);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (697,112);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (766,112);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (767,112);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1134,112);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1137,112);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1138,112);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1255,112);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1148,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1193,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1440,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1441,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1442,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1443,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1444,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1460,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1461,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1462,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1463,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1464,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1465,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1466,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1467,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1468,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1469,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1470,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1471,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1472,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1473,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1474,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1475,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1476,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1477,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1478,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1479,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1480,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1481,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1482,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1483,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1484,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1485,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1503,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1504,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1505,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1506,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1507,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1508,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1509,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1510,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1511,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1519,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1520,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1522,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1524,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1525,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1526,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1528,113);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1430,114);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1431,114);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1445,114);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1446,114);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1447,114);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1448,114);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1449,114);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1450,114);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1451,114);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1452,114);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1453,114);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1454,114);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1455,114);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1456,114);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1457,114);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1458,114);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1459,114);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1489,114);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1490,114);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1491,114);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1492,114);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1493,114);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1494,114);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1495,114);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1439,115);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1496,115);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1497,115);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1498,115);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1499,115);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1500,115);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1432,116);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1433,116);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1434,116);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1437,116);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1438,116);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1486,116);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1487,116);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1488,116);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1501,116);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1502,116);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1512,116);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1513,116);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1514,116);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1515,116);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1516,116);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1517,116);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1521,116);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1523,116);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1527,116);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1529,116);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (79,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (84,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (87,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (90,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (93,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (94,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (95,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (96,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (101,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (103,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (234,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (235,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (236,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (237,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (239,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (240,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (241,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (243,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (244,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (245,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (248,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (249,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (250,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (251,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (252,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (253,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (254,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (255,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (256,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (257,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (258,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (259,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (262,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (264,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (265,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (267,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (268,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (269,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (272,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (435,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (436,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (445,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (446,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (457,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (549,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (550,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (554,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (557,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (558,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (559,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (560,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (563,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (568,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (569,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (570,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (571,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (573,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (574,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (575,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (140,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (141,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (142,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (143,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (144,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (145,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (146,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (147,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (148,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (149,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (150,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (151,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (152,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (153,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (154,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (155,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (156,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (157,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (158,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (159,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (473,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (487,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (488,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (497,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (519,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (525,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (526,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (543,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1104,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1105,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1126,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1174,2);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (92,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (98,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (106,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (109,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (242,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (260,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (261,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (270,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (271,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (384,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (385,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (397,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (398,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (415,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (424,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (441,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (449,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (450,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (548,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (551,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (552,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (553,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (562,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (566,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (572,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (576,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1090,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1097,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1100,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1101,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1106,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1127,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1168,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1170,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1172,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1680,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1681,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1682,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1683,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1684,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1685,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1686,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1687,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1688,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1689,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1690,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1691,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1692,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1693,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1694,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1695,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1696,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1697,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1698,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1699,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1700,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1701,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1702,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1703,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1704,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1705,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1706,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1707,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1708,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1709,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1710,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1711,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1712,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1713,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1714,15);
Insert into CHAPINMARKET.PRODUCTO_CATEGORIAS (PRODUCTO_ID,CATEGORIA_ID) values (1715,15);
REM INSERTING into CHAPINMARKET.PRODUCTOS
SET DEFINE OFF;
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (38,'Pepitorias','Pepitorias: galletas de pepita de ayote molida, canela y piloncillo. Típicas del Día de Todos los Santos.',15,245,'https://www.guatemala.com/wp-content/uploads/2017/03/Receta-para-hacer-dulce-de-pepitoria.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (39,'Dulce de panela','Bloque de panela (rapadura) pura, endulzante natural rico en minerales. Ideal para atoles y café.',14,0,'https://www.guatemala.com/wp-content/uploads/2023/04/Rapadura-o-panela-en-Guatemala-1.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (40,'Higos en miel','Higos maduros cocidos en miel de piloncillo con especias. Postre típico de Semana Santa y Navidad.',22,144,'https://www.guatemala.com/wp-content/uploads/2016/10/Higos-en-miel-Guatemala-1.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (41,'Ayote en dulce','Ayote (calabaza) troceada y cocida en miel de panela con canela y clavo. Postre tradicional.',20,139,'https://www.recetas-guatemala.com/base/stock/Recipe/284-image/284-image_web.jpg.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (42,'Torrejas','Torrejas: pan francés bañado en miel de panela o de piloncillo, servido con queso duro rallado. Típico de Cuaresma.',25,99,'https://jennythevoice.com/wp-content/uploads/2021/03/Torrejas-Guatemaltecas-3.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (43,'Mazapán de pepita','Mazapán artesanal hecho con pepita de ayote molida y azúcar glas. Suave y ligeramente dulce.',16,178,'https://i.ytimg.com/vi/ASl2l01s8ws/hqdefault.jpg?v=5f9b3c44');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (44,'Cajeta de leche','Cajeta (dulce de leche) untable, elaborado con leche de cabra o vaca. Para acompañar pan, frutas o quesos.',19,158,'https://www.recetas-nicaragua.com/base/stock/Recipe/cajeta-de-leche-casera/cajeta-de-leche-casera_web.jpg.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (45,'Alegrías de amaranto','Barritas de amaranto reventado mezclado con miel o chocolate. Energía natural y crujiente.',14,219,'https://i.ytimg.com/vi/YRGURPlMgSo/hq720.jpg?sqp=-oaymwEhCK4FEIIDSFryq4qpAxMIARUAAAAAGAElAADIQj0AgKJD&rs=AOn4CLCLVHgqUDkfzTRdwvyodigSCnLkGQ');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (46,'Tortrix limón','Tortrix sabor limón: tortillitas de maíz crujientes con un toque cítrico. Snack favorito de los niños.',9,400,'https://walmartgt.vtexassets.com/arquivos/ids/754609/56187_03.jpg?v=638749766473400000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (47,'Tortrix chile','Tortrix sabor chile: tortillitas de maíz con picante y limón. Para los amantes del chile.',9,380,'https://walmartgt.vtexassets.com/arquivos/ids/616033/62533_01.jpg?v=638624709118800000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (48,'Churritos Diana','Churritos Diana: botana de harina de maíz en forma de churro, sabor queso picante. Adictivos y crujientes.',8,450,'https://static.compreloadomicilio.com/comercialjj/products/01504/63b4a8eec1ca3464960731.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (49,'Nachos Diana','Nachos Diana: totopos triangulares de maíz, perfectos para acompañar guacamole, frijoles o queso fundido.',9,300,'https://d39d5keehoigyv.cloudfront.net/images/upload/19018/card/659d66eace5005.51795128.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (50,'Plataninas','Plataninas: hojuelas de plátano verde fritas y saladas. Crujientes y ligeras, ideales para la hora del café.',8,350,'https://www.lecafeguatemala.com/_uploads/menus/imgs/full/951-20241025120938.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (51,'Champurradas','Champurradas: galletas grandes de forma anillada, con ajonjolí y manteca. Clásicas del pan de manteca.',18,200,'https://i.ytimg.com/vi/Jkiy69LRBRw/hq720.jpg?sqp=-oaymwEhCK4FEIIDSFryq4qpAxMIARUAAAAAGAElAADIQj0AgKJD&rs=AOn4CLDL1mTsjxxXHtj2drumrNZ957xlVA');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (52,'Semitas','Semitas: pan suavecito con azúcar y matas (líneas) en la superficie. Tradicional en el desayuno guatemalteco.',16,180,'https://growingupbilingual.com/wp-content/uploads/2023/07/shutterstock_2004585704-720x720.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (54,'Pan de manteca','Pan de manteca: panecillo pequeño de manteca de cerdo, suave y ligeramente dulce. Perfecto para el desayuno.',14,220,'https://www.guatemala.com/wp-content/uploads/2017/06/giphy-1-3.gif');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (55,'Bizcochos de manteca','Bizcochos de manteca: galletas crujientes de manteca y anís, espolvoreadas con azúcar. Acompañan el café perfectamente.',15,200,'https://cdn0.recetasgratis.net/es/posts/1/9/9/bizcochitos_de_manteca_76991_600.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (56,'Atol de elote','Atol de elote: bebida espesa hecha con maíz tierno, leche, azúcar y canela. Caliente y reconfortante.',22,150,'https://www.guatemala.com/fotos/2021/01/El-atol-de-elote-que-se-prepara-de-manera-artesanal-en-Guatemala.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (57,'Atol blanco','Atol blanco suave, preparado con masa de maíz, agua y azúcar. Sabor delicado, a veces con vainilla.',20,140,'https://lahora.gt/wp-content/uploads/sites/5/2016/06/Cul3_1A-3.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (77,'Mariguanol','Ungüento tradicional a base de plantas medicinales, ideal para aliviar dolores musculares, golpes y reumas. Fórmula original guatemalteca.',25,200,'https://www.prensalibre.com/wp-content/uploads/2018/12/868722ba-1dbf-4030-9825-3dda34f01881.jpg?quality=52');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (78,'Ecofiltro','Purificador de agua de barro ultratecnología, invento guatemalteco. Elimina bacterias, parásitos y microorganismos sin usar electricidad.',295,150,'https://www.guatemala.com/fotos/2019/04/Ecofiltro-invento-guatemalteco-de-impacto-ambiental-885x500.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (81,'ajedrez','ajedrez',194,16,'https://images.unsplash.com/photo-1586165368502-1bad197a6461');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (82,'pelota de basquetball premium','pelota de basquetball premium',352,20,'https://i.ebayimg.com/images/g/MbsAAOSwKEhl59LI/s-l400.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (83,'rompecabezas','rompecabezas',107,17,'https://m.media-amazon.com/images/I/81RZZT1kVJL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (84,'chaqueta de mujer','chaqueta de mujer',377,10,'https://caterpillargt.com/cdn/shop/files/300791790.jpg?v=1756922684');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (85,'muñeca','muñeca',391,18,'https://walmartgt.vtexassets.com/arquivos/ids/730723-800-450?v=638718936398700000&width=800&height=450&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (86,'collar','collar',62,6,'https://images.unsplash.com/photo-1515562141207-7a88fb7ce338');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (87,'botas hombre','botas hombre',191,17,'https://images.unsplash.com/photo-1608256246200-53e635b5b65f');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (88,'lego','lego',358,9,'https://images.unsplash.com/photo-1587654780291-39c9404d746b');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (89,'carro de juguete','carro de juguete',378,20,'https://images-na.ssl-images-amazon.com/images/I/717vmR2p1OL._AC_UL375_SR375,375_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (91,'reloj','reloj',190,20,'https://m.media-amazon.com/images/I/71IicdUa1KL._AC_UY900_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (92,'mochila','mochila',261,6,'https://istore.gt/wp-content/uploads/2023/07/ART005317i.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (94,'camisa azul  hombre','camisa azul  hombre',388,15,'https://siman.vtexassets.com/arquivos/ids/7617999-800-auto?v=639004868544770000&width=800&height=auto&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (95,'botas altas ','botas altas ',145,14,'https://img.pacifiko.com/PROD/resize/1/500x500/YTUxMGU3Zj.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (96,'zapatos formales','zapatos formales',299,12,'https://images.unsplash.com/photo-1614252235316-8c857d38b5f4');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (97,'lentes','lentes',351,9,'https://images.unsplash.com/photo-1511499767150-a48a237f0083');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (98,'gorra','gorra',103,15,'https://images.unsplash.com/photo-1521369909029-2afed882baee');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (100,'perfume','perfume',59,17,'https://images.unsplash.com/photo-1585386959984-a4155224a1ad');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (101,'sandalias de mujer','sandalias de mujer',245,13,'https://par2.gt/cdn/shop/files/30053816-1_1080x.jpg?v=1754032852');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (102,'camion de juguete','camion de juguete',137,6,'https://img.pacifiko.com/PROD/resize/1/500x500/NTM0ZWE1NG.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (104,'pelota de futbol americano','pelota de futbol americano',371,20,'https://m.media-amazon.com/images/I/61wVOzabQmL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (105,'lego niña ','lego niña ',126,20,'https://cemacogt.vtexassets.com/arquivos/ids/2869959-800-800?v=639036534703800000&width=800&height=800&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (107,'rompecabezas harry potter','rompecabezas harry potter',100,11,'https://i5.walmartimages.com/asr/eeca8a18-a978-4bc2-bd44-518606492039.b58d458d363ed46b4a7792960aa06dbd.jpeg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (58,'Atol shuco','Atol shuco ("sucio" en kakchiquel): atol típico del altiplano hecho con maíz negro fermentado y frijol. Salado y espeso.',23,130,'https://www.guatemala.com/fotos/2024/10/Atol-Shuco-2.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (59,'Horchata en polvo','Polvo instantáneo para preparar horchata, bebida de arroz, canela y morro. Refrescante y dulce.',19,160,'https://d31f1ehqijlcua.cloudfront.net/n/3/a/4/f/3a4f064477dcedd10e4ac1ba89314cc59a5291f1_299566_01.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (60,'Fresco de tamarindo','Concentrado de pulpa de tamarindo con azúcar. Prepara un fresco natural y ligeramente ácido, ideal para el calor.',17,180,'https://www.prensalibre.com/wp-content/uploads/2018/12/25a8be38-d25e-4a60-9db2-d5576ff8ed19.jpg?quality=52');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (61,'Café de Antigua','Café de Antigua, cultivado en las faldas del volcán Agua. Sabor suave, aroma floral y notas de chocolate.',68,100,'https://www.guatemala.com/fotos/2019/10/Cafe-Estudio.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (62,'Café de Huehuetenango','Café de Huehuetenango, de altura. Cuerpo medio, acidez brillante y notas de frutas tropicales.',72,90,'https://www.guatemala.com/fotos/2019/10/El-mejor-cafe-de-Guatemala-es-de-Huehuetenango-segun-la-Taza-de-la-Excelencia-2019-885x500.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (63,'Café de Cobán','Café de Cobán, selvático y con sombra. Sabor achocolatado, baja acidez y cuerpo completo.',70,95,'https://walmartgt.vtexassets.com/arquivos/ids/480779/Cafe-Dieseldorff-Coban-Tradicional-Molido-340gr-1-30633.jpg?v=638423555515270000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (64,'Cerveza Gallo','Cerveza Gallo, lager rubia y refrescante. La cerveza más emblemática de Guatemala.',14,500,'https://cervejaemalte.com.br/wp-content/uploads/2020/12/cerveja-gallo-Guatemala-1.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (65,'Cerveza Cabro','Cerveza Cabro, estilo bock oscura, con cuerpo y sabor a malta tostada. Ideal para acompañar carnes.',15,450,'https://walmartgt.vtexassets.com/arquivos/ids/872464/54625_01.jpg?v=638923452069100000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (66,'Malta Gallo','Malta Gallo, bebida no alcohólica a base de cebada y lúpulo. Dulce y energizante, para toda la familia.',12,400,'https://walmartgt.vtexassets.com/arquivos/ids/450641/Bebida-Gallo-De-Malta-Botella-251lm-3-26712.jpg?v=638416322912500000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (68,'Metate (piedra de moler)','Metate de piedra volcánica con su mano (mano de moler). Utensilio prehispánico para moler maíz, cacao o especias.',280,30,'https://www.guatemala.com/wp-content/uploads/2017/04/historia-piedra-de-moler.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (69,'Tortilladora de madera','Tortilladora o prensa de madera para hacer tortillas aplanando la masa. Fácil de usar.',95,50,'https://m.media-amazon.com/images/I/61Odo--iQmL._SL1500_._SX600_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (70,'Molinillo de madera','Molinillo de madera tallada, utilizado para batir chocolate o atoles. Obra de arte funcional.',45,80,'https://walmartgt.vtexassets.com/arquivos/ids/466553/Molinillo-De-Madera-El-Arte-1-28553.jpg?v=638419038026300000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (72,'Jícara','Jícara de guacal, vaso natural tallado. Usada tradicionalmente para beber chocolate o atol.',55,70,'https://t4.ftcdn.net/jpg/05/45/84/83/360_F_545848352_Ds35uoieAO9kFaPIR3EmUALWN8WU7if8.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (73,'Molcajete','Molcajete de piedra volcánica (mortero) con tejolote. Para preparar salsas, guacamoles y moles.',85,55,'https://img.pacifiko.com/PROD/resize/1/500x500/ZmE1ZmU1NG.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (74,'Barrilete grande','Barrilete artesanal de gran tamaño, hecho con papel china y carrizo. Tradicional en el Día de los Barriletes (1 de noviembre).',85,60,'https://www.guatemala.com/fotos/2018/10/Santiago-Sacatepequez3-885x500.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (75,'Popol Vuh','Libro Popol Vuh, el texto sagrado de los mayas quichés. Edición ilustrada con traducción al español.',75,80,'https://www.guatemala.com/wp-content/uploads/2020/05/dia-nacional-popol-vuh-guatemala.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (76,'Leyendas de Guatemala','Leyendas de Guatemala, recopilación de cuentos y mitos populares por Miguel Ángel Asturias (Premio Nobel).',68,90,'https://m.media-amazon.com/images/I/81e8F9l0N6L._UF1000,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (79,'tenis de hombre','tenis de hombre',392,9,'https://images.unsplash.com/photo-1600185365483-26d7a4cc7519');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1,'Trompo de Madera Premium con Pita de Algodón','Trompo artesanal de madera de cedro, pintado a mano. Incluye pita de algodón trenzado de colores surtidos. Certificado como juguete tradicional guatemalteco.',50,500,'["https://i.ebayimg.com/images/g/hZ0AAOSwshhk49Rn/s-l400.jpg","https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSlXgD3mwLULkSlvN7lV69onx4plITl9pzo_g&s","https://i.etsystatic.com/22383227/r/il/19d1b1/4067580229/il_570xN.4067580229_fku2.jpg"]');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2,'Perinola pintada','Perinola clásica de madera pintada a mano, ideal para juegos de azar tradicionales. Gira y descubre tu destino.',28,150,'https://madeheart.com/media/productphoto/129/36306323/137_06.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (3,'Yax (huesito con pelota)','Juego ancestral maya que consiste en golpear una pelota con un huesito atado a una cuerda. Destreza y concentración.',22,79,'https://www.guatemala.com/wp-content/uploads/2024/06/El-juego-de-yaxs-en-Guatemala-2.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (4,'Cincos (piedritas)','Juego de puntería con pequeñas piedras o canicas. Lanza y derriba las piezas del contrario. Clásico de la niñez guatemalteca.',18,100,'https://www.lifeder.com/wp-content/uploads/2020/03/canicas.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (5,'Chicharra de lata','Juguete sonoro elaborado con lata y cuerda. Produce un sonido típico que imita a la chicharra. Ideal para fiestas patrias.',15,90,'https://latorremx.vtexassets.com/arquivos/ids/188056/2037249-frontal.jpg?v=638398300964930000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (6,'Tipache','Juego tradicional de habilidad con un palo y un aro. Se hace rodar el aro mientras se golpea con el palo sin que se caiga.',25,69,'https://img.emisorasunidas.com/upload/2018/03/17161E5C4C43476D16170F55574944791F161E1850474073161E-1200x800.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (7,'Lotería','Lotería guatemalteca clásica con tablas y cartas ilustradas. Perfecta para reuniones familiares.',45,200,'https://cdn.kemik.gt/2024/09/7401065626359-MISPASITOS-1200x1200-2-1-526x526.-500x500.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (8,'Baraja española','Baraja española tradicional de 40 cartas (oros, copas, espadas y bastos). Ideal para jugar al truco, cuarenta o chinchón.',40,178,'https://cdn.kemik.gt/2024/05/131145242195521-1200x1200-2.-500x500.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (9,'Dominó','Dominó de madera tradicional con 28 fichas. Juego de estrategia y matemáticas para todas las edades.',55,150,'https://i0.wp.com/novoplast.gt/wp-content/uploads/2023/09/domino-katavi-promocionales-novoplast-guatemala3.jpg?resize=300%2C300&ssl=1');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (10,'Huipil de Chichicastenango','Huipil tejido a mano en telar de cintura, típico de Chichicastenango. Con diseños que representan la cosmovisión maya.',320,35,'https://pbs.twimg.com/media/DapiJcoW0AAuC5A.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (11,'Corte de Sololá','Corte (falda) tradicional de Sololá, de colores vivos y rayas horizontales. Pieza fundamental del traje típico femenino.',180,40,'https://c8.alamy.com/comp/DE05XT/guatemala-indigenous-girl-in-guipil-and-corte-maya-traditional-cloting-DE05XT.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (12,'Corte de Quetzaltenango','Corte fino de Quetzaltenango, con detalles en morado y rojo. Reconocido por su calidad y durabilidad.',195,30,'https://www.guatemala.com/wp-content/uploads/2023/09/Traje-regional-de-las-mujeres-en-Quetzaltenango-3.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (13,'Traje típico de Totonicapán','Traje completo de Totonicapán: huipil bordado con figuras zoomorfas y corte rojo intenso. Alto valor artesanal.',450,20,'https://www.guatemala.com/wp-content/uploads/2023/04/Traje-regional-del-departamento-de-Totonicapan-2.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (14,'Traje típico de Antigua Guatemala','Elegante traje típico de Antigua Guatemala, adornado con encajes y bordados florales. Usado en celebraciones religiosas.',480,18,'https://i.pinimg.com/236x/f7/a4/24/f7a4248602e442e2f94301f394b62880.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (15,'Caites de cuero','Caites (sandalias) de cuero tradicionales, con suela de llanta reciclada. Cómodos y resistentes para el día a día.',85,60,'https://www.prensalibre.com/wp-content/uploads/2018/12/2a56f9f2-3c70-40f7-852e-7b6491be484a.jpg?quality=52');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (16,'Faja tejida','Faja (cinturón) tejida a mano con motivos geométricos. Se usa para ajustar el corte y realzar la figura.',65,80,'https://i.etsystatic.com/9454465/r/il/0b79fd/5433143744/il_300x300.5433143744_6u7j.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (17,'Diadema típica','Diadema tradicional bordada con lentejuelas e hilos de colores. Complemento perfecto para el cabello.',45,70,'https://i.etsystatic.com/60646740/r/il/afe31e/7278084072/il_300x300.7278084072_l9k2.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (18,'Morral típico','Morral (bolso) tejido en telar con asas de cuero. Espacioso y colorido, ideal para el mercado o la playa.',95,70,'https://live.staticflickr.com/65535/53254596832_44861099ff_z.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (26,'Olla de barro','Olla grande de barro para cocinar frijoles, caldos o pepián. Distribuye el calor uniformemente.',75,60,'https://xwa.app/pp/imgs/prodlarge/74219.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (27,'Máscara de Maximón','Máscara de madera tallada que representa a Maximón (San Simón). Usada en rituales cofradías de Sololá y Quetzaltenango.',120,25,'https://i.etsystatic.com/11695608/r/il/56a94c/6002172250/il_fullxfull.6002172250_qwxd.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (28,'Máscara de moros','Máscara de moros, utilizada en el Baile de la Conquista durante las ferias patronales. Colorida y expresiva.',135,20,'https://pbs.twimg.com/media/BCyN9GLCEAAzcEZ.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (29,'Juguetes de madera tallada','Juguetes pequeños de madera tallada: animalitos, carretas y figuras. Hechos por artesanos de Totonicapán.',55,100,'https://www.guate360.com/galeria/data/media/85/Guatemala-Artesanias-Juguetes.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (30,'Camino de mesa típico','Camino de mesa tejido en telar de cintura con rayas multicolores. Decora tu comedor con tradición.',85,50,'https://images1.novica.net/pictures/27/p462382_1.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (31,'Servilletas bordadas','Juego de 6 servilletas de manta bordadas a mano con flores y aves. Ideales para ocasiones especiales.',48,120,'https://i.etsystatic.com/23592518/r/il/85b6b4/5192230712/il_570xN.5192230712_aa4n.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (32,'Tapete tejido','Tapete tejido en lana de oveja con dibujos de jaguares y águilas. Suave y duradero, perfecto para el suelo.',95,45,'https://www.prensalibre.com/wp-content/uploads/2019/04/hemeroteca-alfombra-semana-santa.jpg?quality=52&w=640');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (33,'Dije de jade','Pequeño dije de jade tallado en forma de máscara o animal. Llévalo como amuleto de protección.',65,80,'https://m.media-amazon.com/images/I/61+VGcHdJ5L._AC_UY1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (34,'Pulsera de jade','Pulsera elástica con cuentas redondas de jade verde esmeralda y negro. Elegante y energizante.',90,60,'https://a.1stdibscdn.com/beaded-stretch-bracelet-guatemalan-jadeite-jade-18k-69mm-875-for-sale/j_15891/j_237305521722978278580/j_23730552_1722978279939_bg_processed.jpg?width=768');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (35,'Anillo de jade','Anillo de jade pulido con engaste de plata. Disponible en varios tonos de verde y azul.',75,70,'https://m.media-amazon.com/images/I/61a+sgocLsL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (36,'Canillitas de leche','Golosina tradicional en forma de bastoncillo, hecha con leche y azúcar. Sabor cremoso y adictivo.',12,300,'https://www.guatemala.com/fotos/2020/09/Canillitas-de-leche.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (19,'Bolsa típica bordada','Bolsa pequeña bordada con flores y aves típicas. Perfecta como accesorio casual o para guardar pequeños objetos.',110,65,'https://img.pacifiko.com/PROD/resize/1/500x500/_1721867073.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (20,'Pulsera artesanal','Pulsera tejida a mano con hilos de algodón y cuentas de colores. Símbolo de amistad y buena energía.',35,150,'https://thumbs.dreamstime.com/b/las-pulseras-numerosas-con-guatemala-cantan-en-el-mercado-del-arte-68750117.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (21,'Collar de jade','Collar elegante elaborado con jade auténtico de la sierra de las Minas. Piedra sagrada de los mayas.',180,40,'https://i.etsystatic.com/35770951/r/il/97f43f/3944724633/il_fullxfull.3944724633_cu4k.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (22,'Camiseta con diseño maya','Camiseta moderna de algodón, estampada con glifos mayas y calendario Cholq´ij. Comodidad y cultura en una prenda.',79,120,'https://m.media-amazon.com/images/I/B1pppR4gVKL._CLa%7C2140%2C2000%7C919sEGToCYL.png%7C0%2C0%2C2140%2C2000%2B0.0%2C0.0%2C2140.0%2C2000.0_AC_UY1000_.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (23,'Sudadera con tejido típico','Sudadera de felpa con aplicaciones de tejido típico en el pecho y mangas. Moderna y caliente para el frío.',125,90,'https://rundevandshop.com/wp-content/uploads/2019/12/WhatsApp-Image-2019-12-01-at-08.26.26.jpeg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (25,'Comal de barro','Comal de barro para cocinar tortillas, tostar semillas o calentar alimentos. Sabor ahumado y tradicional.',65,80,'https://www.prensalibre.com/wp-content/uploads/2018/12/cb20dcb9-0d02-4cff-a0b7-dfe02aed5e3f.jpg?quality=52&w=640');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (37,'Cocadas','Cocadas horneadas con coco rallado, leche condensada y canela. Dulce crujiente por fuera y suave por dentro.',18,250,'https://www.guatemala.com/wp-content/uploads/2017/07/Receta-para-hacer-Cocadas-guatemaltecas.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (176,'MONTBLANC Star Walker Eau de Toilette 1 Fl Oz','Perfume fresco para uso diario',1360,17,'https://static.soyfetiche.com/storage/skus/MB149335.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (177,'Versace Eros Energy Pour Homme Eau De Parfum','El Eau de Parfum Pour Homme de Eros Energy es una fragancia única con ensilaje potente y una presencia duradera. El amor, la energía y el deseo están en el centro de la creación, inspirados en la impresionante belleza de la costa mediterránea.',1561,10,'https://img.pacifiko.com/PROD/resize/1/1000x1000/B0DFVGMXT5_1.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (178,'Armaf Club De Nuit Iconic','Perfume Super Fresco, Dupe de Bleu de Channel',1328,17,'https://img.pacifiko.com/PROD/resize/1/1000x1000/B0C4B3NLMM.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (179,'Jean Paul Gaultier Le Beau Paradise Garden ','Esta fragancia para hombre se lanzó en 2024, por lo que es una adición contemporánea a la línea de fragancias Jean Paul Gaultier',689,8,'https://img.pacifiko.com/PROD/resize/1/1000x1000/NTlmNGJlOT_1_1754939751.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (180,'Versace Bright Crystal by Versace for Women','El embalaje de este producto puede variar del que se muestra en la imagen de arriba',272,16,'https://img.pacifiko.com/PROD/resize/1/1000x1000/B00V5GSAYQ_1.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (181,'Dylan Blue Versace','Las notas amaderadas de Ambrox emiten la tradición, mientras que los exquisitos cítricos- bergamota y pomelo, emiten modernidad. Los toques acuáticos añaden frescura vigorizante. Notas envolventes de pimienta negra, madera de papiro e incienso otorgan masculinidad, formando el corazón pulsante de la fragancia.',1420,10,'https://img.pacifiko.com/PROD/resize/1/1000x1000/B01JG5UG1W.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (182,'Christian Dior Sauvage Para Hombre Eau de Toilette Spray','6.8 onzas',1012,17,'https://img.pacifiko.com/PROD/resize/1/1000x1000/B01IYNHHBY.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (183,'Jesus Del Pozo Halloween Man X Edt','Esta fragancia oriental fougere tiene una mezcla de café, whisky, canela, haba tonka, incienso, notas minerales, cuero, cardamomo, lavanda, ámbar y limón.',1190,8,'https://img.pacifiko.com/PROD/resize/1/1000x1000/B07PDYZ4S7.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (184,'Jean Paul Gaultier Gaultier Divine for Women','Condición del artículo: 100% auténtico, nuevo y sin usar. Jean Paul Gaultier Gaultier Divine - Eau de Parfum en espray para mujer, 1.7 onzas, recargable.',499,16,'https://img.pacifiko.com/PROD/resize/1/1000x1000/MDU3NDhkNj.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (185,'Scandal Le Parfum EDP Intense Spray Women','Lanzado por la casa de diseño de Jean Paul Gaultier.',1127,11,'https://img.pacifiko.com/PROD/resize/1/1000x1000/B0BCYT965Z.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (186,'Carolina Herrera 212 Sexy','Esta fragancia floral cuenta con una mezcla de flores cálidas, mandarina, ylang-ylang y haba tonka absoluta de vainilla',229,15,'https://img.pacifiko.com/PROD/resize/1/1000x1000/B000UICT6U_1.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (187,'YVES SAINT LAURENT Mon Paris Intensement','Una fragancia floral chipre para mujeres modernas',1154,13,'https://static.soyfetiche.com/storage/skus/202010050712D2Rf.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (188,'Yves Saint Laurent Y for Men Eau De Parfum','Fresco, brillante, jugoso, elegante, complejo y atractivo',1232,5,'https://static.soyfetiche.com/storage/skus/2023091911169MZn.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (189,'Yves Saint Laurent MYSLF LABSOLU Eau De Parfum','Cómo usar: celébrate rociando MYSLF LABSOLU en tus puntos de pulso: cuello, cuello y muñeca, para un placer radiante instantáneo. Una fragancia altamente concentrada, para un sendero potente',1085,6,'https://fimgs.net/mdimg/perfume-thumbs/dark-375x500.107428.avif');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (191,'Montblanc Explorer EDP','Perfume ideal para calor, fresco, cítrico, amaderado.',1449,12,'https://fimgs.net/mdimg/perfume-thumbs/dark-375x500.52002.avif');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (192,'Montblanc Legend Spirit','Perfume fresco, para uso de gimnasio',1332,18,'https://fimgs.net/mdimg/perfume-thumbs/dark-375x500.33443.avif');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (193,'Creed Himalaya','Perfume super fresco de nicho CREED',1467,8,'https://fimgs.net/mdimg/perfume-thumbs/dark-375x500.465.avif');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (194,'arbol de navidad artificial 1.5m','arbol de navidad artificial 1.5m',991,16,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRmtp2OkPoFBDspKnDTJfSXYVfWh35_k2Wcaw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (195,'arbol de navidad artificial nevado','arbol de navidad artificial nevado',743,10,'https://sears.com.gt/wp-content/uploads/imgSears/313393.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (197,'luces navidenas blancas calidas','luces navidenas blancas calidas',1166,11,'https://www.123tinta.es/image/123tinta_Luces_Navidad_21_metros_%7C_Blanco_extra_c%C3%A1lido_y_c%C3%A1lido_%7C_240_led_LDR07004_m11_big.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (198,'esferas navidenas rojas decorativas','esferas navidenas rojas decorativas',822,5,'https://http2.mlstatic.com/D_Q_NP_919719-MLA96707733841_102025-O.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (199,'esferas navidenas doradas brillantes','esferas navidenas doradas brillantes',218,18,'https://m.media-amazon.com/images/I/71fxngHZOhL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (200,'estrella para arbol de navidad','estrella para arbol de navidad',800,12,'https://m.media-amazon.com/images/I/918OiQn-jML.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (201,'guirnalda navidena decorativa verde','guirnalda navidena decorativa verde',1575,11,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSyOxFnvy5_j-1y2hT8CiAvhjutP6cbFImLfQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (202,'corona navidena para puerta','corona navidena para puerta',279,17,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRK7Oxa6iPYp-vB2K1gVpcRU-a6iBX3vjiloA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (203,'adornos navidenos colgantes surtidos','adornos navidenos colgantes surtidos',1426,17,'https://m.media-amazon.com/images/I/91YB8u2AnQL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (204,'nacimiento navideno completo','nacimiento navideno completo',1428,9,'https://arteatilano.com.mx/cdn/shop/products/IMG_20211121_144336-removebg-preview.jpg?v=1660674324&width=1445');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (205,'figura santa claus decorativa','figura santa claus decorativa',424,13,'https://m.media-amazon.com/images/I/71Y-AjyZOtL._AC_UF350,350_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (206,'figura reno navideno decorativo','figura reno navideno decorativo',999,8,'https://m.media-amazon.com/images/I/71qxM1Rtb0L._AC_UF350,350_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (207,'muneco de nieve decoracion hogar','muneco de nieve decoracion hogar',1354,7,'https://image.made-in-china.com/365f3j00cEuktBYrmlzg/Mu-eco-de-nieve-de-piernas-cortas-de-Navidad-nuevo-mu-eco-de-lana-marr-n-decoraciones-para-el-hogar-en-la-sala-de-estar-y-el-sof-.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (208,'calcetines navidenos para regalos','calcetines navidenos para regalos',1047,19,'https://i.etsystatic.com/18414263/r/il/8eff2f/5434221040/il_fullxfull.5434221040_hkgf.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (210,'cinta decorativa navidena roja','cinta decorativa navidena roja',1522,14,'https://cdn.ready-market.com.tw/04dc6701/Templates/pic/Christmas%20Decorative%20Ribbon_KF7032%20ALL.JPG?v=c1480911');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (211,'bolsas regalo navidad grandes','bolsas regalo navidad grandes',1234,15,'https://www.horecacollection.com/cdn/shop/products/129-1003_01.jpg?v=1665391551&width=1400');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (212,'campanas navidenas doradas decoracion','campanas navidenas doradas decoracion',426,14,'https://m.media-amazon.com/images/I/81hgUC8K3mL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (214,'baston navideno decorativo dulce','baston navideno decorativo dulce',877,8,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTBRBBJNa4yd00pd3wr1ZGLeqyOrt47vXIoyQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (215,'figuras nacimiento barro artesanal','figuras nacimiento barro artesanal',177,6,'https://artesaniaserrano.com/wp-content/uploads/2023/04/Captura-de-pantalla-2023-02-22-a-las-14.31.44Belenistas1.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (216,'luces tipo cortina navidena led','luces tipo cortina navidena led',1305,17,'https://oxdea.gt/wp-content/uploads/2024/10/6941902108507B.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (218,'arbol navidad pequeno escritorio','arbol navidad pequeno escritorio',450,20,'https://m.media-amazon.com/images/I/719J8WWkn7L._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (219,'globos fiesta ano nuevo dorados','globos fiesta ano nuevo dorados',752,17,'https://tiaraexpress.mx/wp-content/uploads/2025/08/GF66-9X58.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (220,'globos numero 2026 decoracion fiesta','globos numero 2026 decoracion fiesta',1101,13,'https://m.media-amazon.com/images/I/51NdOSyKAeL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (222,'serpentinas fiesta ano nuevo','serpentinas fiesta ano nuevo',1249,4,'https://m.media-amazon.com/images/I/818lDHQnt1L._AC_UF1000,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (223,'gorros fiesta ano nuevo brillantes','gorros fiesta ano nuevo brillantes',826,11,'https://m.media-amazon.com/images/I/71sC6buKBoL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (224,'lentes fiesta ano nuevo divertidos','lentes fiesta ano nuevo divertidos',411,17,'https://i5.walmartimages.com/asr/23a758bf-912e-41b0-905f-e46a207986e6.b8b0d62f393ee687b1fccb7fe8ca1f3a.jpeg?odnHeight=612&odnWidth=612&odnBg=FFFFFF');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (225,'matracas fiesta celebracion','matracas fiesta celebracion',281,15,'https://globosyuli.com/2033/relleno-pinata-matraca.jpg?image=1');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (226,'botella champagne decorativa fiesta','botella champagne decorativa fiesta',575,15,'https://previews.123rf.com/images/romannoru/romannoru1612/romannoru161200193/67033265-a-bottle-of-champagne-wedding-table-decoration-decor.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (227,'copas plasticas champagne fiesta','copas plasticas champagne fiesta',1547,18,'https://m.media-amazon.com/images/I/81fKT-y09wL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (228,'decoracion mesa ano nuevo elegante','decoracion mesa ano nuevo elegante',822,20,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSdmrrbwMWrltxL0xuCa_74yPR6Iy3STcYfdw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (229,'guirnalda feliz ano nuevo dorada','guirnalda feliz ano nuevo dorada',1142,8,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ1tiqKOpUy0TG8RhgK-yUDnBlKa9xty-5ldA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (230,'letrero feliz ano nuevo decoracion','letrero feliz ano nuevo decoracion',1361,7,'https://i5.walmartimages.com/asr/aa52e91d-4245-46c9-a93f-5fe4246673bc.25bfe2e765c0fe4dcbe1750d55056fc4.jpeg?odnHeight=612&odnWidth=612&odnBg=FFFFFF');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (231,'velas decorativas fiesta noche','velas decorativas fiesta noche',257,19,'https://m.media-amazon.com/images/I/8170gDgSahL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (232,'luces led decoracion fiesta','luces led decoracion fiesta',672,19,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS6qlMf7RT27vNCB8WrkC-JsSdEBDrBxPMf2w&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (233,'kit decoracion ano nuevo completo','kit decoracion ano nuevo completo',997,20,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRmGAUGO61NiqyztXgVOz8EU9wVZxoGbPlSWg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (234,'Blusa casual manga larga mujer','Blusa casual manga larga mujer',1007,11,'https://m.media-amazon.com/images/I/61cvDjeMgDL._AC_UY1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (235,'Jeans ajustados mujer','Jeans ajustados mujer',1448,4,'https://m.media-amazon.com/images/I/71WSZo+T0nL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (237,'Falda plisada elegante mujer','Falda plisada elegante mujer',173,19,'https://m.media-amazon.com/images/I/61qHeaiHFwL._AC_UY1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (238,'Conjunto deportivo mujer','Conjunto deportivo mujer',730,5,'https://m.media-amazon.com/images/I/51e1U9L4F4L._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (240,'Pijama cómoda mujer','Pijama cómoda mujer',1145,5,'https://m.media-amazon.com/images/I/71-NTbIILhL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (241,'Suéter tejido invierno mujer','Suéter tejido invierno mujer',217,11,'https://i.pinimg.com/originals/09/07/6f/09076fdb830cdc5a2940743255786e84.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (242,'gorro de dormir satin mujer','gorro de dormir satin mujer',1432,17,'https://m.media-amazon.com/images/I/71upM2Ym2yS.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (243,'Zapatos casuales mujer','Zapatos casuales mujer',300,17,'https://image.made-in-china.com/202f0j00npLoJVhWgTuY/Poised-Casual-Women-s-Footwear.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (244,'Camisa formal manga larga hombre','Camisa formal manga larga hombre',877,4,'https://img.pacifiko.com/PROD/resize/1/500x500/YmQwZjM1Yj.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (246,'Chaqueta deportiva hombre','Chaqueta deportiva hombre',644,15,'https://resize.sprintercdn.com/b/1504x2256/products/0402416/columbia-last-tracks_0402416_00_5_3424321114.jpg?w=1504&q=75');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (247,'Conjunto deportivo hombre','Conjunto deportivo hombre',1097,8,'https://i.pinimg.com/236x/6f/2b/ba/6f2bba4e0e3b97a7ee59d16d1933a6bb.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (248,'Camiseta básica algodón hombre','Camiseta básica algodón hombre',1421,6,'https://www.sevenseven.gt/dw/image/v2/BHFM_PRD/on/demandware.static/-/Sites-storefront_catalog_sevenseven/default/dwc0f3c375/images/hi-res/SevenSeven/Camisetas-para-hombre-45092818-9909_1.jpg?sw=600&sh=720');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (249,'Sudadera con capucha hombre','Sudadera con capucha hombre',162,15,'https://m.media-amazon.com/images/I/71CPtjpOHgL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (250,'Pijama cómoda hombre','Pijama cómoda hombre',1015,11,'https://m.media-amazon.com/images/I/51X5tDMv9zL._AC_UF350,350_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (251,'Short casual verano hombre','Short casual verano hombre',323,15,'https://i.pinimg.com/736x/e7/01/5f/e7015f4933156fad1e2f8beddfdac7a5.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (252,'cobatas  masculina','cobatas  masculina',555,10,'https://i.pinimg.com/236x/94/4c/68/944c68a12748d66d53d83be3449d8e70.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (253,'Zapatos casuales hombre','Zapatos casuales hombre',1540,6,'https://m.media-amazon.com/images/I/81AGivvcS3L._AC_UY900_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (254,'Vestido niña princesa','Vestido niña princesa',910,14,'https://image.made-in-china.com/202f0j00voGzSqVKHrpu/Summer-Short-Princess-Beautiful-Girl-Wedding-Dress-Apparel-Accessories-Wholesale-Kids-Wear-Garments-Female-Fashion-Gowns-Children-s-Clothes.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (255,'Conjunto falda y blusa niña','Conjunto falda y blusa niña',608,18,'https://m.media-amazon.com/images/I/81AnSiTCHpL._AC_UY1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (257,'Chaqueta ligera niña','Chaqueta ligera niña',245,12,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTLWtW089E2-u08GFNcDd_esEqlyZrjaCMfFQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (258,'Leggings cómodos niña','Leggings cómodos niña',737,12,'https://m.media-amazon.com/images/I/71KhGytrklL._AC_UY1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (259,'Zapatos casuales niña','Zapatos casuales niña',535,9,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRim-SWy3bsfFGrFAwrMfDtas_ece6A6kjBWQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (261,'bufandas niña','bufandas niña',1469,11,'https://i5.walmartimages.com/asr/2a036da5-af9f-4ca8-850c-0251c25f6931.3f499522ce37972448b2e3985018ae84.jpeg?odnHeight=612&odnWidth=612&odnBg=FFFFFF');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (262,'Suéter tejido niña','Suéter tejido niña',1301,20,'https://i.etsystatic.com/10952474/r/il/53b56f/1749974002/il_570xN.1749974002_fj55.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (263,'Conjunto deportivo niña','Conjunto deportivo niña',1337,19,'https://www.frailyntienda.com/wp-content/uploads/2024/12/conjunto-deportivo-rosa-mo3-min.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (264,'Conjunto camiseta y short niño','Conjunto camiseta y short niño',1172,20,'https://montirex.com/cdn/shop/files/oTym7VNYg3ySms_8SGOe8H0CGZC-z6bh08uapYcZQBQ.jpg?v=1773651640&width=1800');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (266,'Chaqueta deportiva niño','Chaqueta deportiva niño',1522,12,'https://image.made-in-china.com/202f0j00kBlbALiIbTcY/Xsunwing-Wholesale-Blank-Children-Sports-Clothes-Winter-Stand-Collar-Windproof-Fleece-Running-Training-Zipper-Jacket-Boys-Coats.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (267,'Jeans cómodos niño','Jeans cómodos niño',1526,13,'https://image.made-in-china.com/202f0j00AyioquzKyVbZ/Custom-Fashion-Casual-Children-Denim-Pants-Boys-Slim-Kids-Jeans.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (268,'Camiseta estampada niño','Camiseta estampada niño',1353,6,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQFqwpml-sxxhX0uiq1dNP_qJBMCdbtwLuwtw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (270,'gorros niño','gorros niño',464,10,'https://i.ebayimg.com/images/g/TrkAAOSw1vlhfYuN/s-l400.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (271,'bufandas  niño','bufandas  niño',1271,15,'https://m.media-amazon.com/images/I/61iBOyKIoXL._AC_UY1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (272,'Suéter tejido niño','Suéter tejido niño',534,16,'https://image.made-in-china.com/202f0j00cjUWJGSCMHon/Winter-Long-Sleeve-Turtleneck-Cotton-Knitted-Pullover-Kids-Boys-Sweater.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (273,'Conjunto deportivo niño','Conjunto deportivo niño',636,4,'https://ae01.alicdn.com/kf/S9b58a2fa7f794946a6d26ef6d1699f5cP.jpg_960x960.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (274,'Ropa para perro pequeño','Ropa para perro pequeño',623,12,'https://m.media-amazon.com/images/I/7145cffCJCL._AC_UF1000,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (275,'Suéter para mascota invierno','Suéter para mascota invierno',235,17,'https://m.media-amazon.com/images/I/613AyBq0QbL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (276,'Disfraz para mascota','Disfraz para mascota',948,5,'https://www.dhresource.com/webp/m/0x0/f2/albu/g16/M00/A9/85/rBVa4GAVoDyAQjLXAAPDi5rYJr4017.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (277,'Impermeable para mascota','Impermeable para mascota',1327,7,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSGlaxrn_a4LYXe_IQ3WtNUKSjaVy8WDubxuw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (278,'Camiseta ligera para mascota','Camiseta ligera para mascota',1451,8,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQNOa98EilnQcAzEpo27evff7qPTvU_4ZKIEw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (279,'Juguete láser automático para gatos','Juguete láser automático para gatos',197,17,'https://img.pacifiko.com/PROD/resize/1/500x500/MTIxNDcxZT.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (280,'Dispensador automático de comida','Dispensador automático de comida',210,13,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcScIXU_EnE5w2sCaPpMgqp6_BiDDfWyDJsT9g&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (281,'Bebedero inteligente con filtro','Bebedero inteligente con filtro',1002,17,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTWTvnws8nm1UrpNZoyU36bBTuJEFZ9o1x9Mw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (282,'Pelota interactiva recargable','Pelota interactiva recargable',1002,18,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSOYiVMkR537oozkFXqi3p066PusDquk2ztsA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (284,'Cámara para monitoreo de mascotas','Cámara para monitoreo de mascotas',908,19,'https://m.media-amazon.com/images/I/61ySb2cw23L._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (285,'Juguete automático con plumas','Juguete automático con plumas',920,9,'https://m.media-amazon.com/images/I/61CU0+iEJaL._AC_UF1000,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (286,'Collar luminoso LED','Collar luminoso LED',946,16,'https://www.tiendanimal.es/dw/image/v2/BDLQ_PRD/on/demandware.static/-/Sites-kiwoko-master-catalog/default/dwf10a8eed/images/large/54ecff3b9a8f4da087416022895abae7.jpg?sw=780&sh=780&sm=fit&q=85');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (288,'Fuente de agua automática','Fuente de agua automática',126,14,'https://media.falabella.com/falabellaCO/129451098_01/w=1500,h=1500,fit=cover');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (289,'Mini dron con cámara','Mini dron con cámara',1041,13,'https://cdn.kemik.gt/2024/10/71BjkTqQCQL._AC_SL1500_.-517x500.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (290,'Robot inteligente programable','Robot inteligente programable',1158,14,'https://m.media-amazon.com/images/I/71vB-rQWgfL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (291,'Gafas de realidad virtual','Gafas de realidad virtual',1577,14,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT2sLKLlw6xK4r9c4bQxelIfj6Vtu4Yrpu5Cg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (293,'Reloj inteligente para niños','Reloj inteligente para niños',1459,15,'https://m.media-amazon.com/images/I/71Ow-bD7WiL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (294,'Consola portátil retro','Consola portátil retro',1388,9,'https://m.media-amazon.com/images/I/71nFCJrCs9L._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (295,'Audífonos inalámbricos bluetooth','Audífonos inalámbricos bluetooth',507,9,'https://proinfoaccesorios.com/wp-content/uploads/2022/12/serie_2000-1-e1686614974717.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (108,'pulsera de jade ','pulsera de jade ',99,12,'https://thumbs.dreamstime.com/b/pulsera-de-piedra-gema-escultura-jade-accesorios-piedras-preciosas-238753534.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (109,'bolsa tipica bordada','bolsa tipica bordada',265,10,'https://casadelosgigantes.com/cdn/shop/products/Xiquinpinkbag1_533x.jpg?v=1663560608');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (110,'pulsera artesanal de hilo','pulsera artesanal de hilo',303,11,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS2zIj_V4Iyr2DUvnW0Frwv-jPS-QyGhwneXQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (111,'collar de jade verde','collar de jade verde',256,5,'https://image.made-in-china.com/202f0j00YfjcyEaIsPqV/Jade-Fish-Jewelry-Set-for-Women-Earring-Necklace-Ring-Sets.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (112,'camiseta con diseno maya','camiseta con diseno maya',162,6,'https://m.media-amazon.com/images/I/712Pr17w0aL._AC_UY1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (113,'sudadera con tejido tipico','sudadera con tejido tipico',190,19,'https://rundevandshop.com/wp-content/uploads/2018/01/TIA0000003_1.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (114,'huipil tradicional bordado','huipil tradicional bordado',170,14,'https://i.pinimg.com/736x/8c/37/b0/8c37b055d4060bc265238864f0108821.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (115,'corte tipico guatemalteco','corte tipico guatemalteco',329,9,'https://ropatipicaarchila.com/wp-content/uploads/2024/05/traje-tipico-de-guatemala-hupil-corte-y-faja-tamano-adulto-multicolor-negro-amarillo-producto-estilo-1002-foto3.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (117,'caites de cuero hechos a mano','caites de cuero hechos a mano',137,7,'https://img.pacifiko.com/PROD/resize/1/500x500/ZjE4Y2Q3YW.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (118,'jarro de barro artesanal','jarro de barro artesanal',100,14,'https://m.media-amazon.com/images/I/91S5RgC56zL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (119,'comal de barro tradicional','comal de barro tradicional',133,17,'https://m.media-amazon.com/images/I/61estAhhZ8L._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (120,'olla de barro grande','olla de barro grande',244,4,'https://lacaceroladebarro.com/wp-content/uploads/2019/03/Olla-de-barro-grande-garbancera-12-430x430.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (121,'mascara de madera tallada','mascara de madera tallada',226,15,'https://molycata.com/wp-content/uploads/Vaca_flequillo_1c_900px.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (122,'juguete de madera artesanal','juguete de madera artesanal',92,18,'https://i.pinimg.com/736x/75/06/0a/75060a4ec228ce8e9a11f1b7f2496e62.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (123,'camino de mesa bordado','camino de mesa bordado',373,20,'https://image.made-in-china.com/202f0j00mYwqkIBcZpzT/Factory-Glitter-Sequins-Embroidered-Fabric-Christmas-Pattern-Tablecloth-Factory-Table-Runner.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (125,'tapete tejido artesanal','tapete tejido artesanal',130,17,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTBBYOksUTGIOJT75QMqpJhe6WgyZBila_Hmg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (126,'dije de jade natural','dije de jade natural',151,5,'https://m.media-amazon.com/images/I/61B6tIHNU-L._AC_UY1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (127,'pulsera de jade ron rojo autentico','pulsera de jade ron rojo autentico',219,6,'https://quetzam.mx/cdn/shop/files/4_60c8a538-9ddf-4d06-8293-681a31f843ca.jpg?v=1772734454&width=720');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (129,'canillitas de leche dulce','canillitas de leche dulce',264,18,'https://walmartgt.vtexassets.com/arquivos/ids/547628/69759_01.jpg?v=638557363390700000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (130,'cocadas artesanales','cocadas artesanales',253,5,'https://m.media-amazon.com/images/I/71TFxVjYMEL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (131,'pepitorias tradicionales','pepitorias tradicionales',129,7,'https://dulcessantodomingo.com/wp-content/uploads/2023/07/Barra-de-Ajonjoli-1-300x300.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (133,'higos en miel caseros','higos en miel caseros',163,16,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTlQYJ6uoElDOdqiswCPzM0vu6L4a5xAfFwBw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (134,'ayote en dulce mermelada tradicional','ayote en dulce mermelada tradicional',285,11,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTV-1gXco8sIao5QidVGT9lPxvH5FEAC11ehw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (135,'panecillos de maiz ','panecillos de maiz ',395,17,'https://m.media-amazon.com/images/I/71SUH3+copL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (136,'mazapan de pepita','mazapan de pepita',172,12,'https://yucatan.travel/wp-content/uploads/2022/10/365-sabores-en-yucata%CC%81n-Zapotitos-de-pepita-de-calabaza.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (137,'cajeta de leche artesanal','cajeta de leche artesanal',80,7,'https://recetasdecocina.elmundo.es/wp-content/uploads/2022/04/dulce-de-leche-casero.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (138,'alegrias de amaranto','alegrias de amaranto',264,13,'https://m.media-amazon.com/images/I/81W+zbfJErL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (139,'tortrix sabor limon','tortrix sabor limon',299,17,'https://walmartgt.vtexassets.com/arquivos/ids/492811/Unidad-Tortrix-Limon-38gr-1-66320.jpg?v=638445589941730000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (140,'disfraz halloween bruja nina','disfraz halloween bruja nina',238,5,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTm9h8Wn9Tvm3P6HgOUsQknI5JVeO-r7pYNiw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (141,'disfraz halloween vampiro hombre','disfraz halloween vampiro hombre',399,7,'https://static1.funidelia.com//518996-f4_list/disfraz-de-conde-dracula-para-hombre-talla-grande.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (142,'disfraz halloween zombie adulto','disfraz halloween zombie adulto',151,18,'https://m.media-amazon.com/images/I/718v79y1J3L._AC_UY1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (143,'disfraz halloween calabaza bebe','disfraz halloween calabaza bebe',184,20,'https://www.disfracesantifaz.com/6296-large_default/disfraz-de-calabaza-para-bebe.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (145,'disfraz halloween esqueleto nino','disfraz halloween esqueleto nino',389,18,'https://m.media-amazon.com/images/I/615zRtW6cIL._AC_SL1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (146,'disfraz halloween diablo rojo','disfraz halloween diablo rojo',191,15,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSsdzb6Q5B2VhQGkFdkNBPCiAbfEZ0H3JYxUw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (147,'disfraz halloween momia adulto','disfraz halloween momia adulto',356,9,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTBj8goEKyrHUPChkP975fmS6hfCOZBNUXkUQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (149,'disfraz halloween pirata hombre','disfraz halloween pirata hombre',350,4,'https://images.halloweencostumes.com.mx/products/1600/1-2/disfraz-de-pirata-asesino-adulto.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (150,'disfraz halloween ninja nino','disfraz halloween ninja nino',264,6,'https://www.dondisfraz.com/cdn/shop/products/disfraz-de-ninja-luchador-infantil_1_jpg-315496.jpg?v=1691655597&width=1206');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (152,'disfraz halloween princesa nina','disfraz halloween princesa nina',119,9,'https://img.pacifiko.com/PROD/resize/1/500x500/ZTRiZDY4MT.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (153,'disfraz halloween hada magica','disfraz halloween hada magica',268,10,'https://m.media-amazon.com/images/I/61iDr6mVQzL._AC_UY1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (154,'disfraz halloween doctor nino','disfraz halloween doctor nino',175,11,'https://m.media-amazon.com/images/I/7147WsHcMzL._AC_SL1500_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (155,'disfraz halloween policia nino','disfraz halloween policia nino',229,12,'https://img.pacifiko.com/PROD/resize/1/500x500/NDM1OWE1Nz.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (156,'disfraz halloween bombero nino','disfraz halloween bombero nino',246,11,'https://m.media-amazon.com/images/I/71XRK536J3L._AC_UY1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (158,'disfraz halloween dinosaurio verde','disfraz halloween dinosaurio verde',226,8,'https://img.pacifiko.com/PROD/resize/1/500x500/MjQ4NDIzZW.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (159,'disfraz halloween unicornio nina','disfraz halloween unicornio nina',386,5,'https://static1.funidelia.com/497176-f6_big2/disfraz-de-unicornio-para-nina-.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (160,'Perfume Odyssey Aqua Eau de Parfum para Hombre - 100 ml','Edición Aqua de Odyssey por Ejército es una fragancia Woody Aromatic para hombres. Edición Aqua de Odyssey se lanzó en 2023. Las notas altas son naranja, pomelo y artemisia; las notas medias son menta y lavanda; las notas bajas son ambroxano, ciprés y pachulí.',132,8,'https://fimgs.net/mdimg/perfume-thumbs/dark-375x500.83134.avif');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (161,'Louis Vuitton Symphony','Symphony por Luis Vuitton es una fragancia cítrica para mujeres y hombres. Sinfonía se lanzó en 2021. La nariz detrás de esta fragancia es Jacques Cavallier Belletrud. La fragancia incluye pomelo, bergamota y jengibre.',180,14,'https://fimgs.net/mdimg/perfume-thumbs/dark-375x500.68357.avif');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (162,'Afternoon Swim','Afternoon Swim por Luis Vuitton es una fragancia cítrica para mujeres y hombres. Nadar por la tarde Se lanzó en 2019. La nariz detrás de esta fragancia es Jacques Cavallier Belletrud. La fragancia incluye mandarina, naranja siciliana, bergamota, ámbar gris y jengibre.',295,12,'https://fimgs.net/mdimg/perfume-thumbs/dark-375x500.53947.avif');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (163,'Odyssey Mandarin Sky Eau de Parfum','Mandarin Sky una fragancia cautivadora diseñada específicamente para hombres. Esta fragancia es una adición fresca al mercado, habiendo hecho su debut en 2023. En la parte superior de este viaje aromático, encontrarás una deliciosa mezcla de naranja mandarina, naranja, azafrán y salvia.',1315,13,'https://cdn.pacifiko.com/image/cache/catalog/p/B0CN46S54X-500x500.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (164,'Hawas Perfume Tropical Eau de Parfum para Hombre - 100 ml','Rasasi Hawas Tropical Eau de Parfum para Hombre es un aroma fresco y vibrante inspirado en la esencia de las aventuras tropicales. Se abre con notas energizantes de hoja de higuera, agua de coco y jengibre, lo que conduce a un corazón de coco, higo y menta. La fragancia se asienta en una base cálida de haba tonka, almizcle y sándalo. Perfecto para el uso diario, este Eau de Parfum de larga duración ofrece un aroma refrescante y seguro con cada spray.',1339,11,'https://img.pacifiko.com/PROD/resize/1/1000x1000/B0FDH5ZRDM.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (165,'Hawas Ice - 100 ml','Perfume para Hombre Hawas Ice, ideal para calor, uno de los mejores de la línea.',587,4,'https://img.pacifiko.com/PROD/resize/1/1000x1000/B0CKM2SSK3.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (166,'Amber Oud Aqua Dubai Eau de Parfum para Hombre - 100 ml','Sumérgete en el lujo con Amber Oud - Aqua Dubai de Al Haramain. Este spray Extrait De Parfum de 3.33oz para hombre combina notas acuáticas frescas con tonos ámbar cálido y amaderado. Perfecto para uso diurno o nocturno, ofrece un aroma cautivador y duradero que irradia elegancia y sofisticación. Abraza el espíritu de Dubai con esta fragancia audaz y refrescante.',1389,14,'https://img.pacifiko.com/PROD/resize/1/1000x1000/B0D9B6Y4FX.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (167,'Eros Eau de Parfum 200 ml','Versace Eros colonia para hombres es una fragancia audaz y fresca inspirada en el dios mitológico griego que pudo enamorar a la gente. Eros era un símbolo de amor y todo lo que lo rodea. Así que la colonia Versace Eros es el aroma perfecto para el hombre que es poderoso, sensual y apasionado y realmente captura el amor, la pasión y el deseo por el que es conocido su homónimo celestial. La fragancia es capaz de permitir que esa sensación se transmita gracias a una familia de fragancias llena de notas cálidas y picantes que la hacen mejor aplicada en primavera y verano.',993,6,'https://img.pacifiko.com/PROD/resize/1/1000x1000/B09HXZ84SJ.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (168,'Eros Flame Eau de Parfum 100 ml','Eros Flame de Versace es una fragancia de la familia olfativa Amaderada',670,12,'https://img.pacifiko.com/PROD/resize/1/1000x1000/B0C3G31F47.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (169,'Odyssey Mega','Apertura refrescante: bergamota, enebro, jengibre y menta proporcionan una introducción vibrante y enérgica.',897,10,'https://img.pacifiko.com/PROD/resize/1/1000x1000/B0CGDQKQDJ.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (170,'Álbum Oficial Coleccionable TAPA BLANDA + Caja de 104 Sobres - Copa Mundial de la FIFA 2026','El álbum Panini 2026 destaca por su diseño vanguardista que rinde homenaje a la diversidad cultural de Norteamérica.',1174,15,'https://img.pacifiko.com/PROD/resize/1/1000x1000/OGM0NDhlOG_834.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (171,'Uomo Born In Roma Intense Eau de Parfum para Hombre - 50 ml','Esta fragancia Fougere Ambery tiene una mezcla de infusión de vainilla bourbon, lavandina, vetiver ahumado',1481,19,'https://img.pacifiko.com/PROD/resize/1/1000x1000/B0BZ8FFPQL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (172,'Le Male Elixir 75 ml','Con el torso resplandeciente, su perfume intenso para hombre se envuelve en sex-appeal hasta la adicción, mientras que el oro estriado de sus músculos salientes te hace derretir de deseo.',1292,4,'https://img.pacifiko.com/PROD/resize/1/1000x1000/B0C5RWQHBY.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (173,'Armani beauty - Stronger With You Absolutely Parfum - 50 ml','Perfume ideal para ocasiones especiales. 50ml',733,14,'https://img.pacifiko.com/PROD/resize/1/1000x1000/B08WRLF7RG.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (175,'Perfume Pour Homme - 100 ml','Versace Pour Homme de Versace es una fragancia de la familia olfativa Aromática Fougère para Hombres.',386,4,'https://img.pacifiko.com/PROD/resize/1/1000x1000/NDJmN2Q1Yz.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (379,'Porta tarjetas','Porta tarjetas',152,14,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQNHDhgSrwk9GtuUkA6PaVIpe6WIS5ECtKssw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (380,'Funda para celular','Funda para celular',713,13,'https://malakcolombia.com/cdn/shop/articles/IMG_3475.jpg?v=1739408916');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (381,'Correa para reloj','Correa para reloj',924,12,'https://m.media-amazon.com/images/I/51R8kM53ggL._AC_UY1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (382,'Llavero metálico','Llavero metálico',282,11,'https://cuerosvelezgt.vtexassets.com/arquivos/ids/286491/1016869-02-01-Llavero-Mosqueton-de-cuero.jpg?v=637914354687500000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (383,'Estuche para gafas','Estuche para gafas',952,6,'https://demuseo.com/wp-content/uploads/2020/05/24558.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (384,'Guantes ligeros','Guantes ligeros',1539,11,'https://m.media-amazon.com/images/I/61I7+aX7vbL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (385,'Cinturón elástico','Cinturón elástico',1333,17,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTK-YKaoCn4Ru7GQ-jsItnR_mpkKsqZnflQUA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (386,'Organizador de cables','Organizador de cables',956,4,'https://img.pacifiko.com/PROD/resize/1/500x500/MDVlOWNjOD.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (387,'Funda para laptop','Funda para laptop',1225,9,'https://www.radioshackla.com/media/catalog/product/2/6/2605148_01_zvmwmnxjozzslzfu.jpg?optimize=medium&bg-color=255,255,255&fit=bounds&height=700&width=700&canvas=700:700');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (389,'Cadena para gafas','Cadena para gafas',794,15,'https://www.seabelt.co/cdn/shop/files/9BD3351D-4185-4397-9B76-AC5A0C4C3A99_b63257a2-e8c1-4fd2-9e72-1dc7f884ac40.jpg?v=1743093091&width=1080');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (391,'Protector de pantalla','Protector de pantalla',1041,20,'https://topmovil.com.gt/cdn/shop/files/13-12-000019.jpg?v=1773540111&width=533');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (392,'Clip para billetes','Clip para billetes',861,6,'https://m.media-amazon.com/images/I/41VjE13mLwL._AC_SY1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (393,'Mini espejo portátil','Mini espejo portátil',1049,5,'https://m.media-amazon.com/images/I/61cUFXVnD+L._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (394,'Organizador de llaves','Organizador de llaves',401,12,'https://m.media-amazon.com/images/I/61T0-jFAXtL._AC_UF1000,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (396,'Soporte para tarjetas adhesivo','Soporte para tarjetas adhesivo',1155,10,'https://m.media-amazon.com/images/I/61Cc-8LZO9L._AC_UY1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (397,'Bolsa reutilizable plegable','Bolsa reutilizable plegable',900,17,'https://image.made-in-china.com/202f0j00DMIhzQtCOogS/Custom-210d-Polyester-Foldaway-Tote-Bag-Reusable-Shopping-Bag-Fold-Into-Drawstring-Pouch.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (398,'Cubre mochila impermeable','Cubre mochila impermeable',301,11,'https://m.media-amazon.com/images/I/61Mk6FClpRL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (400,'Mancuernas','Mancuernas',704,6,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQflFE5cUwLdMOgA8vMCjHimm8i4ZbEA4V1rw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (401,'Banda elástica de resistencia','Banda elástica de resistencia',1404,11,'https://media.falabella.com/falabellaCO/122225968_01/w=1500,h=1500,fit=cover');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (403,'Botella deportiva','Botella deportiva',1472,11,'https://sears.com.gt/wp-content/uploads/imgSears/423891.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (404,'Guantes de gimnasio','Guantes de gimnasio',657,18,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSK21aQVew4WLUBXO0GROdAEWjScGYxCauA8A&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (405,'Rodillera','Rodillera',1383,15,'https://walmartgt.vtexassets.com/arquivos/ids/800462/61531_01.jpg?v=638809764123230000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (406,'Tobillera','Tobillera',647,5,'https://cemacogtb2b.vtexassets.com/arquivos/ids/173278/945590_1.jpg?v=638493637588200000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (407,'Rueda abdominal','Rueda abdominal',196,10,'https://m.media-amazon.com/images/I/71ystlkYtLL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (408,'Banda para estiramientos','Banda para estiramientos',124,13,'https://m.media-amazon.com/images/I/812Wfrggi6L.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (409,'Comba ajustable','Comba ajustable',737,14,'https://image.made-in-china.com/202f0j00VmGiIoPqChcH/Aolikes-High-Fast-Speed-Rope-for-Sports-Adjustable-Jumping-Rope-Skipping-Rope.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (410,'Cinturón de entrenamiento','Cinturón de entrenamiento',662,13,'https://m.media-amazon.com/images/I/81hMOiJZEFL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (411,'Muñequeras deportivas','Muñequeras deportivas',1296,16,'https://m.media-amazon.com/images/I/A1y02SS27WL._AC_SL1500_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (412,'Chaleco con peso','Chaleco con peso',573,18,'https://m.media-amazon.com/images/I/61fA50BaxmL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (413,'Step para aeróbicos','Step para aeróbicos',601,5,'https://xtremesport.com.pe/1241-large_default/step-aerobic-2-niveles.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (414,'Bloques de yoga','Bloques de yoga',825,6,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRlBY8CvCLUzk5noBjZuFBiS6RQ-e3I82C7Fw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (415,'Banda de suspensión','Banda de suspensión',1507,5,'https://img.pacifiko.com/PROD/resize/0/500x500/IA9940-1000X1000-5.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (416,'Disco deslizante','Disco deslizante',574,13,'https://http2.mlstatic.com/D_NQ_NP_649447-MLV46755275619_072021-O.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (417,'Cuerda de batalla','Cuerda de batalla',1393,11,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQS8T8lL2PmYFOWqTqQXJOLcQDMnFAifXgQnQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (419,'regalo dia de la madre caja sorpresa','regalo dia de la madre caja sorpresa',1272,8,'https://i.pinimg.com/736x/3f/49/8a/3f498a42c851dfacb7152153ba1e73b3.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (420,'taza personalizada feliz dia mama','taza personalizada feliz dia mama',651,5,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTuU-pxflZoedKeC2riNnu6U-YeEjauLeVKSA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (421,'collar elegante para mama','collar elegante para mama',531,14,'https://luxurylove.store/cdn/shop/products/Amimamaretocada.png?v=1723578274&width=1080');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (423,'perfume floral mujer','perfume floral mujer',238,8,'https://img.asmedia.epimg.net/resizer/v2/BITAA57MZND5VBHCH5U4X5UP4I.jpg?auth=c101b4441841e1eef0d7bfaf466187c0e877526485d892f82a2e20cf022d707c&width=1200&height=1200&focal=279%2C291');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (425,'kit spa relajante mama','kit spa relajante mama',183,16,'https://m.media-amazon.com/images/I/71jaQIRfXBL._AC_UF1000,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (426,'vela aromatica decorativa','vela aromatica decorativa',1390,13,'https://m.media-amazon.com/images/I/71ouwmtQvUL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (427,'libro motivacional para mujer','libro motivacional para mujer',944,4,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTYlfJrwUl4jOmYcALpen7eoBrCMQLVjKIw5g&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (428,'plantas decorativas hogar','plantas decorativas hogar',897,7,'https://content.elmueble.com/medio/2023/01/30/35-plantas-de-interior-resistentes_00000000_85b501da_230130171349_900x900.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (430,'joyero organizador','joyero organizador',886,9,'https://m.media-amazon.com/images/I/71uIMEHEn-L.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (431,'reloj femenino elegante','reloj femenino elegante',258,12,'https://m.media-amazon.com/images/I/61-QkjYk+EL._AC_UY1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (432,'set maquillaje profesional','set maquillaje profesional',794,15,'https://m.media-amazon.com/images/I/71yNjFCXn4L.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (433,'secadora de cabello profesional','secadora de cabello profesional',564,4,'https://oechsle.vteximg.com.br/arquivos/ids/16842749-1000-1000/Secador-Remington-Silk-Profesional-AC9096-Rojo-2400-Watts.jpg?v=638362972351730000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (434,'plancha para cabello','plancha para cabello',343,11,'https://m.media-amazon.com/images/I/61QXOU9OERL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (435,'ropa casual femenina','ropa casual femenina',336,14,'https://www.altonivel.com.mx/assets/images/Estructura_V2/Estilo_de_vida/Tendencias/look-casual.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (436,'zapatos elegantes mujer','zapatos elegantes mujer',295,18,'https://jeanpierre.com.mx/cdn/shop/articles/mama6.jpg?v=1745970109');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (437,'kit cocina para mama','kit cocina para mama',1242,15,'https://m.media-amazon.com/images/I/71u779ZVdeL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (438,'chocolates finos regalo','chocolates finos regalo',1103,10,'https://static.regalador.com/es//wp-content/uploads/sites/1/nggallery/choco-mama-supermama-utopick/choco-mama-supermama-utopick-02.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (439,'kit herramientas para papa','kit herramientas para papa',1092,19,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTwXpbCC75HyxCPK4eeHKY6UUbcehCQ-2XSQQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (440,'reloj elegante masculino','reloj elegante masculino',416,19,'https://m.media-amazon.com/images/I/51bL7Q7pShL._AC_UY1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (441,'cartera de cuero para hombre','cartera de cuero para hombre',1232,16,'https://m.media-amazon.com/images/I/71Fh37RZIuL._AC_UY1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (442,'perfume masculino clasico','perfume masculino clasico',1144,16,'https://hips.hearstapps.com/hmg-prod/images/home-1615462728.jpg?crop=0.502xw:1.00xh;0.450xw,0&resize=640:*');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (443,'set parrilla bbq','set parrilla bbq',1440,16,'https://m.media-amazon.com/images/I/81hNG1e1Q5L._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (444,'taza personalizada mejor papa','taza personalizada mejor papa',1439,14,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRQO6LjckXjdwAbMwSP1gSe6LgbB2AqkLIuvw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (445,'camisa formal hombre','camisa formal hombre',749,20,'https://m.media-amazon.com/images/I/61YYSrJ15+L._AC_UY1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (447,'kit afeitado profesional','kit afeitado profesional',405,14,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR-SCMzbOC1AYSYw67qZwy4wmAlD19nMWlB-Q&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (448,'lentes de sol hombre','lentes de sol hombre',862,12,'https://m.media-amazon.com/images/I/51gHp+W2F6L._AC_UY1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (449,'cinturon cuero masculino','cinturon cuero masculino',1150,4,'https://m.media-amazon.com/images/I/61HNxJOZ1ZL._AC_UY1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (451,'audifonos bluetooth','audifonos bluetooth',925,9,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTinodzzsecFux6qjfBV_i0FC_y7vyKT8cNiw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (452,'termo acero inoxidable','termo acero inoxidable',1266,12,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQnU8HC42lsldYjMOhEEKaF7m65RdmaxV0NSA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (453,'kit cerveza artesanal','kit cerveza artesanal',723,9,'https://brewmonkeykit.com/wp-content/uploads/2024/04/Kit-de-Elaboracion-de-Cerveza-%E2%80%93-Completo-Weizen.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (455,'silla reclinable descanso','silla reclinable descanso',501,6,'https://m.media-amazon.com/images/I/71nNUrM6sPL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (456,'libro motivacional hombre','libro motivacional hombre',282,13,'https://m.media-amazon.com/images/I/717D4L1swsL._AC_UF1000,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (457,'camiseta casual papa','camiseta casual papa',1242,17,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRRvwzOUeHwKR-uUItYp-HLojWMx3i8LdbpRg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (458,'radio portatil bluetooth','radio portatil bluetooth',1545,9,'https://m.media-amazon.com/images/I/71E27zcK6gS._AC_UF1000,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (459,'juguete educativo infantil','juguete educativo infantil',983,18,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTNBEwceuj3Wzm1YRSxQ_eWi2OvdEa-0Q48Yw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (461,'muñeco de accion superheroe','muñeco de accion superheroe',1409,8,'https://m.media-amazon.com/images/I/819WZs72CvL._AC_SL1500_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (462,'lego bloques de construccion','lego bloques de construccion',1354,20,'https://img.pacifiko.com/PROD/resize/2/500x500/YTU3NGE0OW_1.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (463,'rompecabezas didactico','rompecabezas didactico',1251,9,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRkwJddg3i18pyXInzlS4ghAiDUngx0J9QwWQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (464,'bicicleta infantil','bicicleta infantil',847,13,'https://elektragt.vtexassets.com/arquivos/ids/202539/99005375_01.jpg?v=638887332130670000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (465,'patineta para niño','patineta para niño',338,14,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSoy8XpTAjV0PBUYqyfwvDZmyGVqD13GeoKaw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (466,'pelota de futbol infantil','pelota de futbol infantil',1217,6,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRg-2qfaMacPzwiBAY8YmyRGp74PkIl-MXKdQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (467,'videojuego infantil','videojuego infantil',526,12,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS4N01c9bQY6FG036iCn6XAS28_nuu2qNL96Q&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (468,'tablet educativa niños','tablet educativa niños',1271,9,'https://img.pacifiko.com/PROD/resize/1/1000x1000/NDg1NDRhNG_2_281.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (469,'libro cuentos infantiles','libro cuentos infantiles',427,7,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT4ElbiNK_jw3xGqDPtrq5Fv_0GZ6t7IUZYNQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (470,'mochila escolar niño','mochila escolar niño',1592,20,'https://backoffice.max.com.gt/media/catalog/product/d/8/d8d820b97a38f918.jpg?optimize=high&fit=bounds&height=&width=');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (472,'kit dibujo y pintura','kit dibujo y pintura',1347,8,'https://panafargo.com/wp-content/uploads/2024/08/Kit-De-Arte-Infantil-Con-168-Piezas-Para-Nino-Y-Nina-Abriendo-Nino-Rosa.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (473,'disfraz superheroe niño','disfraz superheroe niño',201,19,'https://img.freepik.com/foto-gratis/ninos-superheroes-superpoderes_53876-138171.jpg?semt=ais_hybrid&w=740&q=80');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (475,'dinosaurios juguete set','dinosaurios juguete set',1583,4,'https://walmartgt.vtexassets.com/arquivos/ids/876540/97522_01.jpg?v=638932176390600000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (476,'robot juguete interactivo','robot juguete interactivo',1542,6,'https://m.media-amazon.com/images/I/71gw6P-+KcL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (477,'juego de mesa infantil','juego de mesa infantil',643,19,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQU0GyXA4k7tCbtlXlO9DHSubU86UDbHz0Y0A&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (479,'decoracion calaveras coloridas','decoracion calaveras coloridas',864,16,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQGnlEm2DNC4ncqRBbZfAW2F4AY0Pibo41W-w&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (480,'set de altar dia de muertos completo',' set de altar dia de muertos completo',880,19,'https://mexicanmademeatless.com/wp-content/uploads/2025/10/how-to-make-a-dia-de-los-muertos-altar.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (481,'velas decorativas tradicionales','velas decorativas tradicionales',227,12,'https://m.media-amazon.com/images/I/91FwyrjngbL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (483,'pan de muerto tradicional','pan de muerto tradicional',478,12,'https://i.blogs.es/cbe369/copia-de-portada-9-/1200_630.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (484,'calaveritas de azucar','calaveritas de azucar',1352,8,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRVSVSFUWkIBgElyQpAkHx238oNdGQFzMaW2Q&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (485,'figuras catrina decoracion','figuras catrina decoracion',525,10,'https://m.media-amazon.com/images/I/61Cso3Nkj0L._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (487,'disfraz catrina mujer','disfraz catrina mujer',479,9,'https://m.media-amazon.com/images/I/813ePD+0L+L._AC_UY1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (297,'Altavoz inteligente mini','Altavoz inteligente mini',886,9,'https://fp.uoc.fje.edu/content/dam/studies/marqueting/imatges/blog-fp/pexels-caio-1279365-1.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (298,'Kit de robótica básica','Kit de robótica básica',873,5,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSZviQk2jDYvP9j86OlWia1c8vmHbFh-8mSGA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (299,'Martillo de carpintero','Martillo de carpintero',196,16,'https://img.pacifiko.com/PROD/resize/0/1000x1000/51-271%20(2).jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (300,'Destornillador plano','Destornillador plano',1043,4,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTKRb7k42OnqbBM-D3_LIq3ZYaDb6v0zKtpRA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (301,'Destornillador estrella','Destornillador estrella',406,17,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRWxKEoPChWKdvXGzCy3ZEgk55WnKXROg1gbg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (302,'Llave inglesa ajustable','Llave inglesa ajustable',1281,5,'https://m.media-amazon.com/images/I/51vKZEdy9TL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (303,'Alicate universal','Alicate universal',1001,19,'https://construfacil.vtexassets.com/arquivos/ids/158862-800-auto?v=638037514481100000&width=800&height=auto&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (304,'Sierra manual','Sierra manual',1310,16,'https://cdn.kemik.gt/2023/07/5541705-EXTOL-1200X1200-1.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (305,'Taladro eléctrico','Taladro eléctrico',883,20,'https://www.hanchuantools.com/wp-content/uploads/2024/08/HCC-6107A-2024-08-15_09-49-51_626183-1024x828.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (306,'Nivel de burbuja','Nivel de burbuja',1142,9,'https://media.kleintools.io/images/original/klein/935l_b.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (307,'Cinta métrica','Cinta métrica',771,12,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTGCbWdGDezcwjAGh7pIGkDQapG3svmHs49zg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (308,'CÃºter retráctil','CÃºter retráctil',382,19,'https://elarenal.com.gt/cdn/shop/products/hm_42920_e2778eaa-a984-402e-bbc0-02575eb5940b.jpg?v=1627792284');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (309,'Llave Allen (juego)','Llave Allen (juego)',1351,16,'https://seir.com.gt/wp-content/uploads/2024/03/ALL-10P-P.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (311,'Pinzas de presión','Pinzas de presión',1285,17,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRxuCZwTulZ2aYVnqSUu9SlWruilRXfFShzKQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (312,'Sierra caladora','Sierra caladora',684,19,'https://seir.com.gt/wp-content/uploads/2022/03/CALA-A4.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (314,'Lijadora eléctrica','Lijadora eléctrica',865,5,'https://seir.com.gt/wp-content/uploads/2021/11/LIOR-1-3P4.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (315,'Multímetro digital','Multímetro digital',1545,14,'https://ferreteriavidri.com/images/items/large/83526.jpg?v=6853');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (316,'Prensa en C','Prensa en C',1563,16,'https://gt.epaenlinea.com/media/catalog/product/cache/7ef93ababdbb898b8ca22b335822a42b/6/8/6857cbe7-f72c-40aa-a788-e4a138058c95.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (317,'Escuadra metálica','Escuadra metálica',396,6,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRvZJlxI_8vA4DXyBRyv7CMYReP0PUO8VtwqQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (319,'Remachadora manual','Remachadora manual',1237,20,'https://oxdea.gt/wp-content/uploads/2024/08/BK-1791.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (320,'Pistola de silicona','Pistola de silicona',357,6,'https://nusac.com/wp-content/uploads/2019/09/destacada-pistola-silicona-rec.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (321,'Compresor de aire','Compresor de aire',731,15,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTassj6iJLoDG2KAbYQTLbrvtmPQyXKTvJMEw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (323,'Extractor de tornillos','Extractor de tornillos',751,7,'https://seir.com.gt/wp-content/uploads/2022/05/EXT-5E1.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (324,'Sierra circular','Sierra circular',1147,14,'https://seir.com.gt/wp-content/uploads/2022/05/SICI-4-1-2A.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (325,'Cepillo manual','Cepillo manual',1373,8,'https://i0.wp.com/ferromaya.com.gt/wp-content/uploads/2026/01/01-cepillo-para-carpinteria-manual-para-madera-truper-precio-guatemala-no-5-base-lisa-12012-cepilladora-sepillo-sepillo.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (326,'Formón de carpintero','Formón de carpintero',440,13,'https://construfacil.vtexassets.com/arquivos/ids/158400/6030-5035.jpg?v=637849963204300000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (327,'Tenaza','Tenaza',933,19,'https://repuestosacquaroni.com/wp-content/uploads/2020/08/tenaza8.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (328,'Martillo de goma','Martillo de goma',1503,8,'https://cemacogt.vtexassets.com/arquivos/ids/751694/955096_2.jpg?v=638565269711630000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (329,'Papas fritas clásicas','Papas fritas clásicas',261,16,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQFbPXtCoFO5BK7iWjidG-mKLwAH2zuj46BMg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (330,'Palomitas de maíz','Palomitas de maíz',886,6,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR59X0t6njWMvI9-FnBGDaKg87XOZKuBfsWAQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (331,'Galletas de chocolate','Galletas de chocolate',1068,7,'https://walmartcr.vtexassets.com/arquivos/ids/1033542-800-450?v=639010779055200000&width=800&height=450&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (332,'Barra de granola','Barra de granola',1142,12,'https://d31f1ehqijlcua.cloudfront.net/n/d/9/d/0/d9d0a5b3f2f893f3b4240fe35b49b4324bf03c05_SnacksBars_6926_01.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (334,'Nachos con queso','Nachos con queso',1353,16,'https://res.cloudinary.com/riqra/image/upload/w_656,h_656,c_limit,q_auto,f_auto/v1763043615/sellers/aje-nicaragua/products/ngvyuhx1hwliip7yawzp.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (335,'Gomitas dulces','Gomitas dulces',1598,11,'https://m.media-amazon.com/images/I/51n4Rjxd79L._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (337,'Papas onduladas','Papas onduladas',1462,18,'https://walmartgt.vtexassets.com/arquivos/ids/670305/7593_01.jpg?v=638666330139900000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (338,'Chips de plátano','Chips de plátano',1506,19,'https://walmartgt.vtexassets.com/arquivos/ids/690807/73805_01.jpg?v=638682422937530000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (339,'Pala de jardinería','Pala de jardinería',1268,11,'https://torotrac.com/cdn/shop/products/PS0001108-1-Palas-Jardin_1200x1200.jpg?v=1670929642');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (340,'Rastrillo','Rastrillo',1506,8,'https://seir.com.gt/wp-content/uploads/2022/06/R-12MP-300x300.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (341,'Tijeras de podar','Tijeras de podar',680,8,'https://seir.com.gt/wp-content/uploads/2022/03/T-17.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (343,'Manguera de riego','Manguera de riego',1504,20,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRdSk9jnzznHhlQej2TcXsq1VjpaVN7ZLDI6g&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (344,'Guantes de jardinería','Guantes de jardinería',772,14,'https://ferreteriavidri.com/images/items/large/164511.jpg?v=6854');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (346,'Semillas variadas','Semillas variadas',374,15,'https://m.media-amazon.com/images/I/91unvlXcIkL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (347,'Abono orgánico','Abono orgánico',926,19,'https://www.biofertilvital.com/wp-content/uploads/2025/05/Abono-Organico-Jardin.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (348,'Cortacésped manual','Cortacésped manual',1230,20,'https://gt.epaenlinea.com/media/catalog/product/cache/7ef93ababdbb898b8ca22b335822a42b/c/9/c9008884-430f-4376-a086-334d42676cb1.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (350,'Carretilla','Carretilla',1277,19,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSxiKQHmq3hyDO0VQHsJGqjblB91qagM1xYlQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (351,'Aspersor de riego','Aspersor de riego',588,6,'https://cemacogt.vtexassets.com/arquivos/ids/3054841/884173_9.jpg?v=639082262668000000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (352,'Fertilizante líquido','Fertilizante líquido',553,8,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSa-JZBtnEYQKpOvNpzTtNpZcVWrtbPapwbIA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (353,'Maceta colgante','Maceta colgante',988,17,'https://m.media-amazon.com/images/I/61SpwCE9lML._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (354,'Podadora eléctrica','Podadora eléctrica',1098,15,'https://media.falabella.com/sodimacCO/771239_02/w=1500,h=1500,fit=cover');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (355,'Tierra para macetas','Tierra para macetas',655,7,'https://terrafertil.com/imagenes/productos/jardin_enmiendas/tierra_fertil_grande.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (356,'Estacas para plantas','Estacas para plantas',1119,11,'https://i5.walmartimages.com/asr/7150c635-0975-4e06-90fc-f3436cee531a.cde7eee3b2480c9e01413dbdb24c2702.jpeg?odnHeight=612&odnWidth=612&odnBg=FFFFFF');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (357,'Malla de sombreo','Malla de sombreo',202,13,'https://image.made-in-china.com/202f0j00ikGuBjrWbYoN/High-Quality-HDPE-Garden-Green-Roof-Shade-Netting.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (358,'Kit de herramientas de jardín','Kit de herramientas de jardín',1230,13,'https://m.media-amazon.com/images/I/71486pHRWYL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (359,'Pelota saltarina','Pelota saltarina',769,17,'https://www.wondertoys.com.gt/wp-content/uploads/2025/12/WT3056-MD-3353.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (360,'Muñeco interactivo','Muñeco interactivo',708,17,'https://m.media-amazon.com/images/I/81taCcHLqKL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (361,'Carro de fricción','Carro de fricción',729,16,'https://sears.com.gt/wp-content/uploads/imgSears/399200-3.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (362,'Laberinto de canicas','Laberinto de canicas',918,7,'https://m.media-amazon.com/images/I/81f0rpm6ZzL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (363,'Set de slime','Set de slime',1103,17,'https://img.pacifiko.com/PROD/resize/1/500x500/YmZmNDU3OD.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (364,'Peluche musical','Peluche musical',386,8,'https://m.media-amazon.com/images/I/71wLzz+2JqL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (366,'Pistola de burbujas','Pistola de burbujas',727,17,'https://walmartgt.vtexassets.com/arquivos/ids/493770/Mega-Lanzador-De-Burbujas-Play-Day-1-65045.jpg?v=638445913560770000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (367,'Set de doctor','Set de doctor',988,13,'https://img.pacifiko.com/PROD/resize/1/500x500/MzhjMmYzOW.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (369,'Drone mini de juguete','Drone mini de juguete',1420,13,'https://m.media-amazon.com/images/I/71m3XI6vkwL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (370,'Figuras coleccionables anime','Figuras coleccionables anime',879,14,'https://image.made-in-china.com/202f0j00KAOiUoSySrpW/Hot-Selling-Action-Doll-Toys-Anime-PVC-Collectible-Figures-Custom-OEM-ODM-Toy-Figure-Plastic-Cartoon-Mini-Animal-Action-Figure.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (372,'Scooter infantil','Scooter infantil',1009,6,'https://compraloencasa.com/cdn/shop/files/2_f4f8182e-2f65-4565-9f71-907d4208316b.jpg?v=1732319076&width=1445');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (373,'Trompo','Trompo',1313,15,'https://m.media-amazon.com/images/I/71ftALwo1dL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (374,'Set de pintura infantil','Set de pintura infantil',764,11,'https://image.made-in-china.com/202f0j00rqHkhAsIfEon/42PCS-Drawing-Art-Set-in-Plastic-Box-for-Kids-and-Students.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (376,'Helicóptero a control remoto','Helicóptero a control remoto',1517,12,'https://i5.walmartimages.com/seo/Carevas-RC-Helicopter-Remote-Control-Helicopter-Mini-RC-Toy-Gift-for-Kids-Adults-Blue_83ff5704-dd46-42c3-a50f-dacb52e79259.e5d812d703a716aa024154cac863ee6e.jpeg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (377,'Kit de experimentos','Kit de experimentos',1415,6,'https://img.pacifiko.com/PROD/resize/1/500x500/MmU2NGEzMj.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (566,'toalla playa grande','toalla playa grande',1097,5,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQAsfjmI0qieDKL_iVQjv3IhyXjgPWw2DzRjw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (567,'flotador piscina','flotador piscina',1285,4,'https://m.media-amazon.com/images/I/91oz7L-s-PL._AC_UF894,1000_QL80_.jpg,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (568,'camisa fresca verano','camisa fresca verano',504,8,'https://m.media-amazon.com/images/I/712vo79Lq0L._AC_UY1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (569,'short playero hombre','short playero hombre',657,8,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTKOv9oPfNwR-7I-pl7i1SUtxrgsT5SVpenBg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (570,'vestido ligero verano','vestido ligero verano',381,19,'https://m.media-amazon.com/images/I/71+auiha+OL._AC_UY1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (571,'sandalias mujer playa','sandalias mujer playa',365,18,'https://m.media-amazon.com/images/I/510unjksVkL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (572,'gorra deportiva verano','gorra deportiva verano',248,17,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRgPEk77sn9TVwaSmy9zaSrXRaz9iAJmWejNA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (573,'camisa hawaiana hombre','camisa hawaiana hombre',621,13,'https://m.media-amazon.com/images/I/81L7e+uBqKL._AC_UY1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (574,'blusa fresca mujer','blusa fresca mujer',1458,19,'https://m.media-amazon.com/images/I/81XRqtddPAL._AC_UY1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (575,'chanclas playa','chanclas playa',126,6,'https://i5.walmartimages.com/asr/f914c7fd-d240-4b9c-ad7b-cc4718950360.081eabbebf881aa0bc72456aaef68486.jpeg?odnHeight=612&odnWidth=612&odnBg=FFFFFF');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (576,'mochila ligera verano','mochila ligera verano',130,15,'https://m.media-amazon.com/images/I/61QHQoUW2PL._AC_UY1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (577,'botella agua deportiva','botella agua deportiva',1104,17,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS_9jyQSpL6XBOCGmN8hFQIbDmFuG4pFaix0A&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (579,'audífonos bluetooth',' audífonos inalámbricos con cancelación de ruido',46,30,'https://i5.walmartimages.com/asr/0b34bd2e-b176-4d7f-a318-51f8f6667f8e.8c524fe58a6cc2033f5ba71a949dff73.jpeg?odnHeight=612&odnWidth=612&odnBg=FFFFFF');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (580,'cargador rápido',' cargador USB de alta velocidad',20,80,'https://cdn.kemik.gt/2024/09/cargador1hora-1200x1200-01.-500x500.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (582,'mouse inalámbrico',' mouse ergonómico con conexión bluetooth',19,60,'https://click.gt/cdn/shop/files/1_8806568e-0317-44ea-afa3-cc98d4b7cc63.jpg?v=1771530530');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (583,'teclado inalámbrico',' teclado compacto para oficina o casa',25,45,'https://mitecno.gt/image/cache/catalog/1-144/00137/teclado-inalambrico-usb-para-smart-tv-y-computadora-600x600.jpg.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (585,'smartwatch',' reloj inteligente con monitor de salud',90,25,'https://img.pacifiko.com/PROD/resize/1/1000x1000/NGZmYmMyZD.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (586,'tablet',' tablet de 10 pulgadas con 64GB',150,20,'https://www.radioshackla.com/media/catalog/product/d/i/dise_o_sin_t_tuloo_1.jpg?optimize=medium&bg-color=255,255,255&fit=bounds&height=&width=&canvas=:');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (588,'memoria USB 64GB',' almacenamiento rápido y seguro',12,130,'https://siman.vtexassets.com/arquivos/ids/4623417/104312575_1.jpg?v=638290360678730000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (589,'disco duro externo',' almacenamiento de 1TB portátil',75,35,'https://www.ventascc.com/wp-content/uploads/2025/04/HDDTOSHDTB540XK-2.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (590,'monitor 24 pulgadas',' pantalla full HD para computadora',180,15,'https://www.macrosistemas.com/wp-content/uploads/1441-1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (592,'micrófono USB',' micrófono para streaming o grabación',40,40,'https://inresa.gt/cdn/shop/files/roden.jpg?v=1744666249');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (593,'power bank',' batería portátil de 10000mAh',23,90,'https://img.pacifiko.com/PROD/resize/1/1000x1000/_1736926810.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (594,'cargador inalámbrico',' base de carga sin cables',28,55,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT3X6VGkccFg1jOI4K6t180ncqulsIwbrddaQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (595,'adaptador HDMI',' adaptador para conexión de video',14,85,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSlRNInC9etGSTr5Gi18lUZk206LHRUOKrl4w&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (596,'router wifi',' router de alta velocidad para internet',65,25,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT8rjw2FxuqfVCtaSqQIR46COYZIPa08qGCHA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (597,'repetidor wifi',' amplificador de señal inalámbrica',30,40,'https://cemacogt.vtexassets.com/arquivos/ids/2857383-800-800?v=639069952268430000&width=800&height=800&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (598,'lámpara LED USB',' lámpara pequeña para escritorio',12,100,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRri4_2y2LyhmDRCdNHm9Pui17pY7z-IvL-qw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (599,'ventilador USB',' ventilador compacto para laptop',10,110,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQQ85ufix5sphkTWu8n8ic9RJOWDPQxCXAq5w&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (600,'consola portátil',' consola de videojuegos compacta',95,18,'https://backoffice.max.com.gt/media/catalog/product/8/3/83L3004DGJ_1.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (601,'control gamer',' control inalámbrico para juegos',38,60,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTKIxWLu6h58c4bx5uKf-KDX2112BHR0GUUEQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (602,'base para laptop',' soporte ergonómico ajustable',21,50,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSfY3t8r5IvRaWURwkweRr6AGUmg-IPxxHIJw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (603,'lector de tarjetas',' lector USB para SD y microSD',14,75,'https://m.media-amazon.com/images/I/61cE97K1jeL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (604,'adaptador USB múltiple',' hub con varios puertos USB',19,65,'https://www.electrostar.com.gt/cdn/shop/files/IMG-1027.webp?v=1724110664&width=1445');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (606,'audífonos gamer',' audífonos con micrófono y RGB',42,45,'https://www.officedepot.com.gt/medias/36996.jpg-1200ftw?context=bWFzdGVyfHJvb3R8NDk3MjM0fGltYWdlL2pwZWd8YURBMEwyZ3hZaTg1T1RFd09UWTRPRGMzTURnMkxtcHdad3wwNmI5YzM1ZGIyNWMyZGUyZTkxMzE1ZjY1N2Q5YTI2NzA5YWNhNTgyYmNiMzg3MzYyZjg0MjkyYmY0ZjI3MjJk');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (608,'cámara de seguridad',' cámara IP para vigilancia',60,35,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQJL7hECanHCa7mx-1OJvhyJcPqkPPB04d5nA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (609,'timbre inteligente',' timbre con cámara integrada',55,25,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQyS8e8zeQDuPTQQDFNt2u9j9k21TQPkgloWA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (610,'foco inteligente',' bombilla controlada por app',18,80,'https://cemacogt.vtexassets.com/arquivos/ids/2892178/1163049_2.jpg?v=639102672462170000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (612,'reloj digital LED',' reloj LED moderno',15,90,'https://img.kwcdn.com/product/fancy/03393b58-e6ce-4cec-b726-5c9e6ec1facf.jpg?imageMogr2/auto-orient%7CimageView2/2/w/800/q/70/format/webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (613,'radio portátil',' radio FM/AM compacto',22,50,'https://www.lacuracaonline.com/media/catalog/product/1/2/1202237.jpg?optimize=medium&bg-color=255,255,255&fit=bounds&height=700&width=700&canvas=700:700');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (615,'pantalla portátil',' monitor adicional ligero',140,10,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQhGrnFXgkFAHBQHLfnBrPvy7i1VzGgQX1KfQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (616,'drone básico',' drone con cámara HD',110,12,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTp3Qad5eDmMvw4vYY7eVSluQrtGi6zRTeAqA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (617,'batería recargable',' pilas AA recargables',15,100,'https://laelectronica.com.gt/image/cache/catalog/Productos/Bater%C3%ADas/BAT-LI-AAA2-USB-11-1200x1200.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (618,'cargador de pilas',' cargador para baterías AA/AAA',18,60,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSIHzaUWIxbWVg2Fg9AyNpKKTyYedqFwxGb_A&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (619,'linterna LED',' linterna potente recargable',16,75,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRj_ZTq0VhVu61zshHu2Fiu9ZjiitCSZ0gMTw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (620,'reloj inteligente niños',' smartwatch con GPS',50,35,'https://m.media-amazon.com/images/I/71aZJIjiFlL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (621,'cámara deportiva',' cámara tipo action cam',95,20,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRlwb8ZUGOhx8aEA8D0sdsWImbp_c9EsiIPuQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (622,'soporte para celular',' soporte ajustable para escritorio',10,120,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTxxU0Zw5aNLhCF-p2LRfsnNfZi8o2lZeVp4w&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (623,'estabilizador móvil',' gimbal para grabación',85,18,'https://picacia.gt/cdn/shop/files/5com2_160x160.jpg?v=1752245347');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (624,'audífonos con cable',' audífonos básicos con jack 3.5mm',8,200,'https://img.pacifiko.com/PROD/resize/1/500x500/YmQ2OWQ3OW_1.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (625,'teclado gamer',' teclado mecánico con luces RGB',55,40,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ8fuwVbuYqwblz8QO0pvdW4DtlEGysCazhcQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (626,'mouse pad gamer',' alfombrilla grande para mouse',12,90,'https://img.pacifiko.com/PROD/resize/1/500x500/N2RkNDc1NW.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (627,'cargador para auto',' cargador USB para vehículo',13,85,'https://img.pacifiko.com/PROD/resize/1/500x500/_1725342657.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (628,'transmisor bluetooth',' adaptador para audio inalámbrico',18,70,'https://www.radioshackla.com/media/catalog/product/4/5/457592600017_1.jpg?optimize=medium&bg-color=255,255,255&fit=bounds&height=&width=&canvas=:');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (630,'pañales desechables talla S',' cuidado diario',13,120,'https://www.babysec.com.gt/assets/uploads/product/image/6cebc-fic-babysec-ultrasec-chx50_new-id2021_fab-mx-para-ca-min.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (632,'crema para rozaduras',' cuidado de la piel',7,80,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTHE-tyGi_woLgBayp0HAB9cys3ydrzTJ69DQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (633,'talco para bebé',' higiene corporal',4,90,'https://walmartgt.vtexassets.com/arquivos/ids/828354/36000_01.jpg?v=638854340021600000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (634,'shampoo suave para bebé',' cuidado capilar',5,70,'https://www.himalayacentroamericana.com/sites/default/files/shampoo_suave_para_bebe.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (635,'jabón líquido neutro',' baño del bebé',5,60,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQXp9hWZsfPdx4gvjoRWx8kpnOMXQiG0PuR3g&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (637,'biberón plástico 4oz',' alimentación',4,150,'https://i0.wp.com/babycentergt.com/wp-content/uploads/2024/02/P023490.jpg?fit=800%2C800&ssl=1');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (638,'biberón plástico 8oz',' alimentación',4,140,'https://i0.wp.com/babycentergt.com/wp-content/uploads/2024/02/P023487.jpg?fit=800%2C800&ssl=1');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (639,'chupón de silicona',' calmante',3,180,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQAKm9i6Z0MDWjDcsbNfrZLRZsObiNoT7Yr7g&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (641,'calentador de biberones',' alimentación',23,35,'https://www.militabelleza.com/cdn/shop/files/11_80ca947e-eabf-448f-87a6-846b99116b19_1000x.png?v=1715453107');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (642,'babero impermeable',' accesorios',2,160,'https://cemacogt.vtexassets.com/arquivos/ids/2866362-800-800?v=638718830727370000&width=800&height=800&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (643,'pañalera tipo mochila',' transporte',25,50,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQEa6a-DUG6ODNsz31BAj3QZRoyYppAzIU5OA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (644,'cambiador portátil',' higiene',10,60,'https://m.media-amazon.com/images/I/81t+5NBgRDL._SL500_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (645,'ropa de bebé conjunto algodón',' vestimenta',10,90,'https://image.made-in-china.com/202f0j00fFyhKCtrgagi/Newborn-Baby-Clothes-Soft-Cotton-Unisex-Infant-3-Piece-Knit-Set-Summer-Baby-Rompers-Set.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (646,'pijama para bebé',' descanso',9,85,'https://siman.vtexassets.com/arquivos/ids/7037624-500-auto?v=638869182797230000&width=500&height=auto&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (647,'calcetines para bebé pack 3',' vestimenta',3,120,'https://img.pacifiko.com/PROD/resize/1/500x500/NmY5ZjFmYT.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (648,'gorro para bebé',' accesorios',3,110,'https://img.pacifiko.com/PROD/resize/1/500x500/OWFkODUyYT.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (649,'manta suave para bebé',' descanso',8,70,'https://m.media-amazon.com/images/I/61dSajdTkgL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (650,'cobija térmica bebé',' abrigo',9,65,'https://media.falabella.com/falabellaCO/125202527_01/w=1500,h=1500,fit=cover');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (651,'cuna portátil',' descanso',55,20,'https://img.pacifiko.com/PROD/resize/1/500x500/YmIzMTQzY2_1.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (652,'colchón para cuna',' descanso',30,25,'https://camasolympiaonline.com/gt/wp-content/uploads/2025/01/Babyolympia_celeste_beneficios25-1.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (654,'gimnasio para bebé',' desarrollo',18,45,'https://siman.vtexassets.com/arquivos/ids/7464871-500-auto?v=638978639129230000&width=500&height=auto&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (655,'sonajero plástico',' juguete',2,200,'https://m.media-amazon.com/images/I/61cJkb4OEzL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (656,'mordedor de silicona',' dentición',4,150,'https://m.media-amazon.com/images/I/71p0NieITzL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (657,'juguete sensorial',' desarrollo',6,100,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTozdpiBRUsiKg8lh2tuK2Wi_VZxxLXG66Vuw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (659,'silla mecedora bebé',' descanso',35,30,'https://cemacogtb2b.vtexassets.com/arquivos/ids/2740095-800-800?v=639106063759830000&width=800&height=800&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (660,'andadera para bebé',' movilidad',28,25,'https://siman.vtexassets.com/arquivos/ids/5937833/104343239_1.jpg?v=638562286534000000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (662,'portabebé ergonómico',' transporte',20,40,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRC2G0ne7fsXqqEgNIDrYjqbXDa9TZmnzEobQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (663,'silla para auto bebé',' seguridad',70,20,'https://dclick.com.gt/wp-content/uploads/2023/06/porta-3.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (664,'termómetro digital bebé',' salud',9,80,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqyKa-bRT2DDJ4qsHryiZbSekJpDU63YWyuA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (666,'kit cuidado del bebé',' higiene',12,60,'https://m.media-amazon.com/images/I/61a5UQ5RrAL._AC_UF350,350_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (667,'corta uñas bebé',' higiene',3,140,'https://m.media-amazon.com/images/I/51nIfFpAJ6L._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (668,'cepillo suave bebé',' higiene',3,130,'https://pxmshare.colgatepalmolive.com/JPEG_1500/6BLZKcJIlIfW2hAZqKIvk.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (670,'detergente ropa bebé',' limpieza',7,75,'https://cemacogt.vtexassets.com/arquivos/ids/748507/1063663_2.jpg?v=639101248446600000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (671,'fórmula infantil etapa 1',' alimentación',18,50,'https://walmartgt.vtexassets.com/arquivos/ids/543073/36252_01.jpg?v=638551872735500000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (672,'fórmula infantil etapa 2',' alimentación',20,45,'https://walmartgt.vtexassets.com/arquivos/ids/728175-800-450?v=638712118601470000&width=800&height=450&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (673,'cereal para bebé',' alimentación',6,100,'https://walmartni.vtexassets.com/arquivos/ids/567363/10184_02.jpg?v=638712119027900000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (674,'compota de frutas bebé',' alimentación',2,200,'https://bebemundo.ec/cdn/shop/files/7862107161243-3.png?v=1709248811&width=1500');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (675,'jugo natural para bebé',' alimentación',2,180,'https://www.nestlefamilynes.com.mx/sites/default/files/styles/content_media_product_mobile/public/content_image/7501000922246_a1n1.jpg?itok=K4D2FLyo');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (676,'plato plástico bebé',' alimentación',3,140,'https://images-na.ssl-images-amazon.com/images/I/51GqFxYXGNL._AC_UL375_SR375,375_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (677,'cuchara suave bebé',' alimentación',2,160,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQOVrq3LEtBfliPMftyHjHGtMtL9xyCV_Hvmg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (678,'vaso entrenador bebé',' alimentación',4,120,'https://acma999.com/uploadimg/productos/795229372938.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (679,'escoba plástica resistente',' limpieza del hogar',7,80,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSfmhKCa0bRHRornqKt_rhHI2kz5BV2b1l9uA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (680,'trapeador de microfibra',' limpieza de pisos',7,70,'https://ferreteriavidri.com/images/items/large/172394.jpg?v=26857');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (681,'balde plástico 10L',' limpieza',5,60,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQHaDdo99YU0gQZikfXJazWggG13VLHD9JSaQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (683,'detergente líquido 1L',' limpieza de ropa',5,120,'https://walmartgt.vtexassets.com/arquivos/ids/672465/56571_01.jpg?v=638667043387870000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (684,'suavizante de telas',' cuidado de ropa',5,100,'https://walmartgt.vtexassets.com/arquivos/ids/915019/suavizante-de-telas-suavitel-cuidado-superior-fresca-primavera-1-8-l-7509546701936.webp?v=638996160066730000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (685,'jabón en barra',' limpieza general',2,200,'https://d39d5keehoigyv.cloudfront.net/images/upload/5211/card/645fefdf5687d0.95925037.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (687,'guantes de limpieza',' protección',3,140,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSZuGy9UdYMWNfPYCsyaBOzwQIuiekgAb9OLg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (688,'limpiador multiusos',' limpieza',4,110,'https://walmartgt.vtexassets.com/arquivos/ids/777700/90602_03.jpg?v=638779194193000000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (689,'desinfectante líquido',' higiene del hogar',5,95,'https://walmartgt.vtexassets.com/arquivos/ids/970007/detergente-liquido-ambar-wash-y-soft-1-l-7401006104007.jpg?v=639089385720530000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (691,'velas aromáticas',' decoración',4,85,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRtYH3xRFVieumuM5HN6PxXp4fqwDOseaiDig&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (692,'foco LED 9W',' iluminación',3,150,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTX4BZaMwuw6J03jlTZWkpzREAtOQWu_orCbw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (694,'regleta multicontacto',' electricidad',9,60,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ1RhnxrvAEQCih934z5X6LBUQwhP_DPAzuOQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (695,'almohada estándar',' descanso',10,50,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRi001kbRgxyZNQpUw7l1_2MVopfYzWHUSq9A&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (696,'sábanas individuales',' ropa de cama',13,40,'https://walmartgt.vtexassets.com/arquivos/ids/842995-800-450?v=638875290451270000&width=800&height=450&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (488,'disfraz catrin hombre','disfraz catrin hombre',1374,16,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQXYbTTKEJj_5Tg2z1n8KYOtXkXUbEj2hLKkQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (489,'papel picado decorativo','papel picado decorativo',1597,15,'https://m.media-amazon.com/images/I/61TflRpyFsL._UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (490,'flor cempasuchil artificial','flor cempasuchil artificial',1302,13,'https://m.media-amazon.com/images/I/71Ic1pRpsHL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (491,'calavera decorativa grande','calavera decorativa grande',1218,16,'https://m.media-amazon.com/images/I/61lcX95jVTL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (492,'cuadro decorativo catrina','cuadro decorativo catrina',729,20,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS_WI2iiNOQM85oraBh2HTk978sckAo-8v1bQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (493,'ofrenda mini decoracion','ofrenda mini decoracion',491,11,'https://i.pinimg.com/564x/29/2b/8e/292b8e8258ad68a65e6b4c292e8c5305.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (494,'kit decoracion altar completo','kit decoracion altar completo',1383,16,'https://m.media-amazon.com/images/I/71FEvg2NjqL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (495,'luces decorativas altar','luces decorativas altar',1093,17,'https://m.media-amazon.com/images/I/61L8zcMVOdL._AC_UF350,350_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (496,'calaveras chocolate dulce','calaveras chocolate dulce',827,11,'https://i.ytimg.com/vi/qIyRSSmT_fE/maxresdefault.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (497,'ropa tematica dia de muertos','ropa tematica dia de muertos',917,16,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSNAgnd3aNE9tHQizl_sjaLic5fzg29Wu70Dg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (498,'mascara catrina artistica','mascara catrina artistica',1521,17,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRrICUqt-uMiGUt6964zyDPVVNgJxIXZ9MjbA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (500,'caja sorpresa romantica','caja sorpresa romantica',1088,18,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT11HE4ZRh1UDvz6z-XgtFBfULPPv8dHQpFpA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (501,'osos de peluche grande','osos de peluche grande',126,18,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQUGGyDFYdcqnyp376QNXw5xCL3y6pKe9SI0w&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (503,'collar corazon pareja','collar corazon pareja',566,8,'https://m.media-amazon.com/images/I/6120Sl0Nw6L._AC_UY1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (504,'pulsera pareja amor','pulsera pareja amor',1474,14,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRUWt0zwfnabeIsaaWHuqKMcwcx3K3svZseMQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (505,'taza personalizada amor','taza personalizada amor',1216,4,'https://m.media-amazon.com/images/I/81z+wIg5uSL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (506,'globos romanticos decoracion','globos romanticos decoracion',1334,7,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqzpKZ-Cha3oOsV2UdPXlHJxFAdXGr0VhjFQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (508,'perfume romantico hombre','perfume romantico hombre',555,12,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRa383-3HOtOWQFIyh3qNBzeVjDBDJE3H3NWQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (509,'camisa romantica decoracion','camisa romantica decoracion',1518,6,'https://m.media-amazon.com/images/I/81YzClppKxL._AC_UY1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (511,'cartas amor personalizadas','cartas amor personalizadas',1226,15,'https://m.media-amazon.com/images/I/71pawrSfYuL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (512,'marco fotos pareja','marco fotos pareja',1012,9,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRW3R-JE5tzj5gqt50eo94NA4ZseU294FJc3g&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (514,'cojin corazon decorativo','cojin corazon decorativo',1251,9,'https://m.media-amazon.com/images/I/81LW6IHrL9L.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (515,'caja de fotos sorpresa amor','caja de fotos sorpresa amor',438,16,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTvoOu1SCwq4bc7VqrXl4EAVgoEEzb3cECzRw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (516,'kit regalo pareja','kit regalo pareja',1204,9,'https://lachinata.es/wp-content/uploads/regalos-originales-san-valentin-la-chinata-1.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (517,'album fotos recuerdos','album fotos recuerdos',532,8,'https://i.etsystatic.com/28367041/r/il/ce7e12/3212583084/il_570xN.3212583084_dc7k.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (518,'decoracion habitacion romantica','decoracion habitacion romantica',332,6,'https://m.media-amazon.com/images/I/7170cBDpIML.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (519,'disfraz carnaval colorido','disfraz carnaval colorido',813,9,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRgKiWLg0I9pVybBLcz5WN9LJnJAqxZOrudoQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (520,'mascaras decorativas carnaval','mascaras decorativas carnaval',747,20,'https://saposyprincesas.elmundo.es/assets/2023/01/Mascaras-venecianas-DIY.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (521,'plumas decorativas traje','plumas decorativas traje',1312,13,'https://i.etsystatic.com/14668549/r/il/f9a444/6372284935/il_fullxfull.6372284935_f12r.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (522,'maquillaje artistico carnaval','maquillaje artistico carnaval',1128,15,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSzdOlgeSndmtgOXC_-MST6pgEJ2I5a9JxwRQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (523,'collares hawaianos fiesta','collares hawaianos fiesta',1325,20,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSs1EnKjPVfHXYyCX3ljxy9g9bZ1zIeGW0nzg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (524,'sombrero carnaval fantasia','sombrero carnaval fantasia',304,17,'https://i.etsystatic.com/6121139/r/il/03541a/1698090332/il_570xN.1698090332_203z.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (525,'vestido carnaval brillante','vestido carnaval brillante',1363,18,'https://m.media-amazon.com/images/I/71T0tRJWJGL._AC_UY1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (526,'traje samba carnaval','traje samba carnaval',1363,9,'https://m.media-amazon.com/images/I/71ba7W8XR+L._AC_UY1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (528,'penacho carnaval','penacho carnaval',626,7,'https://i.pinimg.com/originals/20/27/8b/20278b36b38e93908dfacc4f03dbef50.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (529,'bandera guatemala tela','bandera guatemala tela',641,15,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQMBCxeMKd1xbZPCAEvKN6tgTzynCH6l7trlA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (530,'camiseta patriotica guatemala','camiseta patriotica guatemala',170,13,'https://m.media-amazon.com/images/I/B1cRsgg-hzL._CLa%7C2140%2C2000%7C81GB%2BWPodBL.png%7C0%2C0%2C2140%2C2000%2B0.0%2C0.0%2C2140.0%2C2000.0_AC_UY1000_.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (531,'banderines decorativos azul blanco','banderines decorativos azul blanco',1330,12,'https://i.pinimg.com/564x/3c/33/91/3c3391dc1a5d23f39ef87b0345e499cf.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (533,'tambor desfile escolar','tambor desfile escolar',1487,10,'https://m.media-amazon.com/images/I/617ZyzkXV-L.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (534,'corona civica escolar','corona civica escolar',1459,14,'https://floresadomicilioguatemala.com/wp-content/uploads/2026/01/Coronita-mediana.jpeg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (535,'banda abanderado','banda abanderado',669,8,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRffFNZxr3vhN9ECvXEk61l9Tyhu49a2DzYFA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (537,'baston de banda marcial','baston de banda marcial',1234,7,'https://musicaleselclarin.com/wp-content/uploads/2024/06/Baston-dorado-infantil-musicales-el-clarin-fabrica-banda-marcial-300x300.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (538,'antorcha independencia simbolica','antorcha independencia simbolica',580,16,'https://m.media-amazon.com/images/I/51xurDlupRL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (539,'crucifijo','crucifijo',723,15,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQiPBsDIvt8rCJEcyAPqrtOtVmyB6bSzvWMAQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (541,'velas procesion religiosas','velas procesion religiosas',1245,19,'https://www.veremundo.com/wp-content/uploads/2023/02/velas-menu.jpeg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (542,'imagen religiosa decorativa','imagen religiosa decorativa',924,8,'https://i.pinimg.com/236x/ca/4a/d8/ca4ad8f81e8c87213f384395d867c23f.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (543,'tunica procesion','tunica procesion',150,8,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcROgGeU0TSgc4m6RVq6zpqWmf0rJEbiamJyAg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (544,'rosario catolico','rosario catolico',131,12,'https://img.freepik.com/fotos-premium/fotografia-vertical-mano-nina-sosteniendo-rosario-catolico-semana-santa-creencia_864721-18.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (545,'cruz madera decorativa','cruz madera decorativa',1012,20,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRGPRbysw-ORYpp5O2JPT7pBzPo-7T4sFJtMQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (546,'arreglos florales religiosos','arreglos florales religiosos',1258,9,'https://fantasiasmiguel.com/cdn/shop/products/proyectoml3135_grande.jpg?v=1647690036');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (547,'figuras religiosas hogar','figuras religiosas hogar',782,4,'https://www.articulosreligiososbrabander.es/uploads/media/images/paso-de-semana-santa-artesanal-de-la-piedad-1.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (548,'velo y peineta negro  tradicional','velo y peineta negro  tradicional',1370,4,'https://i.pinimg.com/originals/1f/b8/a0/1fb8a01713899aee626b8ec8550ce99b.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (549,'sueter invierno hombre','sueter invierno hombre',638,14,'https://m.media-amazon.com/images/I/51tMjG8fuAL._AC_UF1000,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (550,'abrigo mujer elegante','abrigo mujer elegante',788,8,'https://img.kwcdn.com/product/fancy/a1f7aa0c-853a-4e7c-84ca-5cb7af0ce760.jpg?imageMogr2/auto-orient%7CimageView2/2/w/800/q/70/format/webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (551,'bufanda lana','bufanda lana',1472,19,'https://m.media-amazon.com/images/I/71GihSQ-eJL._AC_UF894,1000_QL80_.jpg,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (553,'gorro invierno tejido','gorro invierno tejido',508,15,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQWO_--U7qsP_md-I9JXEK3Ne53NrqozKUjIA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (554,'botas invierno impermeables','botas invierno impermeables',1029,6,'https://img.kwcdn.com/product/fancy/8386df9a-b68a-4227-8025-e51b179c1661.jpg?imageMogr2/auto-orient%7CimageView2/2/w/800/q/70/format/webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (555,'cobija termica','cobija termica',1548,8,'https://m.media-amazon.com/images/I/51qDB8Kb+FL._AC_UF1000,1000_QL80_.jpg,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (557,'pijama invierno abrigada','pijama invierno abrigada',1464,12,'https://i5.walmartimages.com.mx/mg/gm/3pp/asr/21217e98-6e66-4b0b-9e88-6ab51baa64f9.02841d275d27a895165ff32b96951862.jpeg?odnHeight=612&odnWidth=612&odnBg=FFFFFF');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (558,'chaqueta acolchada','chaqueta acolchada',1311,20,'https://img.kwcdn.com/product/fancy/ed42ede4-ef17-4000-b244-377d1a750784.jpg?imageMogr2/auto-orient%7CimageView2/2/w/800/q/70/format/webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (559,'traje de baño hombre','traje de baño hombre',328,8,'https://i.pinimg.com/236x/06/38/1b/06381bb06e35e60ba940770128d77ab6.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (561,'lentes de sol verano','lentes de sol verano',601,7,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTCoeP67EEjs8yHy19qmvGD8cumzXYtvCiYUg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (562,'sombrero playa','sombrero playa',1156,18,'https://sombrerosalbero.es/img/cms/categorias/playa.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (563,'sandalias playeras','sandalias playeras',134,8,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSEMAC3xMkiwwqka6dq3P8_J4zlss7Iu82Urg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (565,'nevera portatil playa','nevera portatil playa',1126,4,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQnVoVP7e4jEDq5qG-HbLWFv1zXv8Y-AP5yMA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (778,'aromatizante para ropa',' fragancia',5,90,'https://walmartgt.vtexassets.com/arquivos/ids/827972/49296_01.jpg?v=638851827050300000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (779,'collar de plata',' accesorio elegante',15,60,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTniXi_skQX9H00zBak0Ijl7O6y_c0OPYsPNA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (780,'collar de oro laminado',' accesorio',19,50,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTjH3X15YQqJJx_g8VTzu4dMlrK3osQx96MKQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (781,'pulsera de plata',' accesorio',12,70,'https://cdn-media.glamira.com/media/product/newgeneration/view/1/sku/15061bordo/alloycolour/white.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (782,'pulsera de cuero',' accesorio casual',9,80,'https://i.ebayimg.com/images/g/IcIAAeSw~JFpD~6e/s-l1200.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (783,'anillo de plata',' accesorio',10,90,'https://www.joyaspangea.com/cdn/shop/files/119.png?v=1761079022&width=2048');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (784,'anillo ajustable',' accesorio',7,100,'https://www.joyaspangea.com/cdn/shop/files/434948S_1.jpg?v=1734023047&width=2700');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (785,'aretes pequeños',' accesorio',5,120,'https://aristosjoyeros.com/ogaroorg/2024/03/AR10770-scaled-1.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (786,'aretes largos',' accesorio elegante',8,110,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS1kC3raO7PVy98atzfgYOP2K6oycJJZ6JgbQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (787,'cadena de acero inoxidable',' accesorio',11,75,'https://siman.vtexassets.com/arquivos/ids/7579790-800-450?v=638997104580700000&width=800&height=450&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (788,'dije en forma de corazón',' accesorio',5,130,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTF3fp4kJXyhSIvsQhGHp8Bxt3X_M6L5jpTPw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (790,'reloj de pulsera',' accesorio',25,35,'https://m.media-amazon.com/images/I/81S3MBzDuSL._AC_UY300_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (791,'reloj digital',' accesorio',18,50,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRiuUZidWnwrSNtmlzLEpDeEQ6rDDyg4kXMRQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (793,'collar con perlas',' accesorio elegante',14,60,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcStAq0v-lmD7jFa-YrQGcWyl9UfwU4DbiRBgw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (794,'aretes de perlas',' accesorio',6,95,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTIqRFOVBxrzkzQpoE9O4F-nyEaq--cSzsTeA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (795,'pulsera con dijes',' accesorio',11,80,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSdwqG1rVKMO4cSU18csfsoJ9uyDxFlrhfSZg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (797,'cadena gruesa',' accesorio',14,65,'https://www.dressygt.com/cdn/shop/files/O1CN01Hisr8d1E96oW6fH3E__988240308-0-cib_jpg__webp.png?crop=center&height=1200&v=1776958580&width=1200');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (799,'aretes tipo aro',' accesorio',6,110,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQxkxq2izat82bVnd27I--fQPIxMjaTpuEkGw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (800,'pulsera tejida',' accesorio',5,120,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTj-5cvbyAxvvrE6UWDENDGl7MMzQf1Eg69IA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (801,'collar con inicial',' accesorio',8,100,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT-CoFLbeoa9SzPybpj5S3n24Tcrw6AIgEoIQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (803,'anillo de boda',' accesorio',28,25,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTNFC73MqqV4fIAmoj3yhKckWe1Kl3O8tzVAQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (804,'set de anillos',' accesorio',10,90,'https://lovelynails.mx/wp-content/uploads/2024/05/WhatsApp-Image-2024-05-03-at-7.51.03-PM.jpeg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (805,'collar con cruz',' accesorio',8,80,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRKWawsfOP2ZAcmcoJEnjzmdNLn4eHepat8sA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (806,'pulsera magnética',' accesorio',11,60,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRf2Su85JxquThH5NI9Yp1A0aFSL8lfsmWyrg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (807,'aretes brillantes',' accesorio',7,100,'https://belissima.com.gt/user_files/uploads/images/112035001OC25.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (808,'collar con piedra natural',' accesorio',13,70,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS0DJeqUg2dSTSjcMHNsCs-zkjbuPRxNcCEvw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (809,'brazalete ajustable',' accesorio',9,85,'https://i.ebayimg.com/images/g/j7MAAeSwl6Zp716j/s-l1200.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (810,'cadena fina',' accesorio',10,75,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSKcvu7i3bF1UHGgM7UjM7pO8Ih6xuLsG3BMg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (811,'anillo minimalista',' accesorio',7,95,'https://www.joyaspangea.com/cdn/shop/files/772116G6.jpg?v=1731705624&width=1920');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (812,'aretes pequeños dorados',' accesorio',5,105,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTyCj77CRLfoS4hD8dTMnjI-HRRyzLh8k1rlg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (813,'collar doble capa',' accesorio',13,60,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTMjGF1X7wuEPxTtDUL6bL3S6cGGxraT9LQtA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (814,'pulsera de cuentas',' accesorio',6,110,'https://m.media-amazon.com/images/I/61xdVSU-JxL._AC_UY1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (816,'anillo vintage',' accesorio',12,70,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcREbwx08jtiLKgxSrNIJbfOV4scT8FM1baBGQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (817,'aretes colgantes',' accesorio',7,95,'https://www.dressygt.com/cdn/shop/files/O1CN011DXxmc28Xx1IH4I2v__2151937943-0-cib_jpg__webp.png?v=1770146428');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (818,'collar bohemio',' accesorio',11,65,'https://hips.hearstapps.com/hmg-prod/images/joyeria-boho-1667125937.jpg?crop=0.500xw:0.926xh,0.489xw,0.0208xh&resize=640:*');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (819,'pulsera elegante',' accesorio',12,55,'https://m.media-amazon.com/images/I/71pP+VcQ4sL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (821,'set de aretes',' accesorio',9,90,'https://siman.vtexassets.com/arquivos/ids/7802612/105126509-2.jpg?v=639064462033100000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (822,'cadena con dije brillante ',' accesorio',10,85,'https://siman.vtexassets.com/arquivos/ids/7581526-800-450?v=638997699506270000&width=800&height=450&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (823,'pulsera deportiva',' accesorio',7,100,'https://i.etsystatic.com/9326906/r/il/c0d574/2943116491/il_570xN.2943116491_e0ml.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (824,'collar con letras',' accesorio',9,95,'https://m.media-amazon.com/images/I/71ga-6NA+jS._AC_UY1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (826,'aretes elegantes',' accesorio',7,100,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRoBcctHU88rwUHpenPFT9kCKUK8OlCejH1og&s7');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (827,'pulsera de acero',' accesorio',12,70,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQP7IZvz273DUV9CT4Vmi_NV-c1L88rQjCgfQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (828,'collar de moda',' accesorio',10,85,'https://i.ebayimg.com/images/g/PKcAAeSwekRpkRgI/s-l1200.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (829,'collar con dije de luna',' accesorio',11,70,'https://m.media-amazon.com/images/I/41eEnc0+NlL._AC_UY1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (831,'anillo con zirconia',' accesorio',12,75,'https://i.ebayimg.com/images/g/F3YAAOSwnHZYSEnM/s-l1200.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (832,'aretes de cristal',' accesorio',6,100,'https://siman.vtexassets.com/arquivos/ids/7802205-800-450?v=639064458505830000&width=800&height=450&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (833,'cadena dorada gruesa',' accesorio',14,65,'https://chulis.gt/wp-content/uploads/2024/04/D.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (835,'pulsera con charms',' accesorio',10,85,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSrg0nxupi7vg9CqWdBsZ8pm9TDsyZaHPLecQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (836,'anillo triple',' accesorio',10,90,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS_JAR2O2tJT6fQWbT3uON_6NUIzgrWipMIkg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (837,'aretes de aro grande',' accesorio',8,95,'https://m.media-amazon.com/images/I/71ALESkh8nL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (838,'collar con piedra azul',' accesorio',11,70,'https://m.media-amazon.com/images/I/817rAAL37aL._AC_UY300_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (839,'pulsera minimalista dorada',' accesorio',9,100,'https://m.media-amazon.com/images/I/51ekUmjpvIL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (840,'anillo con diseño floral',' accesorio',10,80,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRDP5iJ0C3i5i6c9s6YEa0TLqOi9IVOHwDxuA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (841,'aretes pequeños plateados',' accesorio',5,120,'https://joyasenlinea.com.gt/wp-content/uploads/2024/02/XE84091-2050-1.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (842,'collar con colgante circular',' accesorio',10,75,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSfvr-mvJNxIAs3RhtheOI5LzqYVtdA8bfpRw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (843,'pulsera con cadena doble',' accesorio',11,65,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTpBz8-FoKlfjtnMoC5LkNdGRJ0oGVxg88ztg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (844,'anillo ajustable dorado',' accesorio',8,95,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQW5pAr0VNJtePmH-R2MxWcuLixDkTIEZCGzQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (845,'aretes con diseño geométrico',' accesorio',7,100,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSy_0P8oRZf_Ucy58wqMqH-2cXbkOSe_NrY7A&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (847,'pulsera rígida metálica',' accesorio',10,70,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRMYr0qIb_B7AL_tfMjjhnYam9EZXeZxb3LOw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (848,'anillo con detalle brillante',' accesorio',12,60,'https://i.ebayimg.com/images/g/cnQAAOSwCM5nc1Kw/s-l1200.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (850,'collar elegante plateado',' accesorio',12,65,'https://i.ebayimg.com/images/g/CR0AAOSwV2NmXKQA/s-l400.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (851,'pulsera con piedras naturales',' accesorio',10,80,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQiZd5_wySgKEEDmQcN5qwsrP9C0gDi_fSjbQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (852,'anillo vintage dorado',' accesorio',14,55,'https://cdn-media.glamira.com/media/wysiwyg/collection_2023/aura_rings.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (854,'collar con cadena fina dorada',' accesorio',11,75,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTRuybnv3P9dCiB6wLCkUZoshn-6OD6qXefVg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (855,'pulsera trenzada',' accesorio',7,100,'https://i.ebayimg.com/images/g/BLIAAeSwvKFpFy4y/s-l1200.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (856,'anillo con piedra roja',' accesorio',11,70,'https://i.ebayimg.com/images/g/O7sAAeSwbJBom72G/s-l1200.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (857,'aretes largos brillantes',' accesorio',8,85,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR4RDaPTPC_94B62g90G7OUSuyKNSku5FWrIg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (859,'pulsera con diseño elegante',' accesorio',11,70,'https://m.media-amazon.com/images/I/61C1V3Mmt8L.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (860,'anillo moderno plateado',' accesorio',10,90,'https://zafiromadrid2018.com/cdn/shop/files/Anillo_Pulsera_Diana_Plateado.jpg?v=1720128696&width=416');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (861,'aretes con diseño floral',' accesorio',7,95,'https://i.ytimg.com/vi/A-h9qmQnznY/hq720.jpg?sqp=-oaymwEhCK4FEIIDSFryq4qpAxMIARUAAAAAGAElAADIQj0AgKJD&rs=AOn4CLA2Kx3tftB7BEzoEnCTFkFgLvanGw');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (863,'pulsera con detalles dorados',' accesorio',11,75,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTlWKCgyAj8Q0fLsNeEEqm6FvJMxKX5kNwA0A&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (864,'anillo sencillo elegante',' accesorio',9,100,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRGFveG_WfM6VITgT8hSKzaYNTTXd0UvCol3Q&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (865,'aretes pequeños con brillo',' accesorio',6,120,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTUHXV8RfxlZr8kWG5v5-R_3FsPtH6zIa3iZw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (866,'collar estilo boho',' accesorio',12,65,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSOOIVpItGL1wjtDKsE2ZurrSV7-zU-kIeTRA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (867,'pulsera ajustable fina',' accesorio',8,95,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTzH6aq7tPgA0-WJ1neDJrcctSZe9TuSLeAfA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (868,'anillo doble dorado',' accesorio',11,80,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTJaYCQ9ixgQ9K7N3IAiy8KwvYu1p4NIyE3-g&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (869,'aretes tipo lágrima',' accesorio',7,90,'https://m.media-amazon.com/images/I/61N5QCyOGkL._AC_UY1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (870,'collar con dije minimalista',' accesorio',10,85,'https://www.joyaspangea.com/cdn/shop/files/064174AS_M.jpg?v=1753274188&width=1080');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (871,'pulsera con cadena delgada',' accesorio',9,100,'https://siman.vtexassets.com/arquivos/ids/7982513/103795267-4.jpg?v=639114270452700000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (872,'anillo con grabado',' accesorio',12,60,'https://arajoyeria.com/cdn/shop/files/Cuadrados-Interiores_2048x.jpg?v=1759347155');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (873,'aretes de moda dorados',' accesorio',7,105,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTCBme2OUW03QzgcU1yqbY5L-TW5pZPDiksSw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (874,'collar elegante con brillo',' accesorio',14,55,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR3V3_cNBvEZ6MygOI0OGasGf7jA5mns7n-nw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (875,'pulsera con perlas pequeñas',' accesorio',10,75,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRsr1hIjbe6eHreOT_Ei7qvaTlGPqmbzvB5eA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (877,'aretes largos elegantes',' accesorio',8,85,'https://img.pacifiko.com/PROD/resize/1/1000x1000/_1724877859.jpeg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (878,'collar con diseño moderno',' accesorio',13,60,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTRv93z9qGP5c2RBV7AbcNOX51TH1viG435Tg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (879,'base líquida',' maquillaje facial',11,80,'https://m.media-amazon.com/images/I/617JR3OGO-L._AC_UF1000,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (881,'polvo compacto',' maquillaje facial',9,85,'https://siman.vtexassets.com/arquivos/ids/5027213-800-auto?v=638379149889230000&width=800&height=auto&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (882,'rubor en polvo',' maquillaje facial',7,100,'https://m.media-amazon.com/images/I/71QjGtFfGQL._AC_UF350,350_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (883,'iluminador',' maquillaje facial',8,75,'https://m.media-amazon.com/images/I/712u3I4j+rL._AC_UF1000,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (885,'paleta de sombras',' maquillaje ojos',12,60,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR-s0wB_qLI1hOqpkd3beMU64RQYvAKL2AGlA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (886,'delineador líquido',' maquillaje ojos',6,110,'https://m.media-amazon.com/images/I/71Jyz7KHXNL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (887,'delineador en lápiz',' maquillaje ojos',5,120,'https://marykay.gt/wp-content/uploads/2024/08/Portada-de-los-delineadores.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (888,'máscara de pestañas',' maquillaje ojos',6,130,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSMEX57HIZd36hPGNEu4vCs1BkJjB4IBYcZtg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (697,'cobija ligera',' descanso',10,55,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTKnxDaq8gtJj0I83silCmboNuBw-zImBsn6g&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (698,'cortinas decorativas',' decoración',15,35,'https://vianney.com.gt/cdn/shop/files/89727.jpg?v=1764281475');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (699,'mantel plástico',' cocina',4,100,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQEjiUT8BJMaP9-tQwHGoFxjSRLXSynCQaCJA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (700,'vajilla básica 4 piezas',' cocina',18,30,'https://img.pacifiko.com/PROD/resize/1/500x500/NWEzMTI0Yj.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (701,'vasos de vidrio pack 6',' cocina',8,60,'https://walmartgt.vtexassets.com/arquivos/ids/865675-800-450?v=638913954212970000&width=800&height=450&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (702,'platos plásticos pack 4',' cocina',5,80,'https://m.media-amazon.com/images/I/71QTn-MRu9L._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (703,'cubiertos acero inoxidable',' cocina',9,70,'https://cdn.kemik.gt/2024/02/82965.2-1200x1200-1.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (704,'sartén antiadherente',' cocina',15,45,'https://amsagt.com/wp-content/uploads/2022/01/080-ssfp8ns.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (705,'olla mediana aluminio',' cocina',16,40,'https://cemacogt.vtexassets.com/arquivos/ids/2885234-800-800?v=639095393070700000&width=800&height=800&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (706,'cuchillo de cocina',' utensilio',4,90,'https://gt.epaenlinea.com/media/catalog/product/cache/7ef93ababdbb898b8ca22b335822a42b/1/4/14c0a30d-2bef-4ea1-91bb-77bbc5629309.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (708,'licuadora básica',' electrodoméstico',28,25,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRXepG5JwAgOjPAg6GoitijLXSr_qlMB2tp_g&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (709,'cafetera eléctrica',' electrodoméstico',32,20,'https://agenciasway.com.gt/wp-content/uploads/2024/08/Cafetera-Electrica-FCM10-Frigidaire_-6-1.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (710,'tostadora eléctrica',' electrodoméstico',22,25,'https://backoffice.max.com.gt/media/catalog/product/M/U/MUCTE25C_1_1.jpg?optimize=high&fit=bounds&height=&width=');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (712,'ventilador de mesa',' ventilación',20,30,'https://gt.epaenlinea.com/media/catalog/product/cache/200d1c1e4e9e1e0b76530de77567e779/f/6/f609041c-7d47-429e-b564-a51a50d9ee91.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (713,'plancha eléctrica',' electrodoméstico',18,35,'https://market.gt/wp-content/uploads/2024/06/Plancha1-5-600x600.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (715,'organizador plástico',' almacenamiento',7,60,'https://ferreteriavidri.com/images/items/large/169696.jpg?v=26858');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (716,'caja organizadora',' almacenamiento',6,70,'https://i0.wp.com/ferromaya.com.gt/wp-content/uploads/2025/08/05-Caja-almacenadora-No.3-Caja-organizadora-Caja-plastica-caja-almacenadora-caja-organizadora-plastica-Almacenaje-practico-Orden-en-casa.jpg?fit=1000%2C1000&ssl=1');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (718,'basurero plástico',' limpieza',6,65,'https://disquinsa.com/wp-content/uploads/BASURERO-TAPA-DE-VAIVEN-EL-CASTOR.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (719,'bolsas de basura pack',' limpieza',4,100,'https://walmartgt.vtexassets.com/arquivos/ids/605537-800-450?v=638617599593030000&width=800&height=450&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (720,'dispensador de jabón',' baño',4,80,'https://walmartgt.vtexassets.com/arquivos/ids/813190/70505_01.jpg?v=638828949135800000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (722,'alfombra para baño',' baño',7,50,'https://walmartcr.vtexassets.com/arquivos/ids/1006513/alfombra-de-bano-hometrends-65-cm-6958867054619.jpg?v=638950335216130000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (723,'espejo decorativo',' decoración',11,35,'https://cemacogt.vtexassets.com/arquivos/ids/2983972-800-800?v=639099082825070000&width=800&height=800&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (724,'reloj de pared',' decoración',10,45,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTcosDUK5RSVbCjSa80sXAAAStlfcjrvwKd_g&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (725,'cuadro decorativo',' decoración',8,40,'https://siman.vtexassets.com/arquivos/ids/7937257-500-auto?v=639099826681430000&width=500&height=auto&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (726,'lámpara de mesa',' iluminación',13,30,'https://gt.epaenlinea.com/media/catalog/product/cache/7ef93ababdbb898b8ca22b335822a42b/9/3/93bcb7d6-3061-40bf-84be-5c8cb8944ef8.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (727,'foco ahorrador',' iluminación',3,120,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQHJ808EZty_zpyifsNEh5CggJA074UcNGahw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (728,'adaptador enchufe',' electricidad',2,150,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRREKHlY1fAe9fqcRZzn7fgA-f_p47bt94wAA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (729,'escurridor de platos',' cocina',10,40,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTUQob2aKv0EdpjI9aRYY0bIm8DnNB62HH5FA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (730,'dispensador de agua manual',' cocina',7,50,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRfWyIP5wRQuWl5hb4ESsDOibkjdpKk0hOQVQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (732,'jarra plástica 2L',' cocina',4,80,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR3sivfnqnj-86y_z9-EVNNOB87qeWF_si9ZA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (733,'colador metálico',' cocina',5,70,'https://walmartgt.vtexassets.com/arquivos/ids/840404/23966_01.jpg?v=638871591314830000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (735,'abridor de botellas',' utensilio',2,120,'https://m.media-amazon.com/images/I/61HpuSRJwqL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (736,'exprimidor manual',' cocina',4,85,'https://m.media-amazon.com/images/I/61GmJ0NplRL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (737,'moldes para hornear',' repostería',8,45,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSMwUUMkVzAVpAaVIUUN9xseJ2qfCxHXV0TsQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (738,'bandeja para horno',' cocina',7,50,'https://walmartgt.vtexassets.com/arquivos/ids/637398/24044_02.jpg?v=638645429269430000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (740,'delantal de cocina',' cocina',5,70,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTf4GVKPrExnBxU14N45geXAstZ6J2uHqaKAA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (741,'frascos de vidrio pack',' almacenamiento',9,40,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSkIYAm69ERcTgdiAoJDRQTaFis7HjsK9VVrQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (742,'contenedores herméticos',' cocina',9,55,'https://www.costco.com.mx/medias/sys_master/products/hff/hfb/114800761929758.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (744,'hervidor eléctrico',' electrodoméstico',20,25,'https://sc04.alicdn.com/kf/Hec4213656ea4437280c6593540f751eff.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (745,'freidora eléctrica',' electrodoméstico',45,15,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQIuRJq0k-nhrh5BVEt51YeJP46WvHLpMj2dQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (746,'sandwichera eléctrica',' electrodoméstico',19,30,'https://walmartgt.vtexassets.com/arquivos/ids/804485-800-450?v=638811969041500000&width=800&height=450&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (748,'purificador de aire',' hogar',55,15,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQrli_b6vtFELdWp6dFJwkbQ-Zxe75MWxFmMQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (749,'humidificador',' hogar',28,20,'https://walmartgt.vtexassets.com/arquivos/ids/912505/deshumidificador-durabrand-25-l-con-pantalla-led-6953856908256.webp?v=638993544168070000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (750,'deshumidificador',' hogar',60,10,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRGh9JtGFy53W5U9Uk-7tQRUp24_aai6z3ngQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (751,'calentador portátil',' hogar',25,25,'https://cemacogtb2b.vtexassets.com/arquivos/ids/422943/1134300_1.jpg?v=638509320279830000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (752,'ventilador de pedestal',' ventilación',30,20,'https://gt.epaenlinea.com/media/catalog/product/cache/3034a2b6b3920624b5efe71d695de8fc/1/9/19988337-8bbe-49da-b5e6-b68e24478cb3.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (753,'aire acondicionado portátil',' climatización',120,10,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSBTHNrv0HYm33-F7DDlM9a48tFgiJFgpbuJA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (754,'aspiradora compacta',' limpieza',65,15,'https://gt.epaenlinea.com/media/catalog/product/cache/7ef93ababdbb898b8ca22b335822a42b/7/0/707b2f25-dd91-4539-8e7b-817fba595480.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (755,'robot aspirador',' limpieza',150,8,'https://m.media-amazon.com/images/I/61VSBl9bR6L._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (756,'escoba eléctrica',' limpieza',40,18,'https://m.media-amazon.com/images/I/51VUT28qIOL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (757,'limpiador a vapor',' limpieza',55,12,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQZDu57P9THiCX0vCw2t9wlvhceYgBP7HrLBg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (759,'zapatera metálica',' almacenamiento',18,25,'https://m.media-amazon.com/images/I/81h5roG1rDL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (760,'perchero de pared',' organización',10,35,'https://m.media-amazon.com/images/I/71tnK4P7tiL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (761,'estante plástico',' almacenamiento',22,20,'https://d39d5keehoigyv.cloudfront.net/images/upload/8514/card/64cd6ef19e6eb8.08446897.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (763,'mesa auxiliar',' muebles',35,18,'https://walmartgt.vtexassets.com/arquivos/ids/686706/24670_01.jpg?v=638678970633000000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (764,'silla plástica',' muebles',12,60,'https://guateplast.com/wp-content/uploads/2022/03/Silla-Bistro-Blanca.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (765,'banco plegable',' muebles',10,50,'https://centralmarket.gt/images/detailed/50/638051.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (767,'mosquitero para cama',' protección',9,40,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQkPl9ltJZoFH04O8td8P2OjNX3X-BTC4gSwg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (768,'repelente eléctrico',' hogar',6,70,'https://cdn.kemik.gt/2026/03/9000000004837-1200x1200-3.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (769,'insecticida en aerosol',' limpieza',5,90,'https://lacolonia.vtexassets.com/arquivos/ids/162658-800-800?v=636843696048970000&width=800&height=800&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (771,'limpiavidrios',' limpieza',3,100,'https://cleandepot.com.gt/wp-content/uploads/2023/03/PANO-DE-MICROFIBRA-EL-CASTOR.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (772,'paños de microfibra pack',' limpieza',4,120,'https://gt.epaenlinea.com/media/catalog/product/cache/200d1c1e4e9e1e0b76530de77567e779/1/a/1a244e36-b23d-483b-aacb-05838435b19a.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (774,'rodillo quitapelusa',' limpieza',4,95,'https://walmartgt.vtexassets.com/arquivos/ids/799478-800-450?v=638803563062600000&width=800&height=450&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (775,'detergente en polvo',' limpieza de ropa',6,80,'https://walmartgt.vtexassets.com/arquivos/ids/841368-800-450?v=638875134282070000&width=800&height=450&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (777,'suavizante concentrado',' ropa',6,75,'https://walmartgt.vtexassets.com/arquivos/ids/947694-800-450?v=639052930403400000&width=800&height=450&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (973,'espejo portátil LED',' accesorios',18,45,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS-rRhaYqofXbELEpVa7jW7aSPFGVpdZJdpvA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (974,'maletín maquillaje profesional',' accesorios',30,25,'https://www.dressygt.com/cdn/shop/files/DB718044-99E4-4746-8EA6-1654FE371AFD_2048x.png?v=1766154930');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (975,'pads desmaquillantes reutilizables',' cuidado facial',6,100,'https://walmartgt.vtexassets.com/arquivos/ids/833914/35625_01.jpg?v=638859489947930000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (976,'pinza para cejas',' herramientas',3,150,'https://walmartgt.vtexassets.com/arquivos/ids/519644-800-450?v=638484143260970000&width=800&height=450&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (977,'afilador doble cosmético',' herramientas',3,140,'https://seir.com.gt/wp-content/uploads/2022/06/CCO-14RPA1.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (978,'bolsa organizadora maquillaje',' accesorios',10,85,'https://img.pacifiko.com/PROD/resize/1/1000x1000/YzFiNzA5Yz_2.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (979,'cuaderno universitario',' útiles escolares',4,150,'https://www.officedepot.com.gt/medias/40911.jpg-515ftw?context=bWFzdGVyfHJvb3R8NTc2Mjl8aW1hZ2UvanBlZ3xhRGhsTDJneU55OHhNVFE0Tnpnd05qTTFOelV6TkM4ME1Ea3hNUzVxY0dkZk5URTFablIzfDc0NWNlZTNkZWQwMTVhMDcxMDg3ODVkYzFlNzY4MDUzYTM1ZmU0MGMzYjk2MDE2OGJkMDk1YzllYTUzMzkwMDI');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (980,'cuaderno cuadriculado',' útiles escolares',4,140,'https://platino.com.gt/image/cache/catalog/product/694cf0ff27f87_12593-CUADROS-1000x1000.jpg.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (982,'lápiz HB',' escritura',1,300,'https://platino.com.gt/image/cache/catalog/product/694cf98badfc0_51969-HB-1000x1000.jpg.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (983,'lápiz de color pack 12',' dibujo',5,120,'https://walmartgt.vtexassets.com/arquivos/ids/634093/53061_02.jpg?v=638641827572070000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (984,'bolígrafo azul',' escritura',1,250,'https://cdn.kemik.gt/2024/10/PRECISION-BOLIGRAFO-07-1200X1200-1.-500x500.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (986,'bolígrafo rojo',' escritura',1,230,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRJBOxK4GU3uhfKnkjDEQeN7AXgUsAj4-oh-Q&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (988,'resaltador',' útiles',1,200,'https://walmartgt.vtexassets.com/arquivos/ids/925037/resaltadores-pen-gear-de-colores-surtidos-3-uds-6941288732341.jpg?v=639016986671300000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (989,'borrador blanco',' útiles',1,220,'https://dismartgt.com/cdn/shop/files/PostdeInstagramPromociondeCarniceriaModernoNaranja_41.png?v=1755722319&width=1080');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (990,'sacapuntas',' útiles',1,210,'https://platino.com.gt/image/cache/catalog/product/694cef94a7601_13424-600x315w.jpg.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (991,'regla 30cm',' geometría',1,190,'https://walmartgt.vtexassets.com/arquivos/ids/942296/juego-de-geometria-maped-flexible-30-cm-4-pzas-3154142443045.jpg?v=639045447606230000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (992,'compás escolar',' geometría',3,120,'https://walmartgt.vtexassets.com/arquivos/ids/924940-800-450?v=639016984303970000&width=800&height=450&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (994,'escuadras pack',' geometría',2,140,'https://www.officedepot.com.gt/medias/000002667T4.gif-300ftw?context=bWFzdGVyfHJvb3R8MjE4NTV8aW1hZ2UvZ2lmfGFHWXhMMmcyTUM4NU1UVTJOVEU1TWpNeE5URTRMbWRwWmd8MjgzNzU0MzMwMDllZGI4YjVjMzQzM2RkNmM1M2Y5YWI0Mzg0MzViMzc5ODdiMGI3N2IzMjg1MmJiYmMyNTdiMQ');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (995,'mochila escolar',' accesorios',18,60,'https://img.pacifiko.com/PROD/resize/1/1000x1000/OWRiYzRjMj_6.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (996,'lonchera',' accesorios',9,90,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS2Bw2teP8qv9xpTv99XeZxSXKodksdr-sm-w&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (997,'estuche escolar',' accesorios',6,100,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSQuEmq1S5BWd0GurO_HBYKkdRDIYthC5qfOQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (998,'carpeta plástica',' organización',3,180,'https://dismartgt.com/cdn/shop/files/libreta02_60.png?v=1706568023&width=460');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (999,'folder manila',' organización',1,300,'https://dismartgt.com/cdn/shop/files/PostdeInstagramPromociondeCarniceriaModernoNaranja-2025-09-08T154619.638.png?v=1757368007&width=1080');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1000,'archivador',' organización',4,120,'https://www.officedepot.com.gt/medias/40683.jpg-515ftw?context=bWFzdGVyfHJvb3R8ODg0MzN8aW1hZ2UvanBlZ3xhRFkxTDJnMk5DOHhNVEkwTnpBM09Ea3pNalV4TUM4ME1EWTRNeTVxY0dkZk5URTFablIzfGNmOGRiODQ3ZTk3MWMwZmM2ZDFmNGMzM2JkNWNlNGM0NmEyZmNmZDU2MTY5NTU3NjEzMmYxM2YzNGM5NDk1NjA');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1001,'hojas blancas pack',' papel',6,80,'https://m.media-amazon.com/images/I/51GKMyMSWYL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1003,'cartulina',' manualidades',1,200,'https://dismartgt.com/cdn/shop/products/cartulinaindexverde_Mesadetrabajo1.png?v=1642453750&width=626');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1004,'papel construcción',' manualidades',1,220,'https://img.pacifiko.com/PROD/resize/1/500x500/NTdmZTBjMG.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1005,'pegamento blanco',' manualidades',2,180,'https://walmartgt.vtexassets.com/arquivos/ids/924768/pegamento-pen-gear-liquido-blanco-60-g-6941288731986.jpg?v=639016983625900000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1006,'barra de pegamento',' manualidades',1,190,'https://m.media-amazon.com/images/I/71Mscy+dhtL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1007,'tijeras escolares',' herramientas',3,130,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS67_3XoIs6TVgaTjJNmCLjAqCyGNZmFspxHA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1008,'cinta adhesiva',' útiles',1,200,'https://platino.com.gt/image/catalog/product/694ced8b13ac8_11173.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1009,'corrector líquido papel',' escritura',2,160,'https://utilesdehonduras.com/wp-content/uploads/2021/07/1008441001-350x350.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1011,'marcadores escolares pack',' dibujo',5,100,'https://cdn.kemik.gt/2024/10/CAJA-MARCADORES-80-COLORES-1200X1200-1.-500x500.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1012,'crayones pack 12',' dibujo',4,120,'https://platino.com.gt/image/cache/catalog/product/694cf42b28ac9_18481-1000x1000.jpg.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1013,'acuarelas escolares',' pintura',5,90,'https://m.media-amazon.com/images/I/81HUc0tALBL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1015,'plastilina pack',' manualidades',4,110,'https://cemacogt.vtexassets.com/arquivos/ids/613448-800-800?v=638439195021500000&width=800&height=800&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1016,'bloc de dibujo',' arte',6,80,'https://www.elauladepapeloxford.com/wp-content/uploads/2021/04/400148232_Bloc_Dibujo_A4_Liso.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1018,'calculadora básica',' matemáticas',9,70,'https://libreriaprogreso.com/wp-content/uploads/2020/10/202113-IM.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1019,'calculadora científica',' matemáticas',15,50,'https://cdn.kemik.gt/2025/02/61VTL4ZSNzL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1020,'agenda escolar',' organización',7,85,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQUcHFba7QacVlnCNO2ExKRKGKD2samAOtZoQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1021,'etiquetas adhesivas',' organización',2,150,'https://img.kwcdn.com/product/fancy/ebd50258-640b-4a78-b657-25493433eee0.jpg?imageMogr2/auto-orient%7CimageView2/2/w/800/q/70/format/webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1022,'marcadores de pizarra',' útiles',3,120,'https://cdn.kemik.gt/2024/12/9000000002900-1200x1200-01.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1023,'borrador de pizarra',' útiles',3,130,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR0KK-IMIEOk57VO1On2s8LPH2UTA9wKwvELw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1024,'rotafolio',' presentación',12,40,'https://platino.com.gt/image/cache/catalog/product/69a9279f673df_20488-250x250.jpg.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1025,'puntero láser',' presentación',10,60,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR2CqRCruyn231bzCsZamAES8oJ0qznhBsCyQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1026,'mochila con ruedas',' accesorios',35,30,'https://img.pacifiko.com/PROD/resize/1/1000x1000/ZWVkODM5Mj_4.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1027,'botella escolar',' accesorios',5,100,'https://platino.com.gt/image/cache/catalog/product/694cf85edd916_20954-250x250.jpg.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1028,'lonchera térmica',' accesorios',9,80,'https://chilero.com/cdn/shop/files/23040..jpg?v=1747065218&width=840');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1029,'cuaderno espiral profesional',' útiles escolares',4,120,'https://platino.com.gt/image/cache/catalog/product/694cf6361a491_19738_3-320x320.jpg.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1030,'libreta pequeña',' útiles escolares',3,150,'https://walmartgt.vtexassets.com/arquivos/ids/753502/45699_01.jpg?v=638745651926900000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1031,'lápiz mecánico',' escritura',2,180,'https://platino.com.gt/image/catalog/product/694cf90e97afd_50899.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1033,'bolígrafos gel pack',' escritura',4,140,'https://walmartgt.vtexassets.com/arquivos/ids/925950/boligrafos-pen-gear-de-gel-disenos-stitch-surtidos-4-pzas-6939540590280.jpg?v=639016993764370000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1034,'marcador borrable',' útiles',2,160,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS8UXRM2swFooU6vM7MwS6hEQsa-y-hwX-0mQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1036,'borrador moldeable',' útiles',1,170,'https://platino.com.gt/image/catalog/product/694cf02916fe9_13733.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1037,'sacapuntas doble',' útiles',2,160,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRv0DQXLfr9JtACaDtoodi1cilCSNTL8YmQTQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1038,'regla flexible',' geometría',2,140,'https://platino.com.gt/image/cache/catalog/product/694cf51e7415f_19095-1000x1000.jpg.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1039,'compás metálico',' geometría',4,90,'https://i5.walmartimages.com/asr/582769a0-5aa2-47ea-9c12-545adecac0bd.f67a860e55d7787dec6373d83f3bff02.jpeg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1041,'escuadra profesional',' geometría',3,100,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSrOARqaiCZXTe502sxH31RaIXWJ1rbWhlDeA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1042,'mochila ergonómica',' accesorios',25,40,'https://gadguat.com.gt/wp-content/uploads/2025/01/Plantilla-Molvu-26.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1043,'mochila impermeable',' accesorios',28,35,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT-GMuF_IoeKviyV6eCptsFc3rOQbWVoq-7cA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1045,'estuche grande',' accesorios',8,70,'https://moonstone-gt.com/cdn/shop/products/71foEKlinEL._AC_SL1024.jpg?v=1600903674');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1047,'archivador metálico',' organización',6,90,'https://platino.com.gt/image/catalog/product/694ced60946e7_10264.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1048,'separadores de hojas',' organización',3,150,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQJ35VGq7jhFvw-irh52vrZ4BBkLYPIgI0n1g&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1049,'hojas recicladas pack',' papel',6,100,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQYHMKmNhW9U-PbfFUiPIV28rUPDq5R8kGyxA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1050,'papel bond pack',' papel',7,90,'https://walmartgt.vtexassets.com/arquivos/ids/942280/papel-bond-facela-multiusos-tamano-carta-500-hojas-0768497167544.jpg?v=639045447547570000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1051,'cartulina brillante',' manualidades',2,180,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT2q29m7t6iKJGOuQWsZnRhNzbBUCe4qVO40A&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1052,'papel crepé',' manualidades',1,200,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSV9obg5zqtQcEFh3E_SAb66xzm61ThcYs5dg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1053,'silicón líquido',' manualidades',2,150,'https://walmartgt.vtexassets.com/arquivos/ids/816259/40039_01.jpg?v=638833872179730000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1054,'silicón en barra',' manualidades',2,160,'https://bodegagt.vtexassets.com/arquivos/ids/816134/33746_01.jpg?v=638833863181600000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1055,'tijeras punta redonda',' herramientas',2,140,'https://walmartgt.vtexassets.com/arquivos/ids/753326/28653_01.jpg?v=638745649969370000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1056,'cinta masking tape',' útiles',2,180,'https://seir.com.gt/wp-content/uploads/2025/02/MSK-2PFC1.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1058,'corrector blanco',' escritura',2,140,'https://platino.com.gt/image/catalog/product/694ced7db87b3_11069.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1059,'marcadores permanentes pack',' dibujo',6,100,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQdcF0cCiO2eNegrk4k2AkPiF45yPvSAMdHTA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1060,'crayones jumbo',' dibujo',4,110,'https://platino.com.gt/image/catalog/product/694cfa808141f_56174.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1062,'pinceles finos pack',' pintura',4,90,'https://platino.com.gt/image/catalog/product/694cf9075b97d_50859.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1063,'plastilina colores variados',' manualidades',5,100,'https://walmartgt.vtexassets.com/arquivos/ids/857135/45747_01.jpg?v=638895852504770000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1064,'bloc de notas adhesivas',' organización',3,150,'https://img.pacifiko.com/PROD/resize/0/500x500/280795.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1066,'cuaderno tapa dura',' útiles escolares',6,80,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRiz7kL4CKc2BIn32ziom_koJZTXdPCQ10BHA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1067,'calculadora solar',' matemáticas',10,60,'https://walmartgt.vtexassets.com/arquivos/ids/925431-800-450?v=639016990533400000&width=800&height=450&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1068,'calculadora gráfica',' matemáticas',35,25,'https://m.media-amazon.com/images/I/61bASZHfDFL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1069,'agenda académica',' organización',8,75,'https://acosa.com.gt/wp-content/uploads/2025/03/783-2033239-1-1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1071,'marcador fluorescente',' útiles',2,170,'https://centralmarket.gt/images/detailed/36/20709001.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1072,'borrador magnético pizarra',' útiles',3,120,'https://acosa.com.gt/wp-content/uploads/2025/03/A47548.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1073,'rotafolio portátil',' presentación',14,30,'https://img.pacifiko.com/PROD/resize/1/500x500/ZTEzZGRkN2.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1074,'puntero extensible',' presentación',9,50,'https://m.media-amazon.com/images/I/41LE4ZAzV-L._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1076,'botella deportiva escolar',' accesorios',6,95,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRHXxkYZOqXNQPOvI5X2oRNBvF37VxvF-ydoA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1077,'lonchera infantil',' accesorios',8,85,'https://cdn.prod.website-files.com/648cf037ee8c1be65b299409/69160fecc16f091ff4476faf_Lonchera%20L-78%20Azul.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1078,'lonchera con compartimentos',' accesorios',10,70,'https://cemacogtb2b.vtexassets.com/arquivos/ids/2696828-800-800?v=639030448122630000&width=800&height=800&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1079,'hamaca inflable portátil',' relax playa',18,40,'https://m.media-amazon.com/images/I/71bc09Xhx1L.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1080,'ducha solar portátil',' camping',22,35,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS9QL02S8VICh2tyHkAc5J2ODzL9Vh9kLPOUA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1081,'ventilador con spray de agua',' enfriamiento',13,60,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQUJp5VLYp7llGTYM69MnWaZw6xL5wgDxHmSQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1082,'hielera mochila',' transporte frío',25,30,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSiAakZNGQWIEn2Pdt89OJ2-Hu_KAh3oVwlxw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1083,'máquina portátil de raspados',' bebidas',28,25,'https://i5.walmartimages.com/asr/3d4b332d-0146-4ac4-b3ee-2148b87a65ad.50e60ad6052216a2d5e7324cd5d3da49.jpeg?odnHeight=612&odnWidth=612&odnBg=FFFFFF');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1085,'sombrilla con anclaje arena',' playa',19,35,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQO3TB0w8xqkFHXX4khrooONPA3ki-dFoYY6A&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1086,'silla playa reclinable ligera',' descanso',30,25,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS2UAIqM8AwkH1-7QnxqZawYAZqNkplHSGzBw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1088,'lámpara solar exterior',' iluminación',14,45,'https://mitecno.gt/image/cache/catalog/145-288/00215/Lampara-solar-Exterior-550x550.jpg.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1089,'repelente pulsera natural',' protección',7,80,'https://static.sweetcare.com/img/prd/488/v-638618187580845856/salustar-016621zr-1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1090,'toalla compacta microfibra',' viaje',9,70,'https://img.pacifiko.com/PROD/resize/1/1000x1000/YTY3ZjgyMT_7.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1092,'vaso térmico frío/calor',' bebidas',11,85,'https://siman.vtexassets.com/arquivos/ids/7056745-800-auto?v=638875188029300000&width=800&height=auto&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1093,'dispensador bebidas portátil',' fiestas',15,50,'https://cemacogt.vtexassets.com/arquivos/ids/3050087-800-800?v=639063006063300000&width=800&height=800&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1094,'set picnic compacto',' camping',35,20,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ-fStCugKVQrhASqS3prCrwk-kFJKPs0TH9g&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1096,'encendedor eléctrico recargable',' camping',10,60,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTJ0ktHNt5A4yyxKIEiNXfQ5XxZoIdMCVydtw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1097,'bolsa seca impermeable',' playa',12,75,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTd9Adq1nKOh-WWSALbWG9JOzkrkqGbDdch5w&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1098,'funda impermeable celular',' playa',6,120,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRxFpnTGbdaDCGH30lOUml7hQmLMRV8cUcneA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1099,'lentes de sol polarizados premium',' accesorios',18,55,'https://streeterss.com/cdn/shop/products/image00009_1024x1024@2x.jpg?v=1630786726');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1101,'gorra con ventilación',' accesorios',9,80,'https://m.media-amazon.com/images/I/61YOyg5U0cL._AC_UY350_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1102,'sandalias antideslizantes',' calzado',14,70,'https://m.media-amazon.com/images/I/71sHCRc02LL._AC_UF350,350_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (890,'pegamento para pestañas',' maquillaje ojos',4,135,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTNQizHKSw6hR9z7mc0PX0Qysv4D8oCyfz3vA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (891,'lápiz para cejas',' maquillaje cejas',4,120,'https://i5.walmartimages.com/asr/bb0edb9f-b214-4bd6-bf88-dbe940afe982.6dcce707558871373f4b76506099b2c6.jpeg?odnHeight=612&odnWidth=612&odnBg=FFFFFF');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (892,'gel para cejas',' maquillaje cejas',5,100,'https://m.media-amazon.com/images/I/71Jhyhs+7ES._AC_UF1000,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (893,'sombra para cejas',' maquillaje cejas',6,90,'https://www.alaysaguatemala.com/wp-content/uploads/2021/04/4056201-Polvo-para-cejas.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (894,'labial mate',' maquillaje labios',6,150,'https://i.ebayimg.com/images/g/Of0AAeSwVtZoq8FJ/s-l1200.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (895,'labial gloss',' maquillaje labios',5,140,'https://m.media-amazon.com/images/I/71-e57iHT5L._AC_UF1000,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (896,'delineador de labios',' maquillaje labios',4,130,'https://www.dressygt.com/cdn/shop/files/S7358cc299d794b0092510fb55abfd01bX_2048x.webp?v=1775826598');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (897,'bálsamo labial',' cuidado labios',4,160,'https://laboratoriosbabe.com/wp-content/uploads/2025/03/babe_LIP_CHEEK_1b-604x839.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (898,'set de brochas',' herramientas',15,50,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSUra12yatXl1cgFp7BggiLO1h3_GCFZ0vTRg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (900,'limpiador de brochas',' herramientas',7,80,'https://m.media-amazon.com/images/I/7113hS7TVIL._AC_UF1000,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (901,'primer facial',' maquillaje',9,70,'https://belcorp.esika.com/pe/wp-content/uploads/sites/11/2019/02/1esika-primer-perfect-stay.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (902,'fijador de maquillaje',' maquillaje',9,75,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQvRw3Mryzzji_2I4wfSpTz2hBpbEbs9-WEeA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (903,'desmaquillante',' cuidado facial',5,120,'https://dermacentergt.com/wp-content/uploads/2026/04/P028693.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (905,'crema hidratante',' cuidado facial',8,100,'https://glowskincaregt.com/cdn/shop/files/1d31c91c-14fc-40b0-8412-2f9f469157c6.jpg?v=1755020666&width=1080');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (906,'protector solar facial',' cuidado facial',10,90,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQmqMX8XcnLRhEF4QFpQtkJKL-0FRcF-Uoipw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (907,'exfoliante facial',' cuidado facial',7,95,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTCU-FlQMcUsnqDKDu_DCbdTWKBisp3fqM9Ww&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (909,'aceite facial',' cuidado facial',8,85,'https://cloudinary.images-iherb.com/image/upload/f_auto,q_auto:eco/images/oil/oil00100/l/49.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (910,'tónico facial',' cuidado facial',7,90,'https://cosmeticos24h.com/cdn/shop/files/9fcaeWJB5-QpMYP06Oj0As_1_gps_generated.png?v=1776080920');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (912,'polvo traslúcido',' maquillaje facial',8,70,'https://m.media-amazon.com/images/I/712K2Kv52YL._AC_UF350,350_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (913,'iluminador líquido',' maquillaje facial',8,75,'https://cdn.kemik.gt/2025/12/714zCFlRRZL.-500x500.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (914,'paleta de contorno',' maquillaje facial',11,60,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTAXo6AsZUav9pa64oNd2edrJAQk6KFAnx-zg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (916,'delineador en gel',' maquillaje ojos',6,95,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTPxekh3yxeq6M8OxXfSOXzCxSLhW7lwkXexw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (917,'rímel a prueba de agua',' maquillaje ojos',7,100,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSGzR7e8-1u1vOjs-4OuHrgZX82H5E_9UDljA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (918,'kit de cejas',' maquillaje cejas',9,70,'https://m.media-amazon.com/images/I/71fBhatzpLL._AC_UF1000,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (919,'labial líquido mate',' maquillaje labios',6,140,'https://m.media-amazon.com/images/I/61KIqFYCSiL._AC_UF350,350_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (920,'lip tint',' maquillaje labios',6,120,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSH9r-SZ3YWevijMdT0CkzFXlujKqfuPkQKrw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (921,'aceite labial',' cuidado labios',5,130,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRu1AtCSfGIyGpVmiEffOMKGZwt0RKzwGAUOQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (922,'organizador de maquillaje',' accesorios',12,60,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR-891uwbAyga94nKBeLsyRGOapL1G_c-QQrQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (923,'espejo con luz LED',' accesorios',20,40,'https://m.media-amazon.com/images/I/81H60-d4upL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (924,'kit completo maquillaje',' set',25,35,'https://m.media-amazon.com/images/I/81+SdXjWKTL._AC_UF1000,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (925,'toallitas desmaquillantes',' cuidado facial',4,150,'https://www.amway.com.gt/img_pict/260_Catalog/Products/large/260_124811.jpg?20261813');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (926,'rizador de pestañas',' herramientas',4,140,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQv73OnY9i7RTqDssqBb-HhuXTt8ulaIF-23g&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (927,'sacapuntas cosmético',' herramientas',2,160,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQL9mA2oTuvNYv79NjXcz0Tz9cdF55PUUnWaQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (929,'base en barra',' maquillaje facial',11,70,'https://m.media-amazon.com/images/I/51Y2sHhvS+L._AC_UF1000,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (930,'corrector en crema',' maquillaje facial',8,85,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRpLeqEFWS3gjsTUrKTqbQ1oZHzA6rrTmW4Bg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (931,'polvo suelto',' maquillaje facial',9,75,'https://m.media-amazon.com/images/I/512OUGvd6QL._AC_UF1000,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (932,'rubor en crema',' maquillaje facial',7,90,'https://m.media-amazon.com/images/I/71phQLMM0nL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (934,'contorno en polvo',' maquillaje facial',10,65,'https://m.media-amazon.com/images/I/61Vj+H-ouPL._AC_UF1000,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (935,'paleta profesional de sombras',' maquillaje ojos',18,40,'https://m.media-amazon.com/images/I/81LTAQKXhbL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (936,'delineador tipo plumón',' maquillaje ojos',6,100,'https://static.wixstatic.com/media/8b7e92_f1d217d5d6c6419abc134a917a7ac4cf~mv2.jpg/v1/fill/w_480,h_480,al_c,q_80,usm_0.66_1.00_0.01,enc_avif,quality_auto/8b7e92_f1d217d5d6c6419abc134a917a7ac4cf~mv2.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (938,'máscara volumen extremo',' maquillaje ojos',7,120,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQmIk9bWAjI7nrhTYLLr1WQNojmtfg_CGh1VA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (939,'pestañas 3D',' maquillaje ojos',5,130,'https://m.media-amazon.com/images/I/81Zv4YeHNVL._AC_UF350,350_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (941,'pomada para cejas',' maquillaje cejas',7,90,'https://m.media-amazon.com/images/I/71FgzEObJ7L._AC_UF1000,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (942,'fijador transparente cejas',' maquillaje cejas',5,95,'https://www.ninacosmeticos.com.gt/cdn/shop/files/browminationbrowgel_fijadordecejas.png?v=1772933050');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (943,'kit cejas profesional',' maquillaje cejas',10,60,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTFrfNwEkXxvm_HY_QNL6GM79d8rM1VtE0eNQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (945,'gloss con brillo',' maquillaje labios',5,135,'https://m.media-amazon.com/images/I/81mPG65aFjL._AC_UF1000,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (946,'perfilador de labios',' maquillaje labios',4,120,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqvRbyjVnCeZPjryl2IYmCN9ucTnTFjJDWwA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (947,'exfoliante labial',' cuidado labios',4,130,'https://m.media-amazon.com/images/I/61u7kgchalL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (948,'set brochas profesional',' herramientas',20,40,'https://www.dressygt.com/cdn/shop/files/b2692324-15aa-4659-b6a4-b8aa5efd9140.png?v=1776196483');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (949,'esponja tipo beauty blender',' herramientas',3,170,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS2UmQp8cZPSml5U0F-Aemc7QoA5Jpy6TeSHA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (950,'tapete limpiador brochas',' herramientas',6,85,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR4KW5Y2BU3bcs6DmOs73CuuG0fbjVXtCPzBw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (951,'primer matificante',' maquillaje',10,60,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTM6RAvL2MItrGkCXQ7Q8qm4GjQR4SKrDhWPg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (952,'spray fijador larga duración',' maquillaje',10,70,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQw6DTkS1CMSMNwjCOk_ItRVhh53wAfFynNDg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (953,'leche desmaquillante',' cuidado facial',6,110,'https://cemacogt.vtexassets.com/arquivos/ids/303655/998181_1.jpg?v=638439147758570000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (954,'agua de rosas facial',' cuidado facial',6,95,'https://dulawellness.com/cdn/shop/files/Agua-de-rosas-pequeno-web-cuadrada_1080x.png?v=1759357446');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (955,'gel hidratante facial',' cuidado facial',8,90,'https://proto-col.gt/wp-content/uploads/Facialgel.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (956,'bloqueador solar facial',' cuidado facial',10,80,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRc-6x-AfBLysRMEQzWlG7v6eQZiGCTAtRL9w&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (958,'mascarilla peel off',' cuidado facial',5,120,'https://simplicityar.vtexassets.com/arquivos/ids/189962-800-auto?v=638816251416770000&width=800&height=auto&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (959,'sérum facial',' cuidado facial',11,60,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTWygnWj3KQN4B88E-Wk2B4MshX8TqiERNWlQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (960,'esencia facial',' cuidado facial',11,55,'https://marykay.gt/wp-content/uploads/2019/05/Corrector-e-iluminador-de-ojos-MK.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (962,'polvo banana',' maquillaje facial',9,70,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTPfP9mhICn1NS1b_qM0koXFg1HY_qvpyG3DQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (963,'iluminador compacto',' maquillaje facial',9,65,'https://pielboliviana.com/wp-content/uploads/2025/12/Imagenes-pagina-2-3.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (965,'sombra glitter',' maquillaje ojos',6,100,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQWCwwQs4zFMmYHJ6usXpIp3pkYiKgVMqY2zQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (966,'delineador glitter',' maquillaje ojos',6,90,'https://www.ilusion.com/dw/image/v2/BHGD_PRD/on/demandware.static/-/Sites-catalog-ilusion/default/dw514bc719/images/hi-res/5294492.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (967,'rímel alargador',' maquillaje ojos',7,110,'https://media.falabella.com/falabellaCL/9645994_1/public');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (968,'gel fijador cejas color',' maquillaje cejas',6,95,'https://siman.vtexassets.com/arquivos/ids/6917020-500-auto?v=638834405168070000&width=500&height=auto&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (970,'tinta labial',' maquillaje labios',6,115,'https://m.media-amazon.com/images/I/712NgdDtMrL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (971,'bálsamo con color',' cuidado labios',4,130,'https://marykay.gt/wp-content/uploads/2026/03/CoralBlaze.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (972,'organizador acrílico maquillaje',' accesorios',13,50,'https://m.media-amazon.com/images/I/811Is6Usu0L._AC_UF1000,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1188,'arrancador portátil batería',' emergencia',65,25,'https://cemacogtb2b.vtexassets.com/arquivos/ids/190617-800-800?v=638493640046970000&width=800&height=800&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1189,'cables para batería',' emergencia',15,70,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRa19gB-10NDYGMcFYwRKqE2Qc1Zat5n2_cuA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1190,'linterna LED recargable',' emergencia',10,90,'https://walmartgt.vtexassets.com/arquivos/ids/504268/Linterna-Hyper-Tought-De-Emergencia-Recargable-Led-De-2-Watts-1-64346.jpg?v=638459087070800000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1191,'triángulos reflectivos',' seguridad',9,85,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQgwmTlbq6KbIWMVPCnFjaLOwVBd-4sFepMEw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1192,'extintor para auto',' seguridad',18,40,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRM9_AtezTID1UN69jU1PEIpGP4fpVWA07NQQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1193,'botiquín primeros auxilios',' seguridad',12,60,'https://es.senbolia-autoparts.com/uploads/202337186/car-fire-extinguisher-first-aid-kiteb3950dd-9404-450f-b192-9859a1acad5f.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1194,'organizador asiento trasero',' organización',14,75,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT0Bs98zpeL_Q8xYwyRAcgSaTINY7w7N3Iy2Q&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1196,'cubre volante',' accesorios',9,95,'https://walmartgt.vtexassets.com/arquivos/ids/828804/22942_01.jpg?v=638854366842200000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1197,'alfombrillas universales',' interior',18,60,'https://walmartgt.vtexassets.com/arquivos/ids/743255/48545_01.jpg?v=638736008450300000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1198,'protector tablero',' interior',13,70,'https://m.media-amazon.com/images/I/71y-543ZnlL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1199,'aromatizante auto premium',' fragancia',5,150,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQe7JZCf-X3GFHDUIxkyKZiNwc2IgJFankgvw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1201,'limpiador interior auto',' limpieza',6,130,'https://cemacogt.vtexassets.com/arquivos/ids/350892-800-800?v=638439255993000000&width=800&height=800&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1202,'limpiavidrios automotriz',' limpieza',5,140,'https://cemacogt.vtexassets.com/arquivos/ids/697177/1120456_4.jpg?v=638439011084570000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1203,'cera líquida auto',' cuidado',10,80,'https://cemacogt.vtexassets.com/arquivos/ids/571274/1086488_1.jpg?v=638439452157170000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1204,'shampoo para auto',' limpieza',7,100,'https://walmartsv.vtexassets.com/arquivos/ids/714143/52519_01.jpg?v=638796420106830000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1206,'cepillo llantas',' limpieza',4,150,'https://walmartgt.vtexassets.com/arquivos/ids/783046-800-450?v=638784462746570000&width=800&height=450&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1207,'esponja lavado auto',' limpieza',3,180,'https://seir.com.gt/wp-content/uploads/2022/09/260562-800-600.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1208,'manguera extensible',' lavado',15,70,'https://images-na.ssl-images-amazon.com/images/I/71nNf5-ZGKL._AC_UL495_SR435,495_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1210,'kit detailing auto',' limpieza',25,40,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR-8IF25F-bKBRxIup8nBGAJeSUWcHegjjiTA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1211,'pulidora eléctrica',' herramientas',55,20,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQXCBLJjLS8jJNeKZE4NqtPv1lfLEwo07cHvw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1212,'cera en pasta premium',' cuidado',12,70,'https://ferreteriavidri.com/images/items/large/36851.jpg?v=02');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1214,'protector UV interior',' cuidado',10,75,'https://img.pacifiko.com/PROD/resize/1/500x500/MTNkZDQ0Nj.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1215,'cubre auto impermeable',' protección',30,30,'https://walmartgt.vtexassets.com/arquivos/ids/837126/25322_02.jpg?v=638864779029400000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1216,'protector parabrisas hielo/sol',' protección',9,90,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRy4yff_d8adh7z1fTMNL0yNfutHD8lOwlrUQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1217,'ventilador USB auto',' accesorios',12,80,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTds82Qm8lT72uHGyub8aNi5nomnsHc-INPGg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1218,'mini nevera auto',' accesorios',45,25,'https://i.ebayimg.com/images/g/EBQAAOSwHlhjbRVU/s-l1200.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1219,'cooler eléctrico auto',' accesorios',60,20,'https://img.pacifiko.com/PROD/resize/1/500x500/Y2Q5OTg4N2.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1220,'mesa plegable asiento',' accesorios',18,50,'https://m.media-amazon.com/images/I/61E8IbfLc1L._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1221,'soporte tablet auto',' accesorios',13,60,'https://img.pacifiko.com/PROD/resize/1/500x500/N2E4YWZjZG.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1222,'adaptador bluetooth auxiliar',' audio',9,85,'https://www.electrostar.com.gt/cdn/shop/files/IMG-9523.webp?v=1749060517&width=1445');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1223,'antena radio corta',' accesorios',7,95,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQkOBXhF-A3tHQ8EfCrxNxh9IyKBXWRCHFAZA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1224,'luces LED interiores',' iluminación',15,70,'https://lucesguatemala.com/wp-content/uploads/2024/08/ANTENA-LED-RGB-CON-APP-5-1X1.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1226,'faros LED upgrade',' iluminación',35,40,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS6w2_5wloRLys2CNSQbap_PQerQWI8l0JwSg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1227,'luces neón auto',' iluminación',25,50,'https://i.ebayimg.com/images/g/ZD0AAOSwpeVnAonv/s-l300.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1228,'kit luces ambiente',' iluminación',22,60,'https://cdn.kemik.gt/2024/10/LUZ-48LED-CARRO-5V-1200X1200-7.-500x500.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1230,'dashcam HD',' seguridad',38,35,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQM3l8WNVkQDmJTokdi2sD9XzrDC1qOoI6LSw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1231,'dashcam 4K',' seguridad',75,20,'https://camarasdeseguridad.com.gt/5533-superlarge_default_2x/jc400p-dashcam-con-gps-y-dms-multiples-alarmas-2-camaras-ideal-para-flotas-vehiculares.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1232,'GPS tracker auto',' seguridad',28,50,'https://img.pacifiko.com/PROD/resize/1/500x500/NDFmZDU5M2.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1234,'bloqueo volante',' seguridad',18,60,'https://images-na.ssl-images-amazon.com/images/I/41fQP0HIlsL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1235,'bloqueo pedal',' seguridad',20,50,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTPB-j-dN_wN6QcVxHZszl2cooHHEfj5yFcng&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1236,'localizador llave bluetooth',' tecnología',12,80,'https://m.media-amazon.com/images/I/71DFnuZrDjL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1238,'escáner OBD2',' diagnóstico',22,55,'https://images-na.ssl-images-amazon.com/images/I/71eVULU6IOL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1239,'lector códigos auto',' diagnóstico',18,65,'https://i.ebayimg.com/images/g/LEsAAOSw0zpmWxhe/s-l1200.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1240,'diadema para telefono',' tecnología',15,70,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTUisfjAP8CX_zYlI2MvdnMxU0AuGkReUSXCw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1242,'cargador solar auto',' energía',25,35,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSpWSzIY1O1j5VYiEEGaPmQIrVigSgU2D4a8Q&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1243,'inversor corriente auto',' energía',40,30,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRmYtQs61h6qLE1tJi5CQQkzRTorMzMqbpD8A&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1244,'extensor encendedor',' energía',8,100,'https://m.media-amazon.com/images/I/61sCT2734HL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1245,'adaptador múltiple auto',' energía',10,90,'https://img.pacifiko.com/PROD/resize/1/500x500/ZmNhYjEzY2_1.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1246,'soporte cámara deportiva',' accesorios',14,60,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRoyh2uUpewlGMV5x2l0KEcXBLg7bfbaxlgOA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1247,'portaequipaje techo',' transporte',80,15,'https://rhinoaccesorios.com/wp-content/uploads/2023/07/barras-de-techo-6.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1248,'barras techo auto',' transporte',90,12,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT65lRnZY-HzHxDdJ-jmarcdlmnYRA7WFpU7A&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1249,'red maletero',' organización',10,85,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSa5hGGOymtI9qx_L_aBxM_yRAAcWfkiO6UtA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1250,'organizador maletero',' organización',16,70,'https://www.importacionesabu.com.gt/wp-content/uploads/2024/04/LF-7107.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1251,'protector asiento mascotas',' protección',20,50,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ2OVPzJ5E3i6vnYqlNzq1-a8gf-XlRmpxx0A&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1252,'rampa mascotas auto',' accesorios',35,25,'https://img.pacifiko.com/PROD/resize/1/1000x1000/ZjY3ZWE3YT.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1253,'cinturón seguridad mascotas',' accesorios',8,95,'https://img.pacifiko.com/PROD/resize/1/500x500/N2QzMGRlNj.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1254,'kit viaje auto',' accesorios',25,40,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSnOiehcCzPThFf8dKE_kMa9Y9aIWEdTGnZaQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1256,'soporte cuello asiento',' comodidad',11,80,'https://m.media-amazon.com/images/I/71vqFugpJHL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1257,'masajeador asiento auto',' confort',30,35,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQZoaIhDTD0GvG1hIUreSv4BG1S3RN9w2cnvA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1258,'cojín asiento ergonómico',' confort',18,60,'https://img.pacifiko.com/PROD/resize/0/1000x1000/c60c7380-5e29-47b6-b8ee-2aaf924fc4f91667429319.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1259,'calefactor auto portátil',' clima',20,45,'https://www.importacionesabu.com.gt/wp-content/uploads/2022-0840.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1261,'purificador aire auto',' salud',25,40,'https://img.pacifiko.com/PROD/resize/1/500x500/YTIzZjU5N2_872.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1262,'humidificador auto',' salud',12,80,'https://img.pacifiko.com/PROD/resize/1/500x500/NDUxYzBlMW.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1263,'ionizador aire auto',' salud',18,60,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRIcWOvmUbgNcsPqopweEtNw-acNsl-7wTn0A&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1265,'espejo punto ciego',' seguridad',5,150,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQO4NoRbEiXU_FAyW8lPXAnmT-pf1hpojSaIw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1266,'protector puertas golpes',' protección',7,120,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSrRhQcHgfsaf8_rFIz6wqZP9-hJB6Ur1sqiw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1267,'protector manijas',' protección',5,130,'https://mautolite.com.gt/wp-content/uploads/2024/01/Calcomanias-reflectivas-universales-OPEN-1.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1269,'calcomanías personalizadas',' decoración',5,140,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTD3t2hOCiRimlxfbJwRyrTcDbYVQwJfS2fbg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1270,'luces freno LED',' iluminación',14,70,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRwo2-EsRedfjWNCxQkfXNiWeXgrPWj-lcIRg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1272,'soporte dashcam doble',' accesorios',10,90,'https://cdn.kemik.gt/2025/04/IA2008-1000X1000-7-526x526.-500x500.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1273,'kit herramientas auto',' herramientas',30,35,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTDSUpGvJeDVSBPjHIw-MbT_4QHNa-8QRq1XA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1274,'gato hidráulico',' herramientas',45,20,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSyp5lkAL4FLBSfIwpyVZIaLtZcHdYqDcU-5A&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1275,'llave cruz',' herramientas',12,80,'https://seir.com.gt/wp-content/uploads/2022/04/LLCR-20D.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1276,'compresor aire portátil',' herramientas',35,30,'https://seir.com.gt/wp-content/uploads/2021/12/COMP-12.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1277,'kit emergencia completo',' seguridad',50,20,'https://autobazar.com.gt/wp-content/uploads/2023/01/ACCU064225.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1278,'kit premium automotriz',' set',120,15,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSsa-LcK32TgiSILagMzkOzoCwgCBXNUdkIjA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1279,'bandas de resistencia set',' entrenamiento',12,90,'https://images-na.ssl-images-amazon.com/images/I/81xjarWRI9L._AC_UL375_SR375,375_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1280,'pesas ajustables',' fuerza',45,30,'https://m.media-amazon.com/images/I/61N4JJYA0vL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1281,'kettlebell 10kg',' fuerza',25,40,'https://fitbarz.com.gt/wp-content/uploads/2025/04/KETTLEBELLS-10KG-SIN-FONDO.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1282,'cuerda para saltar inteligente',' cardio',11,80,'https://fitbarz.com.gt/wp-content/uploads/2025/04/Cuerda-de-Salto-1.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1283,'esterilla yoga premium',' yoga',18,70,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQNkJALfmOeTCPxw8OROhsYRPtIasNcApoMWQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1284,'rodillo espuma',' recuperación',15,60,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSX2NABthw8Wr5n12AwRATcOyXkL3xN6Gmqrw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1286,'barra dominadas puerta',' fuerza',20,50,'https://m.media-amazon.com/images/I/51AMmpWXWKL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1287,'guantes gimnasio',' accesorios',8,100,'https://cemacogt.vtexassets.com/arquivos/ids/2874534-800-800?v=639054647244130000&width=800&height=800&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1288,'cinturón lumbar gym',' protección',14,65,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ7ydtyA5Izhshe2_51kvpjd4L9gqYSFZhVzw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1290,'mochila deportiva',' accesorios',25,40,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR8U8Eju9n8oqJhngIeIqpXN-m2ewBExFx45Q&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1291,'reloj fitness',' tecnología',35,30,'https://img.pacifiko.com/PROD/resize/1/1000x1000/NjRjZjk5Nm_0_176.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1293,'báscula digital',' salud',18,50,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQi_UGdEvpWeqQLeUOmXbp8Vd_d75to6BhXog&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1294,'step aeróbico',' cardio',22,35,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT7jflS6_eqVhnlB1wafL6ATEg8Nc1nSHTzsg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1295,'disco deslizante',' core',9,80,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTuktlOjVYfp-WISoXsLUpTV_NsdsNVxKe9YQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1297,'saco de boxeo',' boxeo',60,15,'https://everlast.com.gt/wp-content/uploads/2025/06/P00001449.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1298,'guantes boxeo',' boxeo',25,40,'https://everlast.com.gt/wp-content/uploads/2025/06/P00003320-EliteCardio_Black_PDP-scaled.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1300,'chaleco con peso',' resistencia',40,30,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR4ZJk7Wycsq1Wxb241xgBkoi77D9avXZYQ9A&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1301,'tobilleras peso',' fuerza',15,70,'https://img.pacifiko.com/PROD/resize/1/500x500/ZTA3N2Q2ZT_1.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1302,'balón medicinal',' fuerza',20,50,'https://walmartgt.vtexassets.com/arquivos/ids/955035/balon-medicinal-athletic-works-3-kg-8567900105379.jpg?v=639065272735500000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1103,'zapatos acuáticos',' playa',16,60,'https://siman.vtexassets.com/arquivos/ids/6527103/104633950-1.jpg?v=638736706410370000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1104,'traje de baño térmico ligero',' ropa',22,40,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRN-Jtygkh9BTQccUsVbGmXymkMkjTYEMX-Nw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1105,'pareo multifuncional',' ropa',11,75,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQRoEJWZ90tqUR5WFWJM2l_YzDmIQvYiS8Yeg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1106,'mochila antiarena',' playa',20,35,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT_B1riguVunff5Qdw_8yl8bljUv9EXB6IH9w&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1107,'bolso térmico bebidas',' playa',17,45,'https://www.beguater.com/wp-content/uploads/2026/03/14-1-300x300.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1108,'hielera rígida con ruedas',' camping',60,15,'https://siman.vtexassets.com/arquivos/ids/1759888-800-auto?v=638767034300200000&width=800&height=auto&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1109,'ventilador solar portátil',' tecnología',18,40,'https://m.media-amazon.com/images/I/81FOwmLMKZL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1110,'mini aire acondicionado portátil',' tecnología',45,20,'https://cdn.kemik.gt/2025/05/6975548990158-1200x1200-4.-500x500.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1111,'rociador nebulizador exterior',' jardín',25,25,'https://cemacogtb2b.vtexassets.com/arquivos/ids/350743-800-800?v=639054442162100000&width=800&height=800&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1112,'piscina inflable con sombra',' jardín',55,15,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT3aq7KYGiXSaiTBN4u9HlFHOGYvg05LclQeA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1114,'colchoneta inflable ergonómica',' piscina',18,60,'https://m.media-amazon.com/images/I/81YkkwVaRoL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1115,'gafas snorkel panorámicas',' playa',20,50,'https://m.media-amazon.com/images/I/71sHR-zAuZL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1116,'aletas natación cortas',' deporte',22,45,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSv_fQgaEXKrzw5VZHNj7CzCr90goboQ8889g&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1118,'bolsa refrigerante botellas',' playa',15,60,'https://m.media-amazon.com/images/I/816qo6xmU6L.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1119,'enfriador rápido latas',' bebidas',9,90,'https://m.media-amazon.com/images/I/81dgbNDWZ+L._AC_UF1000,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1121,'máquina hielo compacta',' electrodoméstico',120,8,'https://sp-ao.shortpixel.ai/client/to_webp,q_glossy,ret_img/https://www.hisensecac.com/wp-content/uploads/2024/07/PORTATIL-Y-COMPACTO_640x440.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1122,'jarra infusionadora frutas',' bebidas',12,70,'https://m.media-amazon.com/images/I/81eRKx22p1L._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1123,'moldes hielo creativos',' cocina',7,100,'https://m.media-amazon.com/images/I/51rPtvlXyFL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1124,'botella con filtro frutas',' hidratación',10,85,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQg4pN3Dr5ZC1soC-HpzZGEgWSFkBSWJ-giEQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1126,'chaleco refrigerante',' ropa',25,30,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTR0sJ59XqfE81x42Xw_0EX7ShdUZsWlgQyUQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1127,'toalla refrescante',' accesorios',8,95,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSrv5bLC0IDj1wQGYIg7i7WGd_3gB-gL1OJQA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1129,'protector solar en barra',' cuidado',9,100,'https://cemacogt.vtexassets.com/arquivos/ids/2882153/1161330_1.jpg?v=639105631468830000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1130,'after sun gel',' cuidado',7,110,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSnxsfBw4-AhPShLGxZoT8zLCruB33nluxh9A&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1131,'kit hidratación deportiva',' deporte',18,60,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTKDe2CLLdNpfPkR7vPPkaZrgJe5t8_cFsj4A&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1132,'cinturón hidratación running',' deporte',12,80,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQZzQ8nLfuhFLXX8dD1O3cLDrefhtj01ChDbA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1133,'mochila hidratación correr',' deporte',30,25,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT7SJA8vjLPJx3fUDyijKVneA-GlQ8x1FjA-w&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1134,'hamaca doble portátil',' camping',28,30,'https://m.media-amazon.com/images/I/71gzALCLMPL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1135,'toldo portátil playa',' sombra',40,20,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRHmuX5CnLf_zVZz3QvnpeJMO30Jn_-5B0seQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1136,'carpa instantánea',' camping',55,15,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRd_8ySk5PBdhV72LLyXzVN4aKVUiy6_275eg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1137,'saco dormir ligero',' camping',25,35,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQdqxQ-Q04BG8A1oUegPVJ_rq4yNNJJWrsY4w&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1138,'colchón inflable compacto',' camping',30,30,'https://cemacogt.vtexassets.com/arquivos/ids/2931206-800-800?v=639054256304730000&width=800&height=800&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1139,'inflador eléctrico portátil',' accesorios',18,50,'https://img.pacifiko.com/PROD/resize/1/500x500/ZThiMjRlNj.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1140,'inflador manual compacto',' accesorios',8,80,'https://img.pacifiko.com/PROD/resize/1/500x500/N2UzZWQyMG.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1141,'kit reparación inflables',' accesorios',6,120,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQhoF1RAHe_BM5W1RP-tk9ezaQisTviBnTnAw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1143,'radio portátil solar',' tecnología',20,35,'https://m.media-amazon.com/images/I/819FwlXO5gL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1144,'linterna solar recargable',' iluminación',14,55,'https://img.pacifiko.com/PROD/resize/1/500x500/MTI5NzFlMm_1.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1146,'cuchillo multiusos camping',' herramientas',12,70,'https://cdn.kemik.gt/2022/07/KITSUPER-SMARTEC-1200X1200-5-1-526x526.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1147,'brújula portátil',' camping',5,120,'https://image.made-in-china.com/202f0j00WZsEiKBlfDGy/Camping-Survival-Compass-Glow-in-The-Dark-Compass-Survival-Gear-Copper-Compass-Esg13246.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1149,'protector térmico auto parabrisas',' auto',10,90,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQGkcNDFSm3zcBTZfgQ8vcNKbnW75ydrG2OSA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1150,'ventilador para auto USB',' auto',11,75,'https://cemacogt.vtexassets.com/arquivos/ids/356115/698832_1.jpg?v=638439166547300000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1152,'organizador auto verano',' auto',14,60,'https://cdn.kemik.gt/2024/01/2062-1200x1200-02.-500x500.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1153,'ducha portátil auto',' camping',30,25,'https://img.pacifiko.com/PROD/resize/1/500x500/MGZkYTc4Nj.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1154,'nevera portátil carro',' auto',45,20,'https://cdn.kemik.gt/2025/01/4566591200x12001.-500x500.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1155,'kit playa familiar',' set',35,20,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTaUfVNQOTE9F6J4nlmk2NTsslFNTNsAZ6a3A&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1156,'juego playa portátil',' entretenimiento',12,70,'https://walmartgt.vtexassets.com/arquivos/ids/758351/85068_01.jpg?v=638750625864830000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1157,'frisbee profesional',' deporte',7,100,'https://m.media-amazon.com/images/I/91VDJcyAMfL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1158,'red voleibol portátil',' deporte',25,30,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTuJWGDJtpOx8z_8ouAwCqRT-024vQAqZ8h4A&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1159,'balón playa resistente',' deporte',8,90,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSMcvtlDhkIs5o_xfYJn2P07hAGtKEHe7IUMA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1160,'cometa profesional',' entretenimiento',15,50,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ1Uq7AC0HiVnevqXvDpNKNNx7iqez1FpQreA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1161,'sombrilla inteligente UV',' tecnología',35,20,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRg8qp1gBeEg5Dhd5SnSnS0qLSj9iuV2zHVUA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1162,'cargador solar portátil',' tecnología',22,40,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTt-bXobl0-kDwqkwwcsVDmi6upsG0af8nsrg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1163,'power bank solar',' tecnología',28,35,'https://m.media-amazon.com/images/I/A1rSbRvlmHL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1164,'reloj deportivo resistente agua',' accesorios',18,60,'https://xiaomistore.com.gt/wp-content/uploads/828120Xiaomi20Smart20Band20820Pro20Light20Gray2053478.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1165,'pulsera fitness resistente agua',' tecnología',25,30,'https://images-na.ssl-images-amazon.com/images/I/612N%2BROE2dL._SL1001_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1166,'gafas deportivas UV',' accesorios',14,70,'https://walmartgt.vtexassets.com/arquivos/ids/958974-800-450?v=639068734223870000&width=800&height=450&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1167,'bolsa térmica picnic',' camping',16,55,'https://m.media-amazon.com/images/I/81ipwKcNd+L._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1168,'mochila plegable ligera',' viaje',12,80,'https://m.media-amazon.com/images/I/61ro2xhEvoL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1170,'clip sujeta toallas',' playa',4,150,'https://m.media-amazon.com/images/I/61hcOYlfl4L._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1171,'alfombra playa antiarena',' playa',18,40,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSF-fjVNuuRoVdANKZ3BF4CKM-X_P6DPIH5VQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1172,'sombrero plegable',' accesorios',10,85,'https://m.media-amazon.com/images/I/51iULgMOcvL._SS500_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1174,'traje neopreno ligero',' deporte',40,20,'https://m.media-amazon.com/images/I/61D1DjELzQL._AC_SL400_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1175,'bolsa hielo reutilizable',' cocina',4,120,'https://m.media-amazon.com/images/I/71tZttQLX5L._AC_UF1000,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1176,'enfriador botellas acero',' bebidas',20,35,'https://i.ebayimg.com/images/g/K9YAAeSw1t5osN7P/s-l1200.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1177,'dispensador bebidas fiesta',' eventos',18,45,'https://m.media-amazon.com/images/I/8147Hi8jXSL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1179,'cámara de reversa HD',' seguridad',35,40,'https://mitecno.gt/image/cache/catalog/1-144/00085/Retrovisor-para-Carro-DVR-camara-trasera-550x550.jpg.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1180,'sensor de parqueo',' seguridad',25,50,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRUbBUGhTSgqpk2wSCvajXdzCvuQcsQHEzUvA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1182,'cargador USB para auto',' energía',8,100,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTVY4xrYCMyvT4GR7IACSjoSwtzUkUzPu-44Q&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1183,'transmisor FM bluetooth',' audio',12,90,'https://i.blogs.es/01f20e/transmisor-fm-nulaxy/650_1200.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1184,'aspiradora portátil auto',' limpieza',20,60,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTUFU9Xyt81HxRP7nFdQU3M_FJ2fMQ26TfsOg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1186,'medidor presión neumáticos',' herramientas',8,110,'https://i5.walmartimages.com/asr/bb376c8f-7907-4d42-945a-007153dc7a87.0ed936172b0b232e00de464688061ed6.jpeg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1187,'kit reparación llantas',' emergencia',10,80,'https://m.media-amazon.com/images/I/71glz0dYEqL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1388,'libros cultura underground',' libros sobre subculturas',230,6,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRgGmxGPDCspKw-v5gNq1pTyGG4JzRGZQld4g&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1389,'libros minimalistas I',' libros con contenido simple y visual',140,10,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQktqaV8FQOHmctRbwASKi9885RneNEDgHPxw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1390,'libros experimentales IV',' libros con formatos poco tradicionales',250,5,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTP1yMuXxDcLV9C-wLjczxbKKo_1LH0s84V4w&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1391,'libros viajes extremos III',' historias de exploraciones inusuales',210,7,'https://librosrayuela.com/imagenes/9791387/979138771147.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1392,'libros supervivencia II',' guías prácticas de vida extrema',180,9,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSaaHbMXgE2OK-a_lu-u3I4Nzf75jDXjwseAw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1393,'libros hacking ético I',' libros sobre seguridad informática',260,6,'https://images-na.ssl-images-amazon.com/images/I/71ZbEAlygOL._AC_UL600_SR600,600_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1394,'libros psicología oscura I',' temas de conducta y mente',220,7,'https://m.media-amazon.com/images/I/718v2DbSFZL._AC_UF1000,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1395,'libros filosofía moderna II',' ideas contemporáneas explicadas',200,8,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR95AtUS8XMk9keXoobXmaMgwujoOMIYi-ypw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1396,'libros arte digital moderno',' libros sobre diseño y creación digital',240,6,'https://tienda.sophosenlinea.com/imagenes/9788425/978842536905.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1397,'libros autoexperimentos II',' libros basados en pruebas personales',180,9,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRkhBMd_jvMh-QpBOy-KQwbPs3rU7OdBUmPKQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1399,'libros storytelling II',' libros sobre contar historias',190,8,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT5sxMr9vnoTyohR2IAEcav4UvkVL_PN0WEjg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1400,'libros negocios raros I',' ideas poco comunes de negocio',230,6,'https://images-na.ssl-images-amazon.com/images/I/61r8ZhU5+yL._AC_UL600_SR600,600_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1401,'libros dinero alternativo IV',' formas no tradicionales de ingresos',210,7,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTg4NRnTr5KlpjgXLXvuEeJwGrLPOGynCIjOA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1403,'libros creatividad extrema III',' técnicas poco comunes para crear',180,9,'https://lirp.cdn-website.com/2fca060d/dms3rep/multi/opt/libro-creatividad-ed-catmulll-640w.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1404,'libros mindfulness XY',' libros de atención plena',170,10,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTXHBKXXvh4KifAk2EbkgeNFi2cIP7Hox2hkA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1405,'libros lenguaje corporal II',' análisis de gestos y señales',190,8,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRL2CZQ80i3g8gB0-l9vf-ODqMJmhte56Aopg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1407,'libros liderazgo moderno para campeones',' liderazgo actual y práctico',210,7,'https://img.pacifiko.com/PROD/resize/1/250x250/ZTliYjFjYj_1.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1408,'libros productividad extrema V',' métodos intensivos de trabajo',180,9,'https://m.media-amazon.com/images/I/81WoAknTqvL._UF350,350_QL50_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1409,'libros cultura geek',' temas de fandom y tecnología',200,8,'https://m.media-amazon.com/images/I/71ipCvEMZsL._AC_UF1000,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1411,'libros historia oculta II',' eventos poco conocidos',210,7,'https://images.cdn3.buscalibre.com/fit-in/360x360/ef/c7/efc79af8c9912920e8a98fdabe493268.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1412,'libros misterio real',' casos reales sin resolver',230,6,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSnooz4NrlIphWre_zeOl5Cz4wyOf6VH2_59Q&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1413,'libros conspiraciones internacionales',' teorías y análisis alternativos',220,6,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTNep37uXMmhGH6nSJ603M6X56nXDelDQQ7IA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1414,'libros espiritualidad moderna I',' prácticas espirituales actuales',200,8,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRYnVTDrwJD_MCEb7h04O0TQmPi90_E8CHnfw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1415,'libros astrología',' interpretación de signos y cartas',190,9,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQMoOniOzrLQp3N7AwUL3Ns3d5zLI1qSIXYKQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1416,'libros numerología II',' estudio de números y significado',180,9,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR4C0vQhc5tEryPMoAqip6GSLvwmHahDiXwkQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1417,'libros desarrollo personal',' métodos poco comunes de crecimiento',210,7,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT72_10-Qf5IFuNAaZOKnb1vLchkxi_Rs3IDg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1418,'libros biohacking I',' optimización del cuerpo y mente',250,6,'https://m.media-amazon.com/images/I/715lHFA5aNL._AC_UF1000,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1419,'libro inteligencia emocional',' desarrollo personal',15,50,'https://backoffice.max.com.gt/media/catalog/product/a/d/ad663adf43018791.jpg?optimize=high&fit=bounds&height=&width=');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1420,'libro hábitos atómicos',' productividad',19,45,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTbymaC865rF2z0_RY7D4eHVj0yR4JOYxhWYw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1421,'libro cómo hacer amigos',' psicología social',14,55,'https://m.media-amazon.com/images/I/71PzVbeSREL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1422,'libro el poder del ahora',' espiritualidad',16,40,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQYbjLisajjIfyS2eCGUegp-Rg1kdwLoqyL1w&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1423,'libro el monje que vendió su Ferrari',' superación',13,60,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTe_sl99zjIGfADw4g6XC8fjI_UoimOK3QI1w&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1424,'libro quien se ha llevado mi queso',' motivación',10,70,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSITiJklXkFcOf_AqetsLIil6Nhkgl2wyP-GA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1426,'libro pensar rápido pensar despacio',' psicología',22,30,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSqs2AdoioHkyLv83ru89J44PfDztyl9-LeXA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1427,'libro el arte de la guerra',' estrategia',11,80,'https://tienda.sophosenlinea.com/imagenes/9788410/978841009622.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1428,'libro padre rico padre pobre',' finanzas personales',13,65,'https://cdn.pacifiko.com/image/cache/catalog/p/NzAwY2Q4NT_1-1000x1000.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1430,'suplementos naturales Ashwagandha',' productos a base de ingredientes naturales',180,10,'https://cdn.kemik.gt/2024/10/71L09qQ21FL._AC_SL1500_.-483x500.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1431,'vitaminas y minerales',' apoyo nutricional para el cuerpo',160,12,'https://cloudinary.images-iherb.com/image/upload/f_auto,q_auto:eco/images/nbc/nbc00121/l/48.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1432,'cuidado personal Higiene',' productos para higiene y bienestar diario',125,3,'https://m.media-amazon.com/images/I/81KZoPI9mUL._AC_UF1000,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1434,'equipos de masaje muscular',' dispositivos para alivio muscular',220,8,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRAd55FwebiUmv-qLtXRiBebLLSsvK2ZE2vMw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1435,'fitness en casa accesorio',' accesorios para ejercicio en hogar',200,9,'https://m.media-amazon.com/images/I/81moIFPcOLL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1436,'control de salud',' dispositivos de monitoreo corporal',250,7,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT-2r5wJsBR_AFW4xT5ZnQcUF_Pp_Evo_4urw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1437,'higiene avanzada',' productos de limpieza personal especializados',130,13,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSM_EK9yeDjj9WDVcnKIkvsElhn5OYL_cYbbw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1439,'terapias alternativas',' productos de medicina natural',210,8,'https://www.lexuseditores.com.gt/wp-content/uploads/2019/01/medicina_alternativa_LXALT1.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1440,'acetaminofen 500mg',' alivio del dolor y fiebre',6,120,'https://farmaciasdeoccidente.com.gt/wp-content/uploads/935.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1441,'ibuprofeno 400mg',' antiinflamatorio',6,110,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTYJi7fNN1_GumMcywUQ92KmSTdvtG5m9YNRw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1442,'aspirina 100mg',' anticoagulante',5,130,'https://walmartgt.vtexassets.com/arquivos/ids/602449/75831_01.jpg?v=638615052679570000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1443,'loratadina 10mg',' antihistamínico para alergias',7,100,'https://walmartgt.vtexassets.com/arquivos/ids/854628/32711_02.jpg?v=638889733231270000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1444,'omeprazol 20mg',' antiácido para el estómago',9,90,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRpQBru0Fcq0BrUTds8RsA1hKLwwyFqTMXVrg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1445,'vitamina C 1000mg',' refuerzo inmunológico',9,85,'https://cloudinary.images-iherb.com/image/upload/f_auto,q_auto:eco/images/hrm/hrm50020/l/24.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1446,'vitamina D3 2000UI',' salud ósea',10,80,'https://cloudinary.images-iherb.com/image/upload/f_auto,q_auto:eco/images/nrt/nrt19939/l/62.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1447,'complejo vitamínico B',' energía y metabolismo',12,75,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRQAZr6Am5qMIgT1mVw_uJJvyVWZ1FREc2HnQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1448,'magnesio 400mg',' relajante muscular',11,70,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQskYzYJ5PxQ31cFieSTwdOuanrZpo0M0x32Q&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1449,'zinc 50mg',' sistema inmunológico',8,90,'https://m.media-amazon.com/images/I/513-md8maxL._AC_UF1000,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1450,'colágeno hidrolizado',' piel y articulaciones',15,60,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQrBOHcwayJ65W8l1vK-7TITZUUpxycRemT5A&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1451,'probióticos 10 mil millones',' salud digestiva',14,65,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTiLMqpOnGGlrVgmpFqv1K8Y4F2zjpzXVsLhA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1453,'cúrcuma con pimienta',' antioxidante',11,75,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTrvlEkc96v-0nxXSXhovu4-4gEpQt44_MoBA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1454,'omega 3 (aceite de pescado)',' salud cardiovascular',13,70,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRwin2BpeMeqM58r_bL3APspAu5Ds-4bH8JCg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1455,'melatonina 5mg',' ayuda para dormir',9,85,'https://m.media-amazon.com/images/I/71oFmnf-ZbL._AC_UF1000,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1457,'cardo mariano',' protección hepática',13,60,'https://gnc.com.gt/cdn/shop/files/186780_1_1500x.jpg?v=1720197498');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1458,'equinácea',' defensas naturales',9,80,'https://cloudinary.images-iherb.com/image/upload/f_auto,q_auto:eco/images/nth/nth10142/m/8.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1459,'té verde en cápsulas',' antioxidante y quema grasa',10,75,'https://cloudinary.images-iherb.com/image/upload/f_auto,q_auto:eco/images/swv/swv14099/l/24.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1460,'vendas adhesivas curitas pack 50',' primeros auxilios',4,200,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQLnojYIKNn9Q22BMJ0cyXH4EuWrKSGzN6wMg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1462,'esparadrapo hipoalergénico',' fijación de vendajes',3,150,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRayYjCgy0iA4YmyKjYLH07Ccd1tKRZUgWNXQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1463,'alcohol antiséptico 500ml',' desinfección',3,120,'https://farmawebonline.com/wp-content/uploads/2025/03/7702560008849-1-1200x900.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1465,'povidona yodada 120ml',' antiséptico',5,100,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTgKMoa3EkVQcfSuVdDWj44hOcxGRerOlOhRA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1466,'termómetro digital infrarrojo',' medición sin contacto',25,40,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQWC1ZctKU_5TvaUkp0ZTgGlLMyoe6i0Yve8w&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1467,'tensiómetro digital brazo',' presión arterial',45,25,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTpuuO3hLNzX4dBr4OESKLkGxnA02ojSzV7BA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1468,'oxímetro de pulso',' saturación de oxígeno',30,35,'https://m.media-amazon.com/images/I/713kdBOTq-L._AC_UF1000,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1469,'nebulizador portátil',' tratamiento respiratorio',55,20,'https://img.pacifiko.com/PROD/resize/1/500x500/_1763010637.jpeg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1470,'inhalador para asma',' alivio rápido',18,30,'https://prixz.com/salud/wp-content/uploads/2020/06/salbutamol-que-es-y-para-que-sirve.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1471,'jeringas 5ml pack 20',' aplicación de medicamentos',5,150,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQhEd8yK8s2rJAF-u10PgTUvMLFn8tWtLLtCQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1472,'guantes de látex talla M pack 50',' protección',8,100,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQMWDCDQijz8KRxDgX98BS4GhIYgYu4t5PGiA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1473,'mascarilla quirúrgica pack 50',' protección respiratoria',6,200,'https://cdn.kemik.gt/2025/02/face-mask-pack-de-50-mascarillas-quirurgicas-certificadas-A11C1AC5652.-500x500.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1474,'alcohol en gel 500ml',' desinfección manos',5,120,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSlgpXC5AqZmPkdf88wYw5omX3eb8wzpvHREg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1475,'pastillas para la garganta miel y limón',' alivio de dolor',4,140,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTRn6JUBW5pDDvEf7k8Ix3XRrz74uGmGf64_g&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1477,'curitas para ampollas pack 10',' protección pies',4,100,'https://multimedia.3m.com/mws/media/2022349J/nexcare-duo-assortiment-front-3d-esp.jpg?width=506');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1478,'venda elástica 5cm',' esguinces y torsiones',4,120,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT1iI6PcecR3E0mgYEDvUQpCgQF-WYGETyk6w&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1480,'paracetamol infantil 120mg gotas',' fiebre y dolor en niños',6,100,'https://images.ctfassets.net/ir0g9r0fng0m/7KMa4PtbkPbv9d5jouXZDy/39e34ec3e0428923cdad703896d1256b/packshot-motrin_pediatrico-980x980-v2-es-mx');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1481,'ibuprofeno infantil 100mg suspensión',' antiinflamatorio pediátrico',7,90,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQBp_GIM8xPhJ6QP7tDqtEs1Ol8mi7niHaDNw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1482,'jarabe para la tos natural',' alivio tos seca',9,80,'https://cloudinary.images-iherb.com/image/upload/f_auto,q_auto:eco/images/nta/nta26259/l/36.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1484,'descongestionante','descongestionante nasal',110,50,'https://cdn.kemik.gt/2025/03/71hHsdRGWnL.-500x500.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1485,'gotas para ojos lubricantes',' alivio sequedad ocular',7,95,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS9mBEuAD5bbHVRsxav34hz-5Z-oBgjG2IYFw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1486,'antiséptico bucal enjuague',' cuidado dental',4,120,'https://walmartgt.vtexassets.com/arquivos/ids/857856/13195_01.jpg?v=638899209300070000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1488,'crema antiinflamatoria tópica',' dolores musculares',8,80,'https://walmartgt.vtexassets.com/arquivos/ids/227368/Vitaflenaco-Gel-Topico-20gr-1-13192.jpg?v=637745314346900000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1489,'calcio 600mg + vitamina D',' fortalece huesos',11,70,'https://gnc.com.gt/cdn/shop/files/534864_1400x.jpg?v=1702312211');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1490,'hierro 65mg',' tratamiento anemia',9,75,'https://cloudinary.images-iherb.com/image/upload/f_auto,q_auto:eco/images/ndm/ndm02612/y/35.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1492,'selenio 200mcg',' antioxidante',10,70,'https://cloudinary.images-iherb.com/image/upload/f_auto,q_auto:eco/ugc/20260402/464ab2a8-8b7e-4348-939e-f1a1f753abfd/m.jpeg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1493,'cromo 200mcg',' metabolismo glucosa',10,75,'https://m.media-amazon.com/images/I/61TfSZWuHvL.jpg_BO30,255,255,255_UF750,750_SR1910,1000,0,C_QL100_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1494,'vitamina E 400UI',' piel y antioxidante',10,70,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRd950CjcuuUgP9OUDGkNzjw_K_-SfdpLedig&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1495,'vitamina K2 100mcg',' salud ósea y arterial',12,65,'https://cloudinary.images-iherb.com/image/upload/f_auto,q_auto:eco/images/ndm/ndm02882/y/8.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1496,'aceite de coco virgen',' hidratante y antibacteriano',7,90,'https://cloudinary.images-iherb.com/image/upload/f_auto,q_auto:eco/images/smt/smt20425/y/30.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1497,'aceite de almendras',' hidratante natural',8,85,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQtCoooc_WBrWBEvU31bNQ6V1Uf0YwFidvmRQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1498,'aceite esencial lavanda',' relajante y aromaterapia',9,80,'https://m.media-amazon.com/images/I/81AKJF2FR0L._AC_UF1000,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1499,'aceite esencial menta',' descongestionante',9,80,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSssWltfgeixCS95KEvVqxyGM8G-7j_PBbDCw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1500,'aceite esencial árbol de té',' antibacteriano natural',10,75,'https://img.pacifiko.com/PROD/resize/1/500x500/YmFhYTQ2OD_1771093900.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1501,'parche calórico muscular',' alivio dolores',5,100,'https://cloudinary.images-iherb.com/image/upload/f_auto,q_auto:eco/images/icy/icy00841/l/29.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1502,'parche frío inmediato',' hinchazón y golpes',5,100,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRKHOQFS2QE6wm4aVdCBUgv9bdc4MXmq4ictQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1504,'otoscopio diagnóstico',' revisión oídos',35,25,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR7ONtFezeuAT6j51a00NjyaMI5zayE6FAKUQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1505,'glucómetro digital',' medición glucosa sangre',40,20,'https://casamedica.com.gt/cdn/shop/files/td-i1-2138322.jpg?v=1774976054&width=800');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1506,'tiras reactivas glucosa pack 50',' para glucómetro',15,50,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSiDmVy3Dq3olTuukkBmk3vE6GLdBu1a-tRgQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1508,'bastón ajustable adultos',' apoyo al caminar',12,60,'https://image.made-in-china.com/2f0j00JGfkYMOPJRru/Adjustable-Walking-Cane-Steel-Walking-Stick-for-Seniors-The-Disable.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1509,'muletas ajustables pares',' movilidad asistida',25,35,'https://cdn.kemik.gt/2024/10/71M-PYivK8L.-500x500.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1510,'andador plegable',' rehabilitación',45,20,'https://cdn.kemik.gt/2022/09/3017-DY4914L-MEDICALCARE-1200x1200-1.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1512,'almohada ortopédica cervical',' descanso cuello',18,40,'https://m.media-amazon.com/images/I/81b1A0yeStL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1513,'cojín ortopédico ciático',' alivio dolor lumbar',15,45,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTkOg42MIqpIDG7DjEkRzoi8tZWNVb24A7Ufg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1514,'faja lumbar soporte',' protección espalda',14,50,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS40UmAD9B3L9Ed-GoOLBuI9KFSliNXP6oaiA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1515,'rodillera ortopédica ajustable',' soporte articulación',16,45,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRtmIY4k7KgmihyrK-ll0gntZjrSDqXK6M_GQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1517,'muñequera con soporte',' túnel carpiano',12,55,'https://m.media-amazon.com/images/I/71UUbV54Y1L.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1304,'barra olímpica',' fuerza',90,10,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ8maQDuUwFhE9vhP1i0ETgsTYFkKtTvuAdEg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1305,'discos peso hierro',' fuerza',50,20,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRKSC-EHlyA3fZqqYZ-9FB3oS2_k1uzn6B9Fg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1306,'bicicleta estática',' cardio',150,10,'https://siman.vtexassets.com/arquivos/ids/7623453-500-auto?v=639008121763970000&width=500&height=auto&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1307,'caminadora eléctrica',' cardio',300,8,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRFA-yA-uunjAGxPnba-6rau7JH2ns6CP0ALA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1308,'elíptica',' cardio',250,10,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRXSkROZ4Iquu8NSnbI_EioTwg2NYUAiBb9Tg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1309,'masajeador muscular',' recuperación',45,25,'https://promart.vteximg.com.br/arquivos/ids/7653474-1000-1000/image-0.jpg?v=638363671579700000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1310,'pistola masaje',' recuperación',60,20,'https://m.media-amazon.com/images/I/61lMW+Jd38L._AC_UF1000,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1311,'crema muscular',' recuperación',6,120,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRHeWFBZBUJubRS1r8AQakivFZFjnKet7_KkQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1312,'bandas mini set',' entrenamiento',8,110,'https://unycos.com/cdn/shop/files/02_53104a67-9738-4f33-9205-f142fc35e705.webp?v=1740486384&width=300');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1313,'soporte flexiones',' fuerza',12,70,'https://m.media-amazon.com/images/I/51N0O6anihL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1315,'anillas gimnasia',' calistenia',25,30,'https://m.media-amazon.com/images/I/819qMD7CnML._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1316,'mochila hidratación',' running',30,20,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTsXUhW8nGSLFup-KkJTTQU_5UPqexEiFe0nA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1317,'cinturón running',' cardio',12,80,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSChmtxf2dkbMscm2-E4i6_JrfFtXmehDdl6g&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1318,'audífonos deportivos',' audio',18,70,'https://img.pacifiko.com/PROD/resize/1/500x500/B09WMJCQRM.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1320,'tapete abdominal',' core',14,60,'https://m.media-amazon.com/images/I/81lF8y-P9LL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1321,'rueda doble abdominal',' core',16,50,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQAIPpgXol6Gh6NjYnlWBEIOFYEwlctuUKNeg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1322,'escalera agilidad',' entrenamiento',20,40,'https://m.media-amazon.com/images/I/714RiY66W+L._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1324,'paracaídas resistencia',' velocidad',18,45,'https://cdn.kemik.gt/2024/09/PARACAIDAS-DE-RESISTENCIA-CELESTE-1200X1200-1.-500x500.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1325,'chaleco reflectivo',' seguridad',9,100,'https://www.sigo.com.gt/img/c/128.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1326,'rodilleras deportivas',' protección',9,95,'https://img.pacifiko.com/PROD/resize/1/480x480/ZmQ4MDY5Nz_1_1772147100.jpeg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1327,'coderas deportivas',' protección',9,90,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQPTYB4aUxeY9oNKuWKIEBHXOzsIEnDiZ04Hg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1329,'cinturón pesas',' fuerza',16,70,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTY5OWSLHNmlSZQ7G5CPjrbLlFGvbaQu3H87w&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1330,'soporte tobillos polea',' accesorios',10,80,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQh5a6rQh9RVmcHsLzg5rmw_5XjGs_mZg92Vg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1331,'kit entrenamiento casa',' set',50,20,'https://m.media-amazon.com/images/I/71gSCgwkVeL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1333,'balón yoga',' estabilidad',18,50,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRFQYTda5Rv4hZxN4VRBqHaHgpA66CEhEXJuQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1334,'banda suspensión',' entrenamiento',30,30,'https://images-na.ssl-images-amazon.com/images/I/81xjarWRI9L._AC_UL375_SR375,375_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1335,'cronómetro digital',' accesorios',10,80,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQhihGpEtiwo7KoInu-U-DY9zApeP4OEgVPcw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1336,'medidor grasa corporal',' salud',15,60,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRGCzxSu6wcsMYIdAyIYBrp9drEI0Ii2GwwdA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1337,'guantes ciclismo',' accesorios',10,70,'https://walmartgt.vtexassets.com/arquivos/ids/817759-800-450?v=638835645117230000&width=800&height=450&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1338,'casco ciclismo',' seguridad',35,30,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSXZYpfuN3Qj9tSSgqhsp7p4LX_chNi032xxQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1339,'rodillo bicicleta indoor',' ciclismo',90,15,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSuuQCKTdAwr6r8YAPPtPSP97qHEwGUNxT5sA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1340,'kit reparación bici',' ciclismo',12,80,'https://http2.mlstatic.com/D_NQ_NP_869429-MLA105751844565_012026-O.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1341,'bomba aire bici',' ciclismo',10,90,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQC1qWQYLoEOwVzji4Y8msNBkvWGSe9F6aCew&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1342,'luces bicicleta',' seguridad',8,110,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSqzZf1KBct-SdhGOqBCWgUap7Fol4RLWaIYQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1344,'soporte celular bici',' accesorios',9,100,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTlWTHMtLPkHFQzL7BDw8PPMyOlyfjm7KvZ7Q&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1345,'guantes crossfit',' accesorios',12,70,'https://images-eu.ssl-images-amazon.com/images/I/81l+gidhPmL._AC_UL495_SR435,495_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1346,'grips gimnasio',' fuerza',10,80,'https://fitness.com.gt/cdn/shop/files/Grips_de_Cuero_Meister_3.jpg?v=1776405945&width=3840');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1348,'chalk gimnasio',' accesorios',5,130,'https://img.pacifiko.com/PROD/resize/1/500x500/ODE5ZDk1ND.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1349,'bolsa deportiva grande',' accesorios',30,30,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTZ5pNlQNrl-tO5RXeyEunQ7zwPTY-HYQVi6g&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1351,'botella inteligente',' tecnología',20,50,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ5he5gEEPWieV7C3h9exa4XIvMXJtmMMllAA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1352,'smartwatch deportivo',' tecnología',80,20,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSoRySV7NYMMNGAw3pu2hylF8-pZGpGR7H8rQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1353,'monitor frecuencia cardíaca',' salud',35,40,'https://garminguatemala.com/wp-content/uploads/2026/02/cf-xl-10.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1354,'bandas elásticas pro',' entrenamiento',15,70,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR-2gcBciHX0M_eqiyN8V9uXS_W0Q-h3V0uNQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1356,'almohadilla térmica',' recuperación',14,50,'https://images.bidcom.com.ar/resize?src=https://static.bidcom.com.ar/publicacionesML/productos/ALMTER03/1200x900-ALMTER03-2.jpg&h=400&q=100');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1358,'kit yoga completo',' set',35,25,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTkauDEBOIp56U3TAQwQC2h8FrhbWVZwA7M6w&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1359,'strap yoga',' accesorios',8,90,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSvku1g09SrxdbEUip7_HOFkK0C2-6vQ_dNhA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1360,'bloque yoga',' accesorios',10,80,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTrZBzUjrPPeqbyxCXFGboiTKyVG3zBSqqCJQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1361,'pelota pilates',' fitness',12,70,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQarWZ5ZEInt9vfiHvI0fh_13KUFskFfcQhxg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1362,'banda tobillo glúteos',' entrenamiento',9,85,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTi9tNcwwxbnulCPWClNgY7UT4Uc-dP6BocSg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1363,'banco multifuncional',' gym',120,10,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS0K2KOkRgBTY4MpxiQ2FMqxF2xkZfiyNzz_A&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1364,'rack sentadillas',' gym',200,8,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTc_6jQjmdNEjwVbH7PQHCzI5p1oGP3NPyV0g&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1365,'barra curl',' fuerza',60,15,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTCrqzGSNlMyYBU5mioPLL3bYOmi1hbfzPeLg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1366,'discos bumper',' fuerza',80,12,'https://cdn.etenonfitness.com/assets/products/440301/440301%20-%20AFW%20Discos%20Bumper%20competicion%20IWF%20composicion-large.jpg?v=1');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1367,'cuerda escalada',' entrenamiento',35,20,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSf55Jl0geIEgVpiWZJMkFS8QDmh0-D-R9jzg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1369,'chaleco sudoración',' fitness',18,60,'https://m.media-amazon.com/images/I/71D4wMgnvAL._AC_UF1000,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1370,'cinturón sudoración',' fitness',12,80,'https://m.media-amazon.com/images/I/51bgPyP3KcL._AC_SY350_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1371,'sauna portátil',' recuperación',150,10,'https://img.pacifiko.com/PROD/resize/1/500x500/MDdkMWMyYT.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1372,'rodillo vibratorio',' recuperación',45,20,'https://m.media-amazon.com/images/I/712XTpzlzmL._AC_UF1000,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1374,'botella deportiva grande',' hidratación',10,100,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQWiZ8hvi3NUod59xcJv-bhqkHyUQWtYHnLEw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1375,'bolsa hielo lesiones',' recuperación',6,120,'https://m.media-amazon.com/images/I/61ZgRfu144L._AC_UF1000,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1376,'cinta correr manual',' cardio',180,8,'https://m.media-amazon.com/images/I/511txfeMl2L.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1378,'combo entrenamiento completo',' set',250,8,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQDW3g3gYIveXFbJwU0CjQe59Yv_6QLjDX2pQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1379,'libros interactivos',' libros con actividades y elementos dinámicos',180,12,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS0ZNZ5Bfxbf6iXPuHUFLNhsu4vbJKM2w6GSQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1381,'libros pop-up avanzados',' libros tridimensionales con movimiento',220,6,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSRoRANX0ym3ZH-YweiLPOhsJRX_ssVOwLNBg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1382,'libros personalizados',' libros adaptados con nombres o historias únicas',200,5,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRKU36NnxXtyUOawDlRNGcKd-PeOBRwdvjgyg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1383,'libros de acertijos',' libros con retos mentales y enigmas',170,9,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR4zgC58QdJ6wjKgKo8rrv3_vMMhx2YKoew7w&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1385,'libros escritura creativa',' guías para crear historias',160,11,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR8SsHBGk85wr2rccprTHzn2jEJZ2pNCAKQuw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1386,'libros multiverso',' historias de universos alternativos',210,8,'https://images.cdn2.buscalibre.com/fit-in/360x360/a8/64/a86453d9728a6dbc0b04945400476cc1.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1387,'libros aprendizaje rápido',' libros para adquirir habilidades',190,10,'https://demuseo.com/wp-content/uploads/2024/12/142537.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1600,'silbato de entrenamiento',' afinación y ritmo',4,80,'https://m.media-amazon.com/images/I/71MCfCAmmgL._AC_UF1000,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1601,'didgeridoo de bambú',' instrumento australiano',60,10,'https://m.media-amazon.com/images/I/81G7Co0TSDL._AC_UF350,350_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1602,'steel drum de mano',' melodía caribeña',35,15,'https://img.pacifiko.com/PROD/resize/1/500x500/NzJkMmM5Yj.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1603,'hang drum escala D',' sonido armónico',180,6,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR8QlYy5py3wG5fojuiTQxNXzsGOfw5HIaArg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1604,'campanas tubulares 8 notas',' orquesta',95,10,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTelewV6qEmhms8N1LEIeaS6K_ElwrmrWw-hQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1605,'lira de estudio 27 cuerdas',' instrumento clásico',140,8,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRglF6D2ka9nK3J-pHo2kBPZF7luHweTK8jMA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1606,'arpa de palanca 22 cuerdas',' principiantes',210,5,'https://m.media-amazon.com/images/I/719s4OHPdZL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1607,'organeta 37 teclas',' instrumento de viento',40,20,'https://m.media-amazon.com/images/I/71dgw5HwiKL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1608,'melódica 32 teclas',' viento y teclado',35,22,'https://cdn.kemik.gt/2025/02/71AC1ZHCKLL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1609,'concertina inglesa 20 botones',' similar al acordeón',100,10,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT_oavGSs0n4t4VoT6Ps4xr-LsUw389YRXBoQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1611,'trompa de caza natural',' sin válvulas',120,8,'https://static.sonovente.com/img/library/zoom/109/450/109173_1.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1612,'bombardino 3 válvulas',' viento metal grave',260,5,'https://r2.gear4music.com/media/7/78533/600/preview.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1613,'tuba estudiantil 4 válvulas',' sonido profundo',450,3,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR_VQyF1WyIXVDKNayn5yqi5-QUF6kCNEAHUA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1614,'fagot principiante',' viento madera',400,4,'https://m.media-amazon.com/images/I/5139UimAPLL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1616,'corno inglés',' viento madera grave',380,3,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTsbU_Ev7e-1R97dHVbtdURfZUvUmVludbtWQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1617,'flautín piccolo',' sonido agudo',90,10,'https://www.donostisound.com/84-large_default/alvio-s.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1619,'vihuela mexicana',' música tradicional',95,12,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTLQibmfE0yQQG_9Z-G5xW8X_CL2GOmWQv6Hw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1620,'guitarrón mexicano',' bajo para mariachi',200,6,'https://upload.wikimedia.org/wikipedia/commons/4/44/Gitarron.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1621,'palo de lluvia',' sonido de cascada',18,25,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQipTz6-4y3cPZxeag40qh-4hv5OuAoyaN1Pw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1622,'cuenco tibetano meditación',' sonido sanador',25,20,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSEGPEzQKPKrh_DgBEZpb3FUzK3qw3Zxro9Xw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1624,'caja de música de manivela',' melodía personalizada',14,35,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQv9UerXjdvuQKhyq6wVpUTXSqpNW1xrTW3vg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1625,'handpan escala menor','handpan',200,5,'https://m.media-amazon.com/images/I/61GxvXHzyrL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1626,'flauta de émbolo PVC',' instrumento escolar',6,70,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTeARdieBnS7ocSDS2lgf-ckWX8G0I0dsG9_Q&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1627,'rondalla con púa',' trío de cuerdas',40,15,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS6iQatHvF2zmBBlPW_X1SUzfXIp4d0kRuWRg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1628,'arpa de boca judía',' sonido vibracional',12,40,'https://m.media-amazon.com/images/I/71cpBx4xPQL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1629,'tamboura drone',' sonido continuo hindú',30,10,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQpMsQG77eQs-FfAwsmYXy50lD-7MrcryEaGw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1630,'guitarra eléctrica stratocaster',' estilo clásico',160,10,'https://m.media-amazon.com/images/I/61d+9LXwmnL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1631,'guitarra eléctrica les paul',' cuerpo sólido',170,10,'https://masmusika.com/wp-content/uploads/img/p/I06522051-300x300.jpg?v=1742315334');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1632,'guitarra eléctrica telecaster',' sonido twang',150,10,'https://i.ebayimg.com/images/g/SZ4AAOSwbU9meMfx/s-l1200.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1633,'bajo eléctrico 5 cuerdas',' rango extendido',180,8,'https://losinstrumentos.com.gt/image/cache/catalog/Bajos/BH-EBS725-3-5-2-1200x1200.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1634,'bajo eléctrico sin trastes',' sonido de contrabajo',200,6,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRkSD8QUqvXntK4AzrYPtA6sYGpyh7bMyMbow&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1635,'amplificador para guitarra 15W',' práctica',55,20,'https://www.casainstrumental.com/wp-content/uploads/2022/10/MG15G-U.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1636,'amplificador para bajo 30W',' graves profundos',90,15,'https://www.casainstrumental.com/wp-content/uploads/2024/02/2311500000.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1637,'pedal de distorsión',' efecto para guitarra',35,25,'https://m.media-amazon.com/images/I/414A6iHsKhL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1638,'pedal de delay',' eco y repetición',40,22,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTHfpEtg2nBPhm91rAevRaG0Cf6By7aST3tjA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1639,'pedal de wah-wah',' expresión y filtro',50,20,'https://m.media-amazon.com/images/I/71fEOarBBTL._AC_UF1000,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1641,'pedal de reverb',' espacio y ambiente',45,20,'https://m.media-amazon.com/images/I/91A1trS49LL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1642,'pedal de chorus',' sonido envolvente',35,22,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRJFIEYwA6ltXomQSY0WpP_tGSc2yyDrDbtXA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1643,'pedal de overdrive',' saturación suave',38,22,'https://m.media-amazon.com/images/I/91xgTkus3WL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1645,'pedal de octavador',' cambio de tono',48,18,'https://www.casainstrumental.com/wp-content/uploads/2023/01/OC-5.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1646,'pedal de vibrato',' modulación',40,20,'https://www.casainstrumental.com/wp-content/uploads/2020/04/MD-500-1-1.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1648,'pedal de phaser',' barrido de fase',38,20,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRAroE9m7MPShzJiX7QCzaPsQKgG1taKMCOGA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1649,'pedal de pitch shifter',' cambio de afinación',52,18,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQrg6Hvf3Cnl3Jmbi9Erpj_2dGOt1KPq6lZ7w&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1650,'pedal de noise gate',' eliminador de ruido',48,18,'https://losinstrumentos.com.gt/image/cache/catalog/Pedales/JOY-JF-31-1-1200x1200.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1652,'pedal boost',' aumento de señal',32,22,'https://teisco.com/cdn/shop/products/TSC-01100_1552356879621.jpg?v=1552356942&width=2048');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1653,'pedal fuzz',' saturación extrema',42,18,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT_0uSaoCOQkxnlwqClLAwuU4TMHME0o4JXtQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1654,'pedal de tremolo',' variación de volumen',36,20,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS4z4vWuW3FlqNKCnXBM7ANjFPTStUrDteosg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1656,'fuente de poder para pedales',' 5 salidas aisladas',55,18,'https://m.media-amazon.com/images/I/71UBb36rEAL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1657,'pedalera de efectos multiefectos',' procesador digital',120,12,'https://m.media-amazon.com/images/I/71lb+gHOeFL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1658,'sintetizador monofónico',' líneas de bajo y leads',180,8,'https://m.media-amazon.com/images/I/71Sb+TFgGpL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1659,'sintetizador polifónico 8 voces',' acordes y pads',300,6,'https://www.casainstrumental.com/wp-content/uploads/2024/09/FANTOM-8EX-2.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1660,'secuenciador midi',' patrones rítmicos',110,10,'https://d29rinwu2hi5i3.cloudfront.net/article_media/46126b43-a2d2-41bd-998e-38a1d1734a6f/w768/04_maschine_studio.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1661,'controlador midi launchpad',' producción musical',90,12,'https://www.musicalesdoris.com/cdn/shop/products/7f71ac8038ff7c873fbae058acdccb3f-controlador-novation-launchpad-x-novlpd12_1280x.jpg?v=1683764993');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1662,'interfaz de audio 2 entradas',' grabación casera',85,15,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSUOl13s8fbFglZ_hoYxERL2SVz_6mp1Jd-YA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1663,'monitor de estudio 5 pulgadas',' referencia de audio',95,12,'https://cdn.kemik.gt/2024/12/RP5G5-NA-1200x1200-1.-500x500.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1664,'audífonos cerrados para estudio',' monitoreo',55,20,'https://i.ebayimg.com/images/g/lEMAAeSwM4Zp6D2c/s-l1200.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1665,'micrófono de condensador',' grabación vocal',70,15,'https://inresa.gt/cdn/shop/files/PAG-5_cdae7858-51f5-4d2f-b1a8-5ba457398b21.png?v=1744666533');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1666,'micrófono de diadema',' presentaciones en vivo',40,25,'https://www.casainstrumental.com/wp-content/uploads/2020/04/SM31FH-TQG-1-1.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1667,'pedestal para micrófono',' ajustable',22,30,'https://losinstrumentos.com.gt/image/cache/catalog/Microfonos/MS-2-3-1200x1200.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1668,'parabrisas para micrófono',' espuma anti viento',6,50,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTUqqhh6yx2u6CmPyUyG0BZudxmaxzSjSbKZA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1669,'cable balanceado XLR',' conexión profesional',8,60,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRZgDC7Z45KmbVLfbiIg95rDaX4Mc76CcuHZQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1670,'cable de guitarra 6 metros',' jack a jack',10,50,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTYTbidCKJUpyXSncCJi0EyS5Kyz_K3FoA7xg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1671,'soporte para guitarra doble',' guarda 2 instrumentos',20,30,'https://cdn.kemik.gt/2019/09/gs7462db-1-526x526.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1673,'rack para efectos',' organización de pedales',30,20,'https://i.ebayimg.com/images/g/8BUAAeSwbQhpt~nC/s-l1200.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1674,'funda impermeable para sintetizador',' protección',25,20,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTg6vBbBD-t90VxwPum2FmBZG2o_p1oPFAKOA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1675,'estuche de vuelo para guitarra',' protección extrema',85,10,'https://ghostfireaudio.com/cdn/shop/files/Acoustic-01.jpg?v=1712558233');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1677,'púa triangular gruesa pack 24',' 3mm',6,80,'https://m.media-amazon.com/images/I/81zDGBf9rlL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1678,'capo para guitarra acústica',' cambio de tonalidad',12,45,'https://cdn.kemik.gt/2017/02/9-1000x1200.jpeg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1679,'slide de vidrio para guitarra',' efecto bottleneck',8,50,'https://i0.wp.com/guitarra-acustica.com/wp-content/uploads/2015/02/slide.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1680,'bolso de mano elegante dama',' piel sintética',25,40,' https://m.media-amazon.com/images/I/61-pT9lGfmL._AC_UY1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1683,'mochila femenina pequeña',' uso diario',22,45,' https://i.pinimg.com/236x/89/e9/86/89e98622b6aa0e45a5576c0f422e7619.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1684,'cartuchera de cuero',' estilo clásico',15,55,' https://image.made-in-china.com/202f0j00lqSRuOjzldch/Eb1341-Satin-Bow-Shape-Diamond-Crystal-Handbag-Chain-Shoulder-Women-Fancy-Bags-Party-Prom-Clutch-Purse-Evening-Bag.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1685,'bolso de playa grande',' material paja',20,40,' https://cdn.aarp.net/content/dam/aarpe/es/home/entretenimiento/moda-y-estilo/info-2024/elegir-bolso-de-mano-con-estilo/_jcr_content/root/container_main/container_body_main/container_body3/container_body_cf/body_three_cf_one/par0/articlecontentfragme/cfimage.coreimg.50.932.jpeg/content/dam/aarp/entertainment/beauty-and-style/2024/02/1140-choose-a-size-that-makes-sense-esp.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1686,'clutch elegante noche',' con cadena',14,60,' https://image.made-in-china.com/202f0j00wqPkvsZziecJ/Eb1610-Wholesale-Women-Cute-Purse-Clutch-for-Party-Trendy-Lady-Hand-Bags-Luxury-Latest-Design-Small-Tote-and-Shoulder-Wedding-Crystal-Evening-Bag.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1687,'riñonera unisex',' urbana y práctica',12,65,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSO0-N7xz53hEwFUGV2c5oKuYux-V7RA-yfWw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1688,'bolso tipo baúl',' con agarre superior',28,35,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTfwqJArLh58AJzTJJh5WGXGi0ABFHxO9X6RA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1690,'bolso de hombro acolchado',' para laptop 14',32,30,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS8IlVgNiH9KsKhBW0yUQO9k4o-daIF2pFHBA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1691,'cartera de mano plegable',' varios colores',10,70,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ8Lct8wAgh3te_EfaKTv1DAqS2eDhvw7KH_A&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1692,'shopper de tela ecológico',' reutilizable',8,80,' https://m.media-amazon.com/images/I/31tN8V73f4L._SR184,200_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1694,'morral tipo baúl redondo',' tendencia',21,40,' https://i.ebayimg.com/images/g/J4EAAOSwkJRoP3IU/s-l1200.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1695,'bolso de viaje mediano',' resistente al agua',35,25,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSAdhUJf9S96Fee_4u5gxEael8tDUMe7rXatQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1697,'organizadora de bolsos colgante',' para closet',12,55,' https://image.made-in-china.com/202f0j00tzibTFohHmqU/Wardrobes-Handbag-Storage-Hooks-6-Bags-Closet-Hanging-Organizer.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1698,'bolsa de compras plegable',' lleva a todas partes',5,100,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSwooWqLSsZxJJ1S2P63PVZEZb4_RhvdicQSg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1700,'bolso mochila convertible',' 2 en 1',26,35,' https://m.media-amazon.com/images/S/aplus-media-library-service-media/0b3bca88-a1fd-42e4-a7bf-c7bb0cb7edce.__CR0,0,970,600_PT0_SX970_V1___.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1701,'cartera de viaje con ruedas pequeña',' cartera de viaje con ruedas pequeña',45,20,' https://m.media-amazon.com/images/I/61mYbxpzISL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1703,'morral deportivo',' gimnasio',14,60,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ7kBvccC0Hh0Lyl6cwrN7yR3RKZNv85EyZVw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1704,'bolso tipo sobre',' para ocasiones formales',16,50,' https://m.media-amazon.com/images/I/51jETg5sI-L._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1705,'riñonera para celular',' con display táctil',11,65,' https://m.media-amazon.com/images/I/71tTqR15uOL._AC_UY1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1706,'bolso de fiesta con pedrería',' brillante',24,35,' https://m.media-amazon.com/images/I/71858iASQ-L._AC_UY1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1518,'coderas acolchadas',' protección codos',10,60,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRHwOtyzS4dInPFch2TdZvUObEl1uvB38ctGw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1519,'pastilla purificadora de agua',' emergencias',6,100,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ02nuIY65VYFIYoqlmV2uNSjGuadrVmbJx6Q&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1520,'tela adhesiva micropore',' fijación sin dolor',3,150,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTjgCGEFz-Ix4AZySc5h1dtIT4tppSQJwddIA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1521,'piedra de alumbre',' limpieza oídos',4,120,'https://jabonify.com/cdn/shop/products/piedra_alumbre_2.jpg?v=1670488885&width=1946');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1522,'aplicador de algodón estéril Pack 100',' limpieza heridas',5,110,'https://image.made-in-china.com/202f0j00lFDWBmHnSLqi/Wholesale-100PCS-Pack-Bamboo-Cotton-Buds-Cotton-Swabs-Medical-Ear-Cleaning-Wood-Sticks.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1523,'bolsa de agua caliente',' alivio cólicos y dolores',5,100,'https://farmaciasavefenix.gt/wp-content/uploads/2025/07/3001299-1.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1524,'pastilla para la acidez',' alivio inmediato',3,150,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS5g89Ws_YQHbx-JVOKCis-je4ge_eIWWUJug&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1525,'antihistamínico jarabe infantil',' alergias estacionales',8,80,'https://www.mercafarma.com.gt/wp-content/uploads/2024/10/LERGILESS-BETA-60ML-FRASCO.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1526,'colirio antibiótico',' conjuntivitis',9,70,'https://premiumpetcaregt.com/wp-content/uploads/2023/12/ocubiotic-esteroides.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1527,'crema para quemaduras solares',' aloe vera y lidocaína',7,90,'https://images-na.ssl-images-amazon.com/images/I/61JE-oH2gWL._AC_UL495_SR435,495_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1528,'apósitos hidrocoloides para ampollas pack 10',' cicatrización rápida',7,95,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTNp4vcxgzCXSN97PZ9h8JPPZw0OKzyB6gxTw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1530,'guitarra acústica principiante',' instrumento de cuerdas',85,15,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQQe-SEuLjeLCVvOuhNPajVFZ2-76i4THO9zA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1531,'guitarra eléctrica starter pack',' con amplificador',150,10,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSgzDKIRZbcdDPSFsS2pOvc5jNBpg-EjF-VJw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1532,'bajo eléctrico 4 cuerdas',' ritmos y graves',140,10,'https://cdn.kemik.gt/2024/06/B0B3J9ZF5G-AMAZON-1200x1200-05.-500x500.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1533,'ukelele soprano',' instrumento hawaiano',45,25,'https://m.media-amazon.com/images/I/61mIjZs1jHL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1535,'piano digital 88 teclas pesadas',' sonido realista',450,5,'https://image.made-in-china.com/2f0j00JEuqvbmMMkrZ/Digital-Piano-88-Weighted-Keys-MIDI-Controller-Keyboard-Electric-Piano-Upright-Support-Piano.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1536,'batería acústica completa 5 piezas',' kit de estudio',380,5,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRucm4NQvvZXnYRyLwbBki9JPQU5NThTFVk2w&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1538,'caja de ritmos portátil',' beats electrónicos',90,12,'https://m.media-amazon.com/images/I/71O8dCL7BSL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1539,'flauta dulce soprano',' instrumento de viento escolar',12,40,'https://m.media-amazon.com/images/I/61fCuFHtgXL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1540,'flauta traversa básica',' estudio',110,10,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRWjHlqMBjFCHzr5LJWMjucBukjpD1lPXnHhw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1542,'clarinete básico',' boquilla incluida',160,8,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTyoh0mqJ8e7ybC5L6_ZYeB4mXMYxmP02hmeQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1543,'trompeta estudiantil',' metal dorado',150,8,'https://losinstrumentos.com.gt/image/cache/catalog/Viento/CV-YWBG-015-1-1200x1200.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1544,'trombón de varas',' instrumento de metal',220,6,'https://st2.depositphotos.com/1548395/10773/i/450/depositphotos_107734560-stock-photo-3d-rendering-of-tuba-musical.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1545,'violín 4/4 tamaño completo',' para adultos',95,15,'https://img.pacifiko.com/PROD/resize/1/500x500/OWUzZGVmOW.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1546,'viola 16 pulgadas',' sonido grave',120,10,'https://img.pacifiko.com/PROD/resize/1/500x500/NjFiOWZkOD_769.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1547,'violonchelo principiante',' arco incluido',320,5,'https://m.media-amazon.com/images/I/81yNmMWj5ZL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1548,'contrabajo estudiantil',' orquesta',550,3,'https://image.made-in-china.com/365f3j00METhncJlAWRO/Contrabajo-antiguo-hecho-a-mano-en-color-rojo-y-marr-n-para-principiantes.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1549,'acordeón diatónico',' folk y norteño',280,6,'https://img.pacifiko.com/PROD/resize/1/1000x1000/NzRiNzg5YT_2_1745269945.jpeg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1550,'armónica diatónica 10 agujeros',' blues y folk',18,35,'https://m.media-amazon.com/images/I/61S0skDt6QL._AC_UF350,350_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1551,'ocarina de cerámica 12 agujeros',' sonido ancestral',25,20,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRJJaxYqIM8IZmFrSruGQ6V9ZmcVa5T9a43Ww&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1552,'zampoña andina',' instrumento tradicional',35,18,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQLoxu62W379DIjwY5boJldsbZs3j7KNVaQBQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1553,'quena flauta andina',' viento de bambú',15,25,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQg_7FXmBRJsSNFC2P2wKXxON2kQ52UF2sa-w&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1554,'charango andino',' cuerdas tradicionales',55,15,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQSktIQxGIBvDDFGsZyxPZFBW6baJD2Z8qzig&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1556,'xilófono infantil',' aprendizaje musical',22,30,'https://m.media-amazon.com/images/I/81adHeNsHzL._AC_UF350,350_QL50_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1557,'glockenspiel 25 notas',' sonido campanilleante',30,25,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTFAh3KRAPfIwb8CJbUgW1vXzXkD3_9IKljqQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1558,'theremin básico',' instrumento electrónico sin contacto',120,10,'https://woodandfirestudio.com/wp-content/uploads/2022/11/moog-etherwave-theremin_1_SYN0008187-000.jpg.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1560,'sampler portátil',' grabación y loops',130,10,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTWnUxfGXnlUyy8p8y347X5Y3TjTSVBMR4FGg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1561,'pedal de efectos para guitarra',' procesador multiefectos',70,15,'https://www.casainstrumental.com/wp-content/uploads/2020/04/DS-1-1.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1562,'afinador cromático',' para todos los instrumentos',15,40,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTm7lFd-UnVREvKjd4FxJlO8ihSDhsNXbtoMA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1564,'micrófono dinámico para instrumentos',' captación',28,30,'https://musicasagt.com/cdn/shop/files/KohltKH-5TS.jpg?v=1701214617');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1565,'atril plegable',' para partituras',18,35,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRC8mc8FkgxWrB9oMkhJz5ETj6ydct09D-uPA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1566,'par de baquetas para batería',' madera',6,80,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT45gdBtFwgep5xqCcduvzP2tx4qXmJsR6bRw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1568,'cuerdas para guitarra eléctrica pack',' nickel wound',14,50,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTLbvOoGSKlv7k8WUpD8DSoFgRjpoBIG1XWZg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1569,'funda acolchada para guitarra',' protección',25,30,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR_VFUlfMRGrwlfRMDnqIoI-nAzMCDBu-V0xA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1571,'soporte para teclado en X',' estable y plegable',30,25,'https://image.made-in-china.com/202f0j00YiUCvPysrlbS/Wholesale-Keyboard-X-Stand-Music-Instrument-Accessories.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1572,'banqueta para batería',' ajustable altura',28,25,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQeQK6jDDj72gRN7_tV_K1pPiPcA-3ocBJgLA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1573,'púa de guitarra variedad pack 50',' diferentes grosores',5,100,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT7J_WmzMAC05ghJHWvZHQlXL7aF7QRCc21XQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1574,'correa para guitarra ajustable',' algodón',10,60,'https://m.media-amazon.com/images/I/61oYc68r8lL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1575,'pedal de bombo para batería',' doble acción',40,20,'https://m.media-amazon.com/images/I/61L9GaeNUIL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1576,'platos de batería pack (crash 16 + ride 20 + hi-hat 14)',' bronce',120,10,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSYvXmxcRNyI-B2KFbtTf0l9WsjRpJXn-aJ7A&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1577,'boquilla para saxofón alto',' 4C',18,30,'https://images-eu.ssl-images-amazon.com/images/I/41rsh3DXoYL._AC_UL495_SR435,495_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1578,'varilla arco para violín',' fibra de carbono',25,25,'https://m.media-amazon.com/images/I/514XIFdFlyL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1579,'caja de resonancia para charango',' repuesto',30,15,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRrsUsaWTCiH9WDhs3yYCe5P9ku8J0rr818wg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1580,'guitarra clásica nylon',' cuerdas suaves para principiantes',75,20,'https://m.media-amazon.com/images/I/61Wmj0lAQAL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1582,'mandolina estilo A',' sonido brillante',110,10,'https://m.media-amazon.com/images/I/81d9K4+j6KL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1583,'banjo de 5 cuerdas',' folk y bluegrass',180,8,'https://image.made-in-china.com/2f0j00ZMIQfRDssjgE/5-Strings-Banjo.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1584,'laúd árabe oud',' instrumento tradicional medio oriente',220,5,'https://upload.wikimedia.org/wikipedia/commons/3/36/Oud_-_MIM_PHX.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1586,'guitarra de viaje 3/4',' tamaño compacto',55,18,'https://i.ebayimg.com/images/g/rM8AAeSwgcVp5UJf/s-l1200.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1587,'kalimba 17 teclas',' instrumento africano de dedo',28,25,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSFcaSHtQnOX_e449b7VFo1NQDzqEaaOEGPkg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1589,'congas set de 2',' percusión latina',110,10,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQsLqK6F7EGnGK_hCe9Ywp_TAhjJKsGnQsZNQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1590,'bongó profesional',' ritmos cubanos',55,15,'https://www.escribircanciones.com.ar/wp-content/uploads/bongo-2.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1591,'cajón flamenco',' percusión de caja',70,12,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQJ9td_sOCKQ2lwpCbP3SvgCodisaiXHWIESA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1592,'timbales latinos set',' orquesta',200,6,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTl_Qo9GwcARjOhecoBJShkCAbV2_T2nB8Nvw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1594,'shaker de metal',' percusión menor',8,50,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSw9Um93930zO7PkciQ03k6NbAAGPl59Ocr7A&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1595,'maracas de madera',' par rítmico',12,40,'https://m.media-amazon.com/images/I/71sC8C+k7IL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1597,'claves de madera',' percusión cubana',8,45,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQWm451yOrXNrw4uFTn-ByF3g82UiS_J3V9jA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1598,'triángulo musical con batuta',' sonido metálico',5,60,'https://www.instrumentosdepercusion.com/wp-content/uploads/2019/10/triangulo-1.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1599,'platillos dedos zill',' danza del vientre',15,30,'https://m.media-amazon.com/images/I/61b+TpwSUBL._AC_UF350,350_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1783,'libros pop-up avanzados e intermedios',' libros tridimensionales con movimiento',220,6,'https://cdn11.bigcommerce.com/s-2rkezxqh4s/images/stencil/600w/products/1945/43185/livre-pop-up-animaux-en-3d-pour-enfant__23653.1762790358.jpg?c=1');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1784,'libros personalizados a la medida',' libros adaptados con nombres o historias únicas',200,5,'https://images.prismic.io/wonderbly/ecb1973d-0328-4b63-8d4b-eb988b43ac14_YMP_Carousel_03.jpg?auto=compress%2Cformat');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1785,'libros de acertijos para niños',' libros con retos mentales y enigmas',170,9,'https://www.hinkler.com.au/images/product/9781488963742.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1786,'libros ilustrados adultos 3',' libros con ilustraciones complejas',240,7,'https://www.ybj-printing.com/wp-content/uploads/%E7%AB%8B%E4%BD%93%E4%B9%A6.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1787,'libros escritura creativa 3',' guías para crear historias',160,11,'https://cdn.shopify.com/s/files/1/1994/4551/files/417-550_CreativeWriting_cover_MG_0535.jpg?v=1733421701');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1788,'libros multiverso animado',' historias de universos alternativos',210,8,'https://www.ybj-printing.com/wp-content/uploads/%E7%AB%8B%E4%BD%93%E4%B9%A6.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1789,'libros aprendizaje rápido niños',' libros para adquirir habilidades',190,10,'https://cdn.shopify.com/s/files/1/1994/4551/files/417-550_CreativeWriting_inside_MG_0552.jpg?v=1769626429');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1790,'libros cultura',' libros sobre subculturas',230,6,'https://www.ybj-printing.com/wp-content/uploads/%E7%AB%8B%E4%BD%93%E4%B9%A6.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1791,'libros minimalistas',' libros con contenido simple y visual',140,10,'https://images.prismic.io/wonderbly/323f7b19-6d91-4c5c-bd07-bf58b7b4b92d_YMP_Carousel_02.jpg?auto=compress%2Cformat');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1792,'libros experimentales',' libros con formatos poco tradicionales',250,5,'https://www.ybj-printing.com/wp-content/uploads/%E7%AB%8B%E4%BD%93%E4%B9%A6.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1794,'libros supervivencia',' guías prácticas de vida extrema',180,9,'https://www.hinkler.com.au/images/product/9781488963742.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1795,'libros hacking ético',' libros sobre seguridad informática',260,6,'https://cdn.shopify.com/s/files/1/1994/4551/files/417-550_CreativeWriting_cover_MG_0535.jpg?v=1733421701');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1796,'libros psicología oscura',' temas de conducta y mente',220,7,'https://cdn.shopify.com/s/files/1/1994/4551/files/417-550_CreativeWriting_inside_MG_0552.jpg?v=1769626429');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1797,'libros filosofía moderna',' ideas contemporáneas explicadas',200,8,'https://www.ybj-printing.com/wp-content/uploads/%E7%AB%8B%E4%BD%93%E4%B9%A6.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1799,'libros autoexperimentos',' libros basados en pruebas personales',180,9,'https://cdn.shopify.com/s/files/1/1994/4551/files/417-550_CreativeWriting_inside_MG_0552.jpg?v=1769626429');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1800,'libros de hábitos',' libros para mejorar rutinas diarias',170,10,'https://www.hinkler.com.au/images/product/9781488963742.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1802,'libros negocios raros',' ideas poco comunes de negocio',230,6,'https://www.ybj-printing.com/wp-content/uploads/2018/05/eq_7.jpg.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1803,'libros dinero alternativo',' formas no tradicionales de ingresos',210,7,'https://www.ybj-printing.com/wp-content/uploads/%E7%AB%8B%E4%BD%93%E4%B9%A6.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1804,'libros inteligencia artificial',' conceptos y aplicaciones de IA',260,6,'https://cdn.shopify.com/s/files/1/1994/4551/files/417-550_CreativeWriting_inside_MG_0552.jpg?v=1769626429');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1805,'libros creatividad extrema',' técnicas poco comunes para crear',180,9,'https://cdn.shopify.com/s/files/1/1994/4551/files/417-550_CreativeWriting_cover_MG_0535.jpg?v=1733421701');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1807,'libros lenguaje corporal',' análisis de gestos y señales',190,8,'https://www.ybj-printing.com/wp-content/uploads/%E7%AB%8B%E4%BD%93%E4%B9%A6.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1808,'libros negociación II',' técnicas para negociar mejor',200,7,'https://www.hinkler.com.au/images/product/9781488963742.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1809,'libros liderazgo moderno',' liderazgo actual y práctico',210,7,'https://www.ybj-printing.com/wp-content/uploads/2018/05/eq_7.jpg.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1810,'libros productividad extrema',' métodos intensivos de trabajo',180,9,'https://cdn.shopify.com/s/files/1/1994/4551/files/417-550_CreativeWriting_inside_MG_0552.jpg?v=1769626429');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1811,'libros cultura geek moderna',' temas de fandom y tecnología',200,8,'https://www.ybj-printing.com/wp-content/uploads/%E7%AB%8B%E4%BD%93%E4%B9%A6.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1812,'libros ciencia curiosa I',' datos científicos poco conocidos',220,7,'https://www.hinkler.com.au/images/product/9781488963742.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1813,'libros historia oculta',' eventos poco conocidos',210,7,'https://www.ybj-printing.com/wp-content/uploads/%E7%AB%8B%E4%BD%93%E4%B9%A6.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1814,'libros misterio real I',' casos reales sin resolver',230,6,'https://cdn.shopify.com/s/files/1/1994/4551/files/417-550_CreativeWriting_inside_MG_0552.jpg?v=1769626429');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1815,'libros conspiraciones',' teorías y análisis alternativos',220,6,'https://www.hinkler.com.au/images/product/9781488963742.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1816,'libros espiritualidad moderna',' prácticas espirituales actuales',200,8,'https://images.prismic.io/wonderbly/cabe1874-8550-415e-85ea-0977e5708a59_YMP_Carousel_01.jpg?auto=compress%2Cformat');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1818,'libros numerología',' estudio de números y significado',180,9,'https://images.prismic.io/wonderbly/323f7b19-6d91-4c5c-bd07-bf58b7b4b92d_YMP_Carousel_02.jpg?auto=compress%2Cformat');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1819,'libros desarrollo personal raro',' métodos poco comunes de crecimiento',210,7,'https://cdn.shopify.com/s/files/1/1994/4551/files/417-550_CreativeWriting_cover_MG_0535.jpg?v=1733421701');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1820,'libros biohacking',' optimización del cuerpo y mente',250,6,'https://www.ybj-printing.com/wp-content/uploads/2018/05/eq_7.jpg.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1821,'suplementos naturales',' productos a base de ingredientes naturales',180,10,'https://bignatural.cl/cdn/shop/files/ashwagandha_tres_frascos.webp?v=1766432948&width=533');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1823,'cuidado personal',' productos para higiene y bienestar diario',140,14,'https://d1zc67o3u1epb0.cloudfront.net/media/catalog/category/higiene-bucal--min.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1824,'relajación y descanso',' artículos para reducir estrés',170,11,'https://img.freepik.com/foto-gratis/preparando-toallas-spa-sobre-mesa-ritual-diario-autocuidado_169016-69115.jpg?semt=ais_hybrid&w=740&q=80');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1825,'equipos de masaje',' dispositivos para alivio muscular',220,8,'https://m.media-amazon.com/images/I/612RCZcJjNL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1827,'control de salud II',' dispositivos de monitoreo corporal',250,7,'https://cdn.kemik.gt/2025/04/ARM-30E+TENSIOMETRO-1200X1200-1.-500x500.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1828,'higiene avanzada ',' productos de limpieza personal especializados',130,13,'https://centrodentalbaralt.com/wp-content/uploads/2025/08/Corega-Tabs-Limpieza-avanzada-para-tu-protesis-dental.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1829,'bienestar mental II',' productos para equilibrio emocional',190,10,'https://www.dieteticavallecana.com/29237-medium_default/bienestar-emocional-30comp-soria-natural.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1830,'terapias alternativas I',' productos de medicina natural',210,8,'https://www.lexuseditores.com.gt/wp-content/uploads/2019/01/medicina_alternativa_LXALT1.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2035,'Figura Funko Pop de Spider-Man','Figura coleccionable estilo cabezón del superhéroe Spider-Man',169,12,'https://m.media-amazon.com/images/I/81UCqnArwxL._AC_SL1500_._SX600_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2036,'Figura de acción de Batman','Figura articulada del héroe de DC con accesorios',163,9,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTMbEpTNYQX_UYVUntkLie-aVpeM6EacbW7LA');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2037,'Estatua de Iron Man','Estatua detallada de colección del personaje de Marvel',183,8,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQqc97JWyXaka5pPb4wrh2HNb802eiEU8SIVQ');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2038,'Manga Naruto Vol. 1','Primer volumen del manga Naruto con inicio de la historia',110,8,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT3Ia2wYuM3KJ6Sp5PXaRJeyiB4G4H-ugXHfA');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2039,'One Piece Vol. 100','Edición especial del volumen 100 de One Piece',150,11,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTPci7GdK41-Y2i4qLWaKWuYspNPmu6mDnTEQ');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2040,'Cómic The Amazing Spider-Man #1','Reedición del clásico cómic de Spider-Man',132,14,'https://www.hollywoodreporter.com/wp-content/uploads/2021/09/Amazing-fantasy-no.-15-comicbook-narrow-169-template-H-2021.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2041,'Cómic Batman The Killing Joke','Novela gráfica icónica del Joker y Batman',192,12,'https://i5.walmartimages.com/seo/Batman-The-Killing-Joke-DVD_22fb58bc-934c-4a94-9990-7d96e2b6356c.92626b7ac980b3654c2ec49da59bd343.jpeg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2042,'Peluche de Pikachu','Peluche suave del personaje Pokémon Pikachu',136,4,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRhWK-Vsbwbi3JVSm23EtbKtKLBzZmgPsWAwA');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2043,'Peluche de Totoro','Peluche del personaje de Mi Vecino Totoro',131,8,'https://kawaiisweetstylegt.com/cdn/shop/files/C9614358-D213-428E-BE40-6DC13CD4830D.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2044,'Figura articulada de Goku','Figura de Dragon Ball con múltiples puntos de articulación',181,9,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQmta8tlI1FDDR-lddGquOwYbr6vgD2aLUsYQ');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2045,'Figura de Luffy','Figura del protagonista de One Piece en pose dinámica',81,7,'https://molaserfriki.com/68378-large_default/figura-luffy-one-piece.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2046,'Set de figuras Avengers','Conjunto de varios héroes del universo Marvel',178,13,'https://m.media-amazon.com/images/I/713k2jak3zL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2047,'Figura de Harley Quinn','Figura detallada del personaje de DC Comics',60,10,'https://m.media-amazon.com/images/I/41LNhKibf0L._SS400_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2048,'Manga Attack on Titan Vol. 1','Inicio del manga Shingeki no Kyojin',178,12,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQp8dEPVTVZ2UQX8v6DVvJV2z0B-p8ZtjU6XQ');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2049,'Cómic Watchmen','Novela gráfica clásica de superhéroes oscuros',222,6,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQCDdN6yhqP1KnInCpYoCxoargh-ra9sF5cAA');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2050,'Novela gráfica V for Vendetta','Historia política y social en formato cómic',213,12,'https://m.media-amazon.com/images/I/91jCTy8ZbgL._AC_UF1000,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2051,'Peluche de Kirby','Peluche rosado del personaje de videojuegos',84,6,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTUdo7xHtjZpWa5VOYoae90z0_VA4b70LGJYQ');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2052,'Figura Nendoroid Hatsune Miku','Figura chibi coleccionable con accesorios intercambiables',213,12,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQD0LfRZX8fDszajgvAkhtghhKXq35Sni1k6w');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2053,'Figura de Deku','Figura del protagonista de My Hero Academia',170,2,'https://images-cdn.u-buy.co.uk/662f19d691e55c454c24a240-bandai-my-hero-academia-prize-b-masked.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2054,'Manga Demon Slayer Vol. 1','Primer volumen del manga Kimetsu no Yaiba',174,12,'https://m.media-amazon.com/images/I/81IMM5MQ9IL._SL1500_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2055,'Figura de Deadpool','Figura del antihéroe con diseño detallado',62,13,'https://http2.mlstatic.com/D_NQ_NP_652512-MLM78477670682_082024-O.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1832,'cuidado corporal',' productos para el cuerpo',160,11,'https://img.nivea.com/-/media/miscellaneous/media-center-items/1/7/2/d2b8530b96ec4dc598b6589f22ed6460-web_1010x1180_transparent_png.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1833,'productos detox',' artículos para desintoxicación',180,9,'https://walmartgt.vtexassets.com/arquivos/ids/981016/jabon-de-tocador-protex-carbon-detox-3-pack-110-g-7509546687193.webp?v=639112878056470000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1834,'aromaterapia',' aceites y difusores para relajación',170,10,'https://d20f60vzbd93dl.cloudfront.net/uploads/tienda_000843/tienda_000843_dcce58c4956acbd371f41ff31d1c78aefcb7eb6f_producto_xlarge_100.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1835,'cuidado capilar',' productos para el cabello',140,13,'https://www.cityderm.mx/wp-content/uploads/2023/07/cuidado-capilar-consejos-y-productos-recomendados.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1836,'salud femenina',' productos especializados para mujer',200,8,'https://menarinicuidatusalud.com/wp-content/uploads/2025/04/GyneGest-910x1024.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1837,'salud masculina',' productos especializados para hombre',200,8,'https://menarinicuidatusalud.com/wp-content/uploads/2024/09/Prostamol-910x1024.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1838,'equipos médicos básicos',' herramientas de uso doméstico',230,7,'https://medicalstoremx.com/cdn/shop/articles/Dispositivos_medicos_que_debes_tener_en_casa.webp?v=1746486433');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1839,'hidratación',' productos para consumo de agua saludable',120,15,'https://images.ctfassets.net/a2cwz122opdd/5gZN828GMhjxKpVHjIG4kO/21aeb88d614ed6ffdf0633f8137c73ea/Humectacion_Diaria_0.jpg?fm=webp&w=3840');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1841,'Paleta de Sombras con Espejo','Paleta de Sombras con Espejo es un producto de belleza práctico y de buena calidad, ideal para realzar tu rutina diaria con un acabado atractivo y duradero.',95,5,'https://cdn.dummyjson.com/product-images/beauty/eyeshadow-palette-with-mirror/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1842,'Envase de Polvo Compacto','Envase de Polvo Compacto es un producto de belleza práctico y de buena calidad, ideal para realzar tu rutina diaria con un acabado atractivo y duradero.',80,50,'https://cdn.dummyjson.com/product-images/beauty/powder-canister/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1843,'Lápiz Labial Rojo','Lápiz Labial Rojo es un producto de belleza práctico y de buena calidad, ideal para realzar tu rutina diaria con un acabado atractivo y duradero.',65,13,'https://cdn.dummyjson.com/product-images/beauty/red-lipstick/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1844,'Esmalte de Uñas Rojo','Esmalte de Uñas Rojo es un producto de belleza práctico y de buena calidad, ideal para realzar tu rutina diaria con un acabado atractivo y duradero.',100,24,'https://cdn.dummyjson.com/product-images/beauty/red-nail-polish/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1845,'Calvin Klein CK One','Calvin Klein CK One es una fragancia elegante y versátil, pensada para aportar frescura, estilo y un aroma agradable en distintas ocasiones.',780,30,'https://cdn.dummyjson.com/product-images/fragrances/calvin-klein-ck-one/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1846,'Chanel Coco Noir Eau De','Chanel Coco Noir Eau De es una fragancia elegante y versátil, pensada para aportar frescura, estilo y un aroma agradable en distintas ocasiones.',900,11,'https://cdn.dummyjson.com/product-images/fragrances/chanel-coco-noir-eau-de/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1848,'Dolce Shine Eau de','Dolce Shine Eau de es una fragancia elegante y versátil, pensada para aportar frescura, estilo y un aroma agradable en distintas ocasiones.',1100,3,'https://cdn.dummyjson.com/product-images/fragrances/dolce-shine-eau-de/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1849,'Gucci Bloom Eau de','Gucci Bloom Eau de es una fragancia elegante y versátil, pensada para aportar frescura, estilo y un aroma agradable en distintas ocasiones.',1300,5,'https://cdn.dummyjson.com/product-images/fragrances/gucci-bloom-eau-de/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1850,'Cama Annibale Colombo','Cama Annibale Colombo es un mueble cómodo y elegante, elaborado para aportar funcionalidad, estilo y un toque sofisticado al espacio.',4000,9,'https://cdn.dummyjson.com/product-images/furniture/annibale-colombo-bed/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1851,'Sofá Annibale Colombo','Sofá Annibale Colombo es un mueble cómodo y elegante, elaborado para aportar funcionalidad, estilo y un toque sofisticado al espacio.',3600,5,'https://cdn.dummyjson.com/product-images/furniture/annibale-colombo-sofa/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2056,'Estatua de Wonder Woman','Estatua de colección de la heroína de DC',81,13,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR-vyC2W-ptbi5N5huBdpM31gyQBuj0d_F3kg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2057,'Peluche de Stitch anime','Peluche del personaje Stitch con estilo japonés',73,3,'https://down-cl.img.susercontent.com/file/sg-11134201-7rdvf-m1i7c8owe1t384');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2058,'Cómic X-Men Days of Future Past','Historia clásica de viajes en el tiempo',205,9,'https://m.media-amazon.com/images/I/71Nvg7lR01L._AC_UF1000,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2059,'Figura de Thor','Figura del dios del trueno con martillo Mjolnir',56,4,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRF9W_Rfkd1glx1fjwQiHm8IEygU6iPbYZi1Q');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2060,'Manga Tokyo Revengers Vol. 1','Primer volumen del manga de viajes en el tiempo',198,13,'https://m.media-amazon.com/images/I/61U+wwba4pL._AC_UF1000,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2061,'Figura de Venom','Figura del villano simbionte de Marvel',170,13,'https://m.media-amazon.com/images/I/71TIF-CbwIL._AC_SL1500_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2062,'Peluche de Charmander','Peluche del Pokémon tipo fuego',72,3,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTTzafFVsrr3WMBwpYZlhQT-cl6aRzoSVCF1g');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2063,'Cómic Superman Red Son','Historia alternativa de Superman en la URSS',107,12,'https://m.media-amazon.com/images/M/MV5BNGM0YTQ3MzktZWQ0Mi00MWNhLWJlYTQtOGYxYzhmMDBmMzA0XkEyXkFqcGc@._V1_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2064,'Figura de Captain America','Figura del héroe con su escudo icónico',202,8,'https://www.stargeek.es/21784-thickbox_default/figura-resina-captain-america-30-cm.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2065,'Figura Banpresto Naruto','Figura de Naruto en pose de combate',242,11,'https://m.media-amazon.com/images/I/51aic5RlKiL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2066,'Manga Chainsaw Man Vol. 1','Inicio del manga de acción y demonios',80,5,'https://i.redd.it/v20t4thixlva1.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2067,'Figura de Joker','Figura del villano más famoso de Batman',177,9,'https://m.media-amazon.com/images/I/6120jwVsEaL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2068,'Peluche de Eevee','Peluche del Pokémon con múltiples evoluciones',66,3,'https://img.pacifiko.com/PROD/resize/1/500x500/ZTdjZmIwMm.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2069,'Cómic The Sandman Vol. 1','Inicio de la saga de fantasía oscura',166,8,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQgQoWkix0rbiIaUglrI9_QZNmjpkf_N4QXXw');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2070,'Figura de Black Panther','Figura del rey de Wakanda con traje vibranium',159,14,'https://production-tailoy-repo-magento-statics.s3.amazonaws.com/imagenes/872x872/productos/i/f/i/figura-de-accion-avengers-titan-hero-series-black-panther-36822002-default-1.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2071,'Figura de Sailor Moon','Figura de la heroína mágica japonesa',238,2,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSV_8JtzSeW2i-bDWWaejLV1myar7O57rLZRg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2072,'Manga Jujutsu Kaisen Vol. 1','Primer volumen del manga de hechicería',165,7,'https://m.media-amazon.com/images/I/71Ze7RQHBVL._SL1500_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2073,'Peluche de Grogu','Peluche del personaje Baby Yoda de Star Wars',161,9,'https://kasperle.com/pub/media/catalog/product/cache/68f04983fc2a2eb1e06618249c3a9918/k/p/kp0128736.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2074,'Figura de Flash','Figura del velocista escarlata de DC',129,6,'https://img.pacifiko.com/PROD/resize/1/500x500/MTNhYTBiNG.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1852,'Mesa de Noche de Cerezo Africano','Mesa de Noche de Cerezo Africano es un mueble cómodo y elegante, elaborado para aportar funcionalidad, estilo y un toque sofisticado al espacio.',750,8,'https://cdn.dummyjson.com/product-images/furniture/bedside-table-african-cherry/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1853,'Silla Ejecutiva de Conferencia Knoll Saarinen','Silla Ejecutiva de Conferencia Knoll Saarinen es un mueble cómodo y elegante, elaborado para aportar funcionalidad, estilo y un toque sofisticado al espacio.',3500,10,'https://cdn.dummyjson.com/product-images/furniture/knoll-saarinen-executive-conference-chair/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1854,'Lavamanos de Madera con Espejo','Lavamanos de Madera con Espejo es un mueble cómodo y elegante, elaborado para aportar funcionalidad, estilo y un toque sofisticado al espacio.',800,22,'https://cdn.dummyjson.com/product-images/furniture/wooden-bathroom-sink-with-mirror/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1855,'Manzana','Manzana es un producto alimenticio fresco y práctico, ideal para consumo diario o para preparar diferentes recetas en casa.',4,3,'https://cdn.dummyjson.com/product-images/groceries/apple/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1856,'Bistec de Res','Bistec de Res es un producto alimenticio fresco y práctico, ideal para consumo diario o para preparar diferentes recetas en casa.',50,51,'https://cdn.dummyjson.com/product-images/groceries/beef-steak/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1857,'Comida para Gato','Comida para Gato es un producto alimenticio fresco y práctico, ideal para consumo diario o para preparar diferentes recetas en casa.',16,9,'https://cdn.dummyjson.com/product-images/groceries/cat-food/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1858,'Carne de Pollo','Carne de Pollo es un producto alimenticio fresco y práctico, ideal para consumo diario o para preparar diferentes recetas en casa.',20,16,'https://cdn.dummyjson.com/product-images/groceries/chicken-meat/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1859,'Aceite de Cocina','Aceite de Cocina es un producto alimenticio fresco y práctico, ideal para consumo diario o para preparar diferentes recetas en casa.',20,3,'https://cdn.dummyjson.com/product-images/groceries/cooking-oil/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1860,'Pepino','Pepino es un producto alimenticio fresco y práctico, ideal para consumo diario o para preparar diferentes recetas en casa.',5,40,'https://cdn.dummyjson.com/product-images/groceries/cucumber/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1861,'Comida para Perro','Comida para Perro es un producto alimenticio fresco y práctico, ideal para consumo diario o para preparar diferentes recetas en casa.',20,45,'https://cdn.dummyjson.com/product-images/groceries/dog-food/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1862,'Huevos','Huevos es un producto alimenticio fresco y práctico, ideal para consumo diario o para preparar diferentes recetas en casa.',36,9,'https://cdn.dummyjson.com/product-images/groceries/eggs/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1863,'Filete de Pescado','Filete de Pescado es un producto alimenticio fresco y práctico, ideal para consumo diario o para preparar diferentes recetas en casa.',50,2,'https://cdn.dummyjson.com/product-images/groceries/fish-steak/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1864,'Pimiento Verde','Pimiento Verde es un producto alimenticio fresco y práctico, ideal para consumo diario o para preparar diferentes recetas en casa.',10,2,'https://cdn.dummyjson.com/product-images/groceries/green-bell-pepper/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1865,'Chile Verde','Chile Verde es un producto alimenticio fresco y práctico, ideal para consumo diario o para preparar diferentes recetas en casa.',10,3,'https://cdn.dummyjson.com/product-images/groceries/green-chili-pepper/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1867,'Helado','Helado es un producto alimenticio fresco y práctico, ideal para consumo diario o para preparar diferentes recetas en casa.',40,8,'https://cdn.dummyjson.com/product-images/groceries/ice-cream/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1868,'Jugo','Jugo es un producto alimenticio fresco y práctico, ideal para consumo diario o para preparar diferentes recetas en casa.',35,1,'https://cdn.dummyjson.com/product-images/groceries/juice/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1869,'Kiwi','Kiwi es un producto alimenticio fresco y práctico, ideal para consumo diario o para preparar diferentes recetas en casa.',15,8,'https://cdn.dummyjson.com/product-images/groceries/kiwi/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1870,'Limón','Limón es un producto alimenticio fresco y práctico, ideal para consumo diario o para preparar diferentes recetas en casa.',5,16,'https://cdn.dummyjson.com/product-images/groceries/lemon/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1871,'Leche','Leche es un producto alimenticio fresco y práctico, ideal para consumo diario o para preparar diferentes recetas en casa.',10,8,'https://cdn.dummyjson.com/product-images/groceries/milk/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2075,'Cómic Deadpool Kills the Marvel Universe','Historia alternativa violenta de Deadpool',240,7,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTRA6yfgnKUOWffqWhXTVW-lTSuaAa8KATQ-w');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2076,'Figura de Aquaman','Figura del rey de Atlantis con tridente',183,5,'https://m.media-amazon.com/images/I/61Q0chDzBKL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2077,'Figura de Levi Ackerman','Figura del capitán de Attack on Titan',173,2,'https://images-na.ssl-images-amazon.com/images/I/51sz7D5CZ4L.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2078,'Manga Bleach Vol. 1','Inicio del manga de shinigamis',160,10,'https://ciudadmangacr.com/cdn/shop/files/3645-product-64487d816b633-bleach-1.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2079,'Peluche de Hello Kitty anime','Peluche del personaje clásico japonés',176,11,'https://i5.walmartimages.com/asr/db63c583-de79-4e09-9e96-ed6a31dcb6f5.cef7ff0c7e4019fc284c61c4e4bdd42c.jpeg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2080,'Figura de Thanos','Figura del villano con el guantelete del infinito',139,5,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSvyEDMxL65Qr0JKt4k11wTTIA6yiL5lBr_hQ');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2081,'Cómic Spawn #1','Primer número del antihéroe Spawn',118,5,'https://i.ebayimg.com/images/g/IgAAAOSw9xxjuy-6/s-l400.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2082,'Figura de Tanjiro Kamado','Figura del protagonista de Demon Slayer',239,8,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS_MqYNQOVD2mdPxzcoeGkZO1LCjYLlPhliSQ');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2083,'Peluche de Doraemon','Peluche del gato cósmico japonés',236,11,'https://i5.walmartimages.com/asr/f173d266-515c-41a6-b1e0-3374423b0f11.8ac5f02095d2f6e97e0b835002c59e1a.jpeg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2084,'Feastables Milk Chocolate','Barra de chocolate con leche de MrBeast',20,20,'https://feastables.com/cdn/shop/files/MilkChocolate_35g_5ct_2x_1dd90a89-8c1f-4a3d-bd7e-8627a0b521f7.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2085,'Feastables Milk Crunch','Barra de chocolate con leche crujiente',20,18,'https://img.pacifiko.com/PROD/resize/1/500x500/B0C7C5K94K.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2086,'Feastables Peanut Butter Chocolate','Barra de chocolate con mantequilla de maní',20,15,'https://img.pacifiko.com/PROD/resize/1/500x500/B0BVP9ZBXD.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2087,'Feastables Almond Chocolate','Barra de chocolate con leche y almendras',23,12,'https://www.sosweetshop.co.uk/cdn/shop/files/feastables-mr-beast-almond-milk-chocolate-bar-60g-553878.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2088,'Feastables Dark Chocolate','Barra de chocolate oscuro MrBeast',27,10,'https://sumerlabs.com/prod/catalogue/7dceedba715d9720ecfebe0d1a704ef2de0e3083/image1glos5qsazbelydqbkqp.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2089,'Feastables Dark Chocolate Sea Salt','Barra de chocolate oscuro con sal marina',38,8,'https://img.pacifiko.com/PROD/resize/1/500x500/MjFkNWUwND.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2090,'Feastables Cookies','Barra de chocolate blanco con galleta',20,14,'https://feastables.com/cdn/shop/files/preview_images/83782f6714804228adce3b269b52bb8d.thumbnail.0000000000.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2091,'Feastables Gummies','Gomitas ácidas MrBeast',20,22,'https://m.media-amazon.com/images/I/81wr6dgQmKL._SL1500_._SX600_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1873,'Café Nescafé','Café Nescafé es un producto alimenticio fresco y práctico, ideal para consumo diario o para preparar diferentes recetas en casa.',75,8,'https://cdn.dummyjson.com/product-images/groceries/nescafe-coffee/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1874,'Papas','Papas es un producto alimenticio fresco y práctico, ideal para consumo diario o para preparar diferentes recetas en casa.',30,49,'https://cdn.dummyjson.com/product-images/groceries/potatoes/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1875,'Proteína en Polvo','Proteína en Polvo es un producto alimenticio fresco y práctico, ideal para consumo diario o para preparar diferentes recetas en casa.',450,51,'https://cdn.dummyjson.com/product-images/groceries/protein-powder/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1876,'Cebollas Rojas','Cebollas Rojas es un producto alimenticio fresco y práctico, ideal para consumo diario o para preparar diferentes recetas en casa.',20,8,'https://cdn.dummyjson.com/product-images/groceries/red-onions/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1877,'Arroz','Arroz es un producto alimenticio fresco y práctico, ideal para consumo diario o para preparar diferentes recetas en casa.',15,3,'https://cdn.dummyjson.com/product-images/groceries/rice/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1878,'Bebidas Gaseosas','Bebidas Gaseosas es un producto alimenticio fresco y práctico, ideal para consumo diario o para preparar diferentes recetas en casa.',8,3,'https://cdn.dummyjson.com/product-images/groceries/soft-drinks/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1879,'Fresa','Fresa es un producto alimenticio fresco y práctico, ideal para consumo diario o para preparar diferentes recetas en casa.',6,178,'https://cdn.dummyjson.com/product-images/groceries/strawberry/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1880,'Caja de Pañuelos Desechables','Caja de Pañuelos Desechables es un producto alimenticio fresco y práctico, ideal para consumo diario o para preparar diferentes recetas en casa.',20,6,'https://cdn.dummyjson.com/product-images/groceries/tissue-paper-box/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1881,'Agua','Agua es un producto alimenticio fresco y práctico, ideal para consumo diario o para preparar diferentes recetas en casa.',10,54,'https://cdn.dummyjson.com/product-images/groceries/water/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1882,'Columpio Decorativo','Columpio Decorativo es un artículo decorativo para el hogar que aporta estilo, personalidad y un toque especial a cualquier ambiente.',750,6,'https://cdn.dummyjson.com/product-images/home-decoration/decoration-swing/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1883,'Marco de Fotos Árbol Familiar','Marco de Fotos Árbol Familiar es un artículo decorativo para el hogar que aporta estilo, personalidad y un toque especial a cualquier ambiente.',150,1,'https://cdn.dummyjson.com/product-images/home-decoration/family-tree-photo-frame/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1884,'Planta Decorativa para el Hogar','Planta Decorativa para el Hogar es un artículo decorativo para el hogar que aporta estilo, personalidad y un toque especial a cualquier ambiente.',100,8,'https://cdn.dummyjson.com/product-images/home-decoration/house-showpiece-plant/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1885,'Maceta','Maceta es un artículo decorativo para el hogar que aporta estilo, personalidad y un toque especial a cualquier ambiente.',120,1,'https://cdn.dummyjson.com/product-images/home-decoration/plant-pot/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1886,'Lámpara de Mesa','Lámpara de Mesa es un artículo decorativo para el hogar que aporta estilo, personalidad y un toque especial a cualquier ambiente.',80,6,'https://cdn.dummyjson.com/product-images/home-decoration/table-lamp/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1888,'Vaso de Aluminio Negro','Vaso de Aluminio Negro es un accesorio de cocina funcional y resistente, útil para preparar, servir u organizar alimentos de forma práctica.',75,3,'https://cdn.dummyjson.com/product-images/kitchen-accessories/black-aluminium-cup/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1889,'Batidor Negro','Batidor Negro es un accesorio de cocina funcional y resistente, útil para preparar, servir u organizar alimentos de forma práctica.',20,3,'https://cdn.dummyjson.com/product-images/kitchen-accessories/black-whisk/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1890,'Licuadora en Caja','Licuadora en Caja es un accesorio de cocina funcional y resistente, útil para preparar, servir u organizar alimentos de forma práctica.',50,5,'https://cdn.dummyjson.com/product-images/kitchen-accessories/boxed-blender/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1891,'Wok de Acero al Carbono','Wok de Acero al Carbono es un accesorio de cocina funcional y resistente, útil para preparar, servir u organizar alimentos de forma práctica.',75,4,'https://cdn.dummyjson.com/product-images/kitchen-accessories/carbon-steel-wok/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1892,'Tabla para Picar','Tabla para Picar es un accesorio de cocina funcional y resistente, útil para preparar, servir u organizar alimentos de forma práctica.',50,2,'https://cdn.dummyjson.com/product-images/kitchen-accessories/chopping-board/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2092,'Feastables Chocolate Milk','Leche sabor a chocolate MrBeast',15,30,'https://img.pacifiko.com/PROD/resize/1/500x500/B0DJMVB9GS.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2093,'MrBeast Burger Combo','Combo de hamburguesa con papas y bebida',120,10,'https://img.cdn4dd.com/cdn-cgi/image/fit=cover,width=750,height=,format=jpeg,quality=80/https://cdn.doordash.com/media/store/header/01c216bc-7b67-4563-b059-943dddbac717.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2094,'MrBeast Burger Beast Style','Hamburguesa estilo Bestia MrBeast',67,15,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQHOfvTfqF75Nng7stQ1BnyyUCjMpytDT43Dw');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2095,'Lunchly Pizza','Pizza Lunchly',38,12,'https://i5.walmartimages.com/asr/fa0b112f-e9d2-458a-a325-1409c0a9e5ec.3c7aa4cc6aa9027f12417ad8b611be35.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2096,'Lunchly Turkey Stackems','Paquete de pavo, queso y galletas Lunchly',30,20,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQMllM0wGbfUTUS0Bpi7Y8lDIOoBBb-oqwH9g');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2097,'Lunchly Nachos','Nachos con salsa y queso Lunchly',43,18,'https://lunchly.com/cdn/shop/files/LUNCHLY_SpicyNachos_PDP_ProductRender_2000x2000_23c4534d-a7fd-45a7-bc61-ef8a9a47444f_1200x.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2098,'MrBeast Hoodie','Sudadera con capucha MrBeast',343,8,'https://i.ebayimg.com/images/g/DG4AAOSwTmpcpl10/s-l1600.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2099,'MrBeast T-Shirt','Camiseta MrBeast',191,25,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRfOowYB0tvxGBk3VsR2UJvlTgF9XtJ8sDo_Q');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2100,'MrBeast Backpack','Mochila MrBeast',282,5,'https://m.media-amazon.com/images/I/61AFpgAoyWL._AC_UY1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1708,'bolso organizador para pañales',' múltiples bolsillos',22,40,' https://m.media-amazon.com/images/I/71fuYJbZBlL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1709,'clutch con monedero integrado',' 2 en 1',13,60,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSQITtJgv3on_Zc_L2D2py6ApCz-ypGwsPq8A&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1710,'bolso de macramé artesanal',' estilo boho',18,45,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSyJD_hYw18RHFxp5Rqx5sCde-BMlOLnwjv0A&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1711,'morral de mezclilla',' casual',15,55,' https://m.media-amazon.com/images/I/715qf40dmVL._AC_UY900_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1712,'bandolera tipo cartera',' elegante y pequeña',20,45,' https://i5.walmartimages.com/asr/56a7a36b-4253-4a0a-a61b-d0705e82fd12.c71d35cc91a6b51e42bbeabd4c101a85.jpeg?odnHeight=612&odnWidth=612&odnBg=FFFFFF');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1713,'bolso estampado étnico',' tejido artesanal',19,40,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSDS1k_AaLBnU7K6FTSSMMghiwhInBIfEcLMw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1714,'mochila de cuero vegano',' ecológica',38,25,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRXfIG1i4BpXr9GjNaAVH3J94rfmIfJ95esdg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1715,'cartera de mano troquelada',' diseño único',14,55,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTAOM91Wc7Sez_Wy4AsZsDMYXYjPgxs5oevrw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1716,'bolso de paja con forro',' verano',16,50,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRDDRnjJ8UtPsV_wXmQu2-ALRKjTIWxdQXHqA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1717,'morral con diseño de punto',' tejido',17,50,' https://oxm.mx/cdn/shop/products/bolsa-rectangular-para-dama-taller-de-cintura-Oaxaca-rojo-negro-blanco-sm-oxm_2_345x@2x.jpg?v=1626710906');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1719,'neceser para artículos de aseo',' portátil',6.5,95,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQzMFPzd4uJoooXld-f7xhAc6reWDCYTiuASQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1720,'bolsa de lona resistente',' campaña',10,70,' https://m.media-amazon.com/images/I/71gupLj9xoL._AC_UY1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1721,'bolso tipo canasta',' mimbre',21,40,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRg0pMV7XsIrmGgHChBadR92cewex4uGueOmg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1723,'bolso de mano acolchado',' estilo puff',25,35,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTQ_VJ6DNbf4KmcSjnBbDXEiYoTjIWZ3iM2Rg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1724,'mochila con puerto usb',' carga fácil',32,30,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRRJJjTz25zbsUXGBezuRInatoJ7UwQOJVP5g&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1725,'cartera de mano con estampado animal',' cartera de mano con estampado animal',12,60,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTn9urGu6bHRRDtN2n5v609qncbS-cwa5fG0A&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1727,'bolsa de mercado reutilizable',' resistente',7,85,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTrkkA4botcS7fZkbaMXodUZfB0RxItvSbApQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1728,'morral tipo cilindro',' original',18,45,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ43XFB5YVGlx3jIHm3R6hMrgSPd-ETOk7ycQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1730,'bolso de hombro reversible',' dos colores',20,45,' https://everlast.com.gt/wp-content/uploads/2025/03/EVDB5Y111-DUFFLE-BAG-VERSITY-bk-front.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1731,'mochila para laptop 15.6',' acolchada',35,30,' https://m.media-amazon.com/images/I/71pi+N7ToAL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1732,'cartera de mano con broche dorado',' cartera de mano con broche dorado',11,65,' https://img.kwcdn.com/product/fancy/9e5b02d5-a33d-4d2c-b46d-a6034b5adc20.jpg?imageMogr2/auto-orient%7CimageView2/2/w/800/q/70/format/webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1734,'bolsa de playa impermeable',' transparente',13,60,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTcg5myQJtQOrJyIrX6p_UFbTLpTFv0PJvxiA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1735,'morral de lona reciclada',' ecológico',14,55,' https://cdn.kemik.gt/2024/08/54516-1200x1200-1.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1736,'bolso de mano con abalorios',' artesanal',28,30,' https://paylessgu.vtexassets.com/arquivos/ids/442955/198595_1.jpg?v=638493972070730000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1737,'riñonera tipo canguro',' unisex',10,75,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSQAdbxD_uDLiVUZj67vWjNvhaJuPWu-1hykw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1738,'bolso de noche terciopelo',' elegante',18,45,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcShlolaBFPlPCNb36bPGdWCc4xrykT4XZVZ2A&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1739,'neceser de viaje colgante',' organizador',9,70,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRpS3iBqivEDCNTYwVj5Rq8A5Zm26nXhfM5Tg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1740,'bandolera con monedero exterior',' práctica',15,55,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRcy9qtI9diqWI49adnR7MMMPktzlkzZJ0-fw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1741,'bolso de mano estructura cuadrada',' moderna',24,40,' https://m.media-amazon.com/images/I/717BKY9GpeL._AC_UY300_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1742,'mochila de estudio',' varios compartimentos',28,35,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTkF3npZUHVimqV88mYkDzPj_zL-dksVLWn8Q&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1743,'cartera de mano tipo buzón',' clásica',13,60,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ4qx7Z0c1MaBmZ3Hu01CeD8sQVRDVaxjeWRA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1744,'bolso de paja con borlas',' veraniego',17,50,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSvkXqcBYK5Odzg8VgFhX6-PR5qz-ZS5DQdaQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1746,'bolso de hombro semirrígido',' formal',26,35,' https://m.media-amazon.com/images/I/41gxJHDMR5L.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1747,'bolsa multiusos plegable',' emergencia',6,100,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRHQi1CN-kMqlNnK9mxtPGUAlirAELy5bAJHw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1748,'riñonera con botella incluida',' hidratación',14,55,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRA5lobVz4z1LV6BTGI2wqHWcWlk4Yvc8WIpg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1749,'bolso para tablet 10 pulgadas',' protector',16,50,' https://www.caselogic.com/-/p/CtqbmzZzbtyeAZSvWJrg71bNaN0qU5tTfYaSFHslwnk/rs:fit/h:480/cb:1.11/w:480/plain/approved/std.lang.all/n_/v2/tneo110_black_main_v2.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1750,'morral con diseño de bandera',' patriótico',12,65,' https://cdnx.jumpseller.com/ecofamy/image/61343435/resize/610/610?1741962419');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1752,'mochila de poliéster resistente',' diaria',25,40,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTf4YEWE896EncKPz2onKM6pDhhA5BiN4s_nA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1753,'cartera de mano con aplicaciones florales',' cartera de mano con aplicaciones florales',14,60,' https://i.ebayimg.com/images/g/vkkAAeSwyVdp1Drd/s-l1200.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1754,'bolso tipo cubo',' con cordón',18,45,' https://i.etsystatic.com/11753315/r/il/379e95/4772027318/il_570xN.4772027318_ar6a.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1756,'neceser tipo estuche rígido',' cosméticos',8,75,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTTG4jY0ibIz9-m-3EkP0n4GvbZGejlQo7qMQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1757,'bandolera múltiples bolsillos',' viajes',22,40,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRYK-YNPzfnsC-RQyr3DRU8EAvLaB1PYlM2Cg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1758,'bolso de mano con espejo integrado',' noche',19,45,' https://i.ebayimg.com/images/g/KEoAAeSwm9do02DC/s-l1200.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1759,'mochila con nevera portátil',' picnic',34,25,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR03FKxLjxJwDnqe518cZ6YZmxKIW_zhzlr3Q&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1760,'cartera de mano metálica',' moderna',16,50,' https://i5.walmartimages.com/asr/a77d78e9-b7c3-4f2d-bc88-8c749d929c86.c5122836b36852d76a06a0233f0da347.jpeg?odnHeight=612&odnWidth=612&odnBg=FFFFFF');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1761,'bolso de lona estampado',' juvenil',11,70,' https://classyleatherbags.com/cdn/shop/files/143_cae42cbd-58c6-4118-858e-519c0bee2b5d_512x512.jpg?v=1762442390');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1762,'morral de red playera',' versátil',9,75,' https://i5.walmartimages.com/asr/f5e36dd4-d328-4bee-9e9a-79bb59235dad.aeec882be76d5e32c8806de8b93c6225.jpeg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1763,'bolso de hombro eco cuero',' clásico',24,38,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQvRxvLQcB8KLAauj4qSd6AWeS-nhpxlbTHzg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1764,'riñonera con cerradura',' seguridad',13,60,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcReP37hQuWqyYnP1ctkSO5nbE8sOYjYV3Whyg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1765,'bolsa de compras aislante térmica',' bolsa de compras aislante térmica',8,80,' https://i5.walmartimages.com/asr/3115db19-7abe-4d5c-b5f8-f8747d449324.5fdab2eaf80fff143f356ba2f0c59ca6.jpeg?odnHeight=612&odnWidth=612&odnBg=FFFFFF');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1766,'bolso para laptop con correa bandolera',' 2 en 1',30,30,' https://img.pacifiko.com/PROD/resize/1/1000x1000/ZTVmYjhiOW_3.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1767,'cartera de mano efecto piel',' elegante',15,55,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQtwwrAVg9JKv9avfvFxn5VWxm8n2uk9zUJSQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1768,'morral tipo almohada',' suave',14,60,' https://image.made-in-china.com/202f0j00eyocihvryFqb/2024-New-Fashion-Tote-Bag-for-Women-Single-Shoulder-Bag.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1769,'bolso de mano con pompón decorativo',' bolso de mano con pompón decorativo',16,50,' https://image-cdn.ubuy.com/400_400_100/66abfa58d66ddf1fd83257d2-carteras-bolsos-bolsas-de-mano-hombro.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1770,'mochila convertibles en cartera',' mochila convertibles en cartera',35,28,' https://www.dressygt.com/cdn/shop/files/e75f812d-6335-4f1c-8446-2fd157f2c444.avif?v=1772653718&width=1920');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1772,'bolso de mano geométrico',' tendencia',21,40,' https://cuerosvelezgt.vtexassets.com/arquivos/ids/248822/1023041-00-01-Morral-de-cuero.jpg?v=637910123042000000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1773,'bandolera transparente',' estadio y conciertos',12,65,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT5UeqCSOIhnYdlXFYIgheDmAtHlQmwG6zzbQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1775,'bolso de mano con cadena gruesa',' elegante',25,35,' https://cuerosvelezgt.vtexassets.com/arquivos/ids/385190-500-auto?v=639125462060570000&width=500&height=auto&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1776,'morral con bolsillo secreto',' antirrobo',20,45,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTzLOjBK_tAa1gUaj2kH2ZH8jXvig-90y3qLg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1777,'bolsa de mano plegable emergencia',' bolsa de mano plegable emergencia',4,120,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSsOdezRPnRfyWAiMvVmveLKmPdYt5tEHCRug&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1778,'bolso de hombro acolchado puff',' tendencia',27,32,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRbVI_lkGw7BVMk2CG6PwfQ3Pg8FIKvchKA4w&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1780,'guitarras clásicas',' instrumentos de cuerdas nylon para música clásica',320,6,'https://upload.wikimedia.org/wikipedia/commons/4/45/GuitareClassique5.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1781,'libros interactivos para niños',' libros con actividades y elementos dinámicos',180,12,'https://m.media-amazon.com/images/I/81xp8tJTjdL._AC_SY300_SX300_QL70_ML2_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1950,'Palo Selfie Monopié','Palo Selfie Monopié es un accesorio móvil práctico y moderno, diseñado para mejorar la experiencia de uso de dispositivos electrónicos.',120,8,'https://cdn.dummyjson.com/product-images/mobile-accessories/selfie-stick-monopod/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1951,'Pedestal para Cámara de Estudio de TV','Pedestal para Cámara de Estudio de TV es un accesorio móvil práctico y moderno, diseñado para mejorar la experiencia de uso de dispositivos electrónicos.',150,11,'https://cdn.dummyjson.com/product-images/mobile-accessories/tv-studio-camera-pedestal/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1952,'Motocicleta Genérica','Motocicleta Genérica es una motocicleta diseñada para ofrecer rendimiento, movilidad y una experiencia de conducción cómoda y emocionante.',13500,3,'https://cdn.dummyjson.com/product-images/motorcycle/generic-motorcycle/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1953,'Kawasaki Z800','Kawasaki Z800 es una motocicleta diseñada para ofrecer rendimiento, movilidad y una experiencia de conducción cómoda y emocionante.',150000,5,'https://cdn.dummyjson.com/product-images/motorcycle/kawasaki-z800/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1954,'MotoGP CI.H1','MotoGP CI.H1 es una motocicleta diseñada para ofrecer rendimiento, movilidad y una experiencia de conducción cómoda y emocionante.',120000,8,'https://cdn.dummyjson.com/product-images/motorcycle/motogp-ci.h1/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1955,'Motocicleta Scooter','Motocicleta Scooter es una motocicleta diseñada para ofrecer rendimiento, movilidad y una experiencia de conducción cómoda y emocionante.',15000,1,'https://cdn.dummyjson.com/product-images/motorcycle/scooter-motorcycle/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1956,'Motocicleta Deportiva','Motocicleta Deportiva es una motocicleta diseñada para ofrecer rendimiento, movilidad y una experiencia de conducción cómoda y emocionante.',25000,3,'https://cdn.dummyjson.com/product-images/motorcycle/sportbike-motorcycle/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1957,'Jabón de Manos Attitude Super Leaves','Jabón de Manos Attitude Super Leaves es un producto para el cuidado de la piel formulado para limpiar, hidratar o proteger, dejando una sensación fresca y saludable.',35,77,'https://cdn.dummyjson.com/product-images/skin-care/attitude-super-leaves-hand-soap/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1958,'Gel de Baño Olay Ultra Moisture con Manteca de Karité','Gel de Baño Olay Ultra Moisture con Manteca de Karité es un producto para el cuidado de la piel formulado para limpiar, hidratar o proteger, dejando una sensación fresca y saludable.',55,22,'https://cdn.dummyjson.com/product-images/skin-care/olay-ultra-moisture-shea-butter-body-wash/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1959,'Loción Corporal y Facial Vaseline Men','Loción Corporal y Facial Vaseline Men es un producto para el cuidado de la piel formulado para limpiar, hidratar o proteger, dejando una sensación fresca y saludable.',75,35,'https://cdn.dummyjson.com/product-images/skin-care/vaseline-men-body-and-face-lotion/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1960,'iPhone 5s','iPhone 5s es un teléfono inteligente con funciones útiles para comunicación, fotografía, entretenimiento y uso diario.',4500,3,'https://cdn.dummyjson.com/product-images/smartphones/iphone-5s/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1962,'iPhone 13 Pro','iPhone 13 Pro es un teléfono inteligente con funciones útiles para comunicación, fotografía, entretenimiento y uso diario.',6000,1,'https://cdn.dummyjson.com/product-images/smartphones/iphone-13-pro/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1963,'iPhone X','iPhone X es un teléfono inteligente con funciones útiles para comunicación, fotografía, entretenimiento y uso diario.',5500,8,'https://cdn.dummyjson.com/product-images/smartphones/iphone-x/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1964,'Oppo A57','Oppo A57 es un teléfono inteligente con funciones útiles para comunicación, fotografía, entretenimiento y uso diario.',1500,1,'https://cdn.dummyjson.com/product-images/smartphones/oppo-a57/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1965,'Oppo F19 Pro Plus','Oppo F19 Pro Plus es un teléfono inteligente con funciones útiles para comunicación, fotografía, entretenimiento y uso diario.',1900,8,'https://cdn.dummyjson.com/product-images/smartphones/oppo-f19-pro-plus/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1967,'Realme C35','Realme C35 es un teléfono inteligente con funciones útiles para comunicación, fotografía, entretenimiento y uso diario.',2000,2,'https://cdn.dummyjson.com/product-images/smartphones/realme-c35/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1968,'Realme X','Realme X es un teléfono inteligente con funciones útiles para comunicación, fotografía, entretenimiento y uso diario.',2500,15,'https://cdn.dummyjson.com/product-images/smartphones/realme-x/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1969,'Realme XT','Realme XT es un teléfono inteligente con funciones útiles para comunicación, fotografía, entretenimiento y uso diario.',1600,1,'https://cdn.dummyjson.com/product-images/smartphones/realme-xt/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1970,'Samsung Galaxy S7','Samsung Galaxy S7 es un teléfono inteligente con funciones útiles para comunicación, fotografía, entretenimiento y uso diario.',2000,3,'https://cdn.dummyjson.com/product-images/smartphones/samsung-galaxy-s7/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1971,'Samsung Galaxy S8','Samsung Galaxy S8 es un teléfono inteligente con funciones útiles para comunicación, fotografía, entretenimiento y uso diario.',2200,12,'https://cdn.dummyjson.com/product-images/smartphones/samsung-galaxy-s8/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1972,'Samsung Galaxy S10','Samsung Galaxy S10 es un teléfono inteligente con funciones útiles para comunicación, fotografía, entretenimiento y uso diario.',2800,8,'https://cdn.dummyjson.com/product-images/smartphones/samsung-galaxy-s10/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1973,'Vivo S1','Vivo S1 es un teléfono inteligente con funciones útiles para comunicación, fotografía, entretenimiento y uso diario.',1500,8,'https://cdn.dummyjson.com/product-images/smartphones/vivo-s1/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1974,'Vivo V9','Vivo V9 es un teléfono inteligente con funciones útiles para comunicación, fotografía, entretenimiento y uso diario.',1630,4,'https://cdn.dummyjson.com/product-images/smartphones/vivo-v9/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1975,'Vivo X21','Vivo X21 es un teléfono inteligente con funciones útiles para comunicación, fotografía, entretenimiento y uso diario.',1520,1,'https://cdn.dummyjson.com/product-images/smartphones/vivo-x21/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1976,'Balón de Fútbol Americano','Balón de Fútbol Americano es un accesorio deportivo diseñado para entrenamiento, práctica o juego, ofreciendo utilidad y buen desempeño.',150,3,'https://cdn.dummyjson.com/product-images/sports-accessories/american-football/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1977,'Pelota de Béisbol','Pelota de Béisbol es un accesorio deportivo diseñado para entrenamiento, práctica o juego, ofreciendo utilidad y buen desempeño.',55,3,'https://cdn.dummyjson.com/product-images/sports-accessories/baseball-ball/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1978,'Guante de Béisbol','Guante de Béisbol es un accesorio deportivo diseñado para entrenamiento, práctica o juego, ofreciendo utilidad y buen desempeño.',120,8,'https://cdn.dummyjson.com/product-images/sports-accessories/baseball-glove/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1979,'Balón de Baloncesto','Balón de Baloncesto es un accesorio deportivo diseñado para entrenamiento, práctica o juego, ofreciendo utilidad y buen desempeño.',150,6,'https://cdn.dummyjson.com/product-images/sports-accessories/basketball/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1980,'Aro de Baloncesto','Aro de Baloncesto es un accesorio deportivo diseñado para entrenamiento, práctica o juego, ofreciendo utilidad y buen desempeño.',135,81,'https://cdn.dummyjson.com/product-images/sports-accessories/basketball-rim/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1981,'Pelota de Críquet','Pelota de Críquet es un accesorio deportivo diseñado para entrenamiento, práctica o juego, ofreciendo utilidad y buen desempeño.',150,4,'https://cdn.dummyjson.com/product-images/sports-accessories/cricket-ball/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1982,'Bate de Críquet','Bate de Críquet es un accesorio deportivo diseñado para entrenamiento, práctica o juego, ofreciendo utilidad y buen desempeño.',320,48,'https://cdn.dummyjson.com/product-images/sports-accessories/cricket-bat/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1984,'Wicket de Críquet','Wicket de Críquet es un accesorio deportivo diseñado para entrenamiento, práctica o juego, ofreciendo utilidad y buen desempeño.',352,6,'https://cdn.dummyjson.com/product-images/sports-accessories/cricket-wicket/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1985,'Volante de Plumas','Volante de Plumas es un accesorio deportivo diseñado para entrenamiento, práctica o juego, ofreciendo utilidad y buen desempeño.',100,8,'https://cdn.dummyjson.com/product-images/sports-accessories/feather-shuttlecock/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1986,'Balón de Fútbol','Balón de Fútbol es un accesorio deportivo diseñado para entrenamiento, práctica o juego, ofreciendo utilidad y buen desempeño.',200,8,'https://cdn.dummyjson.com/product-images/sports-accessories/football/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1987,'Pelota de Golf','Pelota de Golf es un accesorio deportivo diseñado para entrenamiento, práctica o juego, ofreciendo utilidad y buen desempeño.',25,3,'https://cdn.dummyjson.com/product-images/sports-accessories/golf-ball/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1989,'Bate de Béisbol Metálico','Bate de Béisbol Metálico es un accesorio deportivo diseñado para entrenamiento, práctica o juego, ofreciendo utilidad y buen desempeño.',320,1,'https://cdn.dummyjson.com/product-images/sports-accessories/metal-baseball-bat/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1990,'Pelota de Tenis','Pelota de Tenis es un accesorio deportivo diseñado para entrenamiento, práctica o juego, ofreciendo utilidad y buen desempeño.',15,4,'https://cdn.dummyjson.com/product-images/sports-accessories/tennis-ball/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1991,'Raqueta de Tenis','Raqueta de Tenis es un accesorio deportivo diseñado para entrenamiento, práctica o juego, ofreciendo utilidad y buen desempeño.',22,6,'https://cdn.dummyjson.com/product-images/sports-accessories/tennis-racket/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1992,'Balón de Voleibol','Balón de Voleibol es un accesorio deportivo diseñado para entrenamiento, práctica o juego, ofreciendo utilidad y buen desempeño.',25,5,'https://cdn.dummyjson.com/product-images/sports-accessories/volleyball/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1993,'Gafas de Sol Negras','Gafas de Sol Negras son gafas de sol con diseño atractivo y protección UV, ideales para complementar tu estilo y cuidar la vista.',50,8,'https://cdn.dummyjson.com/product-images/sunglasses/black-sun-glasses/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1994,'Gafas de Sol Clásicas','Gafas de Sol Clásicas son gafas de sol con diseño atractivo y protección UV, ideales para complementar tu estilo y cuidar la vista.',150,6,'https://cdn.dummyjson.com/product-images/sunglasses/classic-sun-glasses/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1995,'Gafas Verdes y Negras','Gafas Verdes y Negras son gafas de sol con diseño atractivo y protección UV, ideales para complementar tu estilo y cuidar la vista.',300,2,'https://cdn.dummyjson.com/product-images/sunglasses/green-and-black-glasses/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1996,'Gafas de Fiesta','Gafas de Fiesta son gafas de sol con diseño atractivo y protección UV, ideales para complementar tu estilo y cuidar la vista.',150,0,'https://cdn.dummyjson.com/product-images/sunglasses/party-glasses/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1997,'Gafas de Sol','Gafas de Sol son gafas de sol con diseño atractivo y protección UV, ideales para complementar tu estilo y cuidar la vista.',130,5,'https://cdn.dummyjson.com/product-images/sunglasses/sunglasses/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1998,'iPad Mini 2021 Color Starlight','iPad Mini 2021 Color Starlight es una tableta versátil y moderna, ideal para productividad, entretenimiento, lectura y tareas cotidianas.',4000,1,'https://cdn.dummyjson.com/product-images/tablets/ipad-mini-2021-starlight/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1999,'Samsung Galaxy Tab S8 Plus Gris','Samsung Galaxy Tab S8 Plus Gris es una tableta versátil y moderna, ideal para productividad, entretenimiento, lectura y tareas cotidianas.',4500,3,'https://cdn.dummyjson.com/product-images/tablets/samsung-galaxy-tab-s8-plus-grey/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2000,'Samsung Galaxy Tab Blanca','Samsung Galaxy Tab Blanca es una tableta versátil y moderna, ideal para productividad, entretenimiento, lectura y tareas cotidianas.',4500,3,'https://cdn.dummyjson.com/product-images/tablets/samsung-galaxy-tab-white/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2002,'Vestido de Verano para Niña','Vestido de Verano para Niña es una prenda superior cómoda y con estilo, adecuada para diferentes ocasiones y combinaciones de vestuario.',785,1,'https://cdn.dummyjson.com/product-images/tops/girl-summer-dress/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2003,'Vestido Gris','Vestido Gris es una prenda superior cómoda y con estilo, adecuada para diferentes ocasiones y combinaciones de vestuario.',650,8,'https://cdn.dummyjson.com/product-images/tops/gray-dress/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2004,'Vestido Corto','Vestido Corto es una prenda superior cómoda y con estilo, adecuada para diferentes ocasiones y combinaciones de vestuario.',780,1,'https://cdn.dummyjson.com/product-images/tops/short-frock/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2005,'Vestido de Tartán','Vestido de Tartán es una prenda superior cómoda y con estilo, adecuada para diferentes ocasiones y combinaciones de vestuario.',1200,7,'https://cdn.dummyjson.com/product-images/tops/tartan-dress/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2007,'Charger SXT RWD','Charger SXT RWD es un vehículo diseñado para ofrecer comodidad, desempeño y practicidad en distintos tipos de recorridos.',65000,2,'https://cdn.dummyjson.com/product-images/vehicle/charger-sxt-rwd/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2008,'Dodge Hornet GT Plus','Dodge Hornet GT Plus es un vehículo diseñado para ofrecer comodidad, desempeño y practicidad en distintos tipos de recorridos.',145000,3,'https://cdn.dummyjson.com/product-images/vehicle/dodge-hornet-gt-plus/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2009,'Durango SXT RWD','Durango SXT RWD es un vehículo diseñado para ofrecer comodidad, desempeño y practicidad en distintos tipos de recorridos.',185000,8,'https://cdn.dummyjson.com/product-images/vehicle/durango-sxt-rwd/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2010,'Pacifica Touring','Pacifica Touring es un vehículo diseñado para ofrecer comodidad, desempeño y practicidad en distintos tipos de recorridos.',120000,1,'https://cdn.dummyjson.com/product-images/vehicle/pacifica-touring/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2011,'Bolso Azul para Mujer','Bolso Azul para Mujer es un bolso para mujer elegante y funcional, con espacio suficiente para uso diario y un estilo moderno.',8000,33,'https://cdn.dummyjson.com/product-images/womens-bags/blue-women''s-handbag/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2012,'Bolso de Cuero Heshe para Mujer','Bolso de Cuero Heshe para Mujer es un bolso para mujer elegante y funcional, con espacio suficiente para uso diario y un estilo moderno.',10000,2,'https://cdn.dummyjson.com/product-images/womens-bags/heshe-women''s-leather-bag/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2013,'Bolso Prada para Mujer','Bolso Prada para Mujer es un bolso para mujer elegante y funcional, con espacio suficiente para uso diario y un estilo moderno.',15000,18,'https://cdn.dummyjson.com/product-images/womens-bags/prada-women-bag/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2014,'Mochila Blanca de Cuero Sintético','Mochila Blanca de Cuero Sintético es un bolso para mujer elegante y funcional, con espacio suficiente para uso diario y un estilo moderno.',800,3,'https://cdn.dummyjson.com/product-images/womens-bags/white-faux-leather-backpack/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2015,'Bolso Negro para Mujer','Bolso Negro para Mujer es un bolso para mujer elegante y funcional, con espacio suficiente para uso diario y un estilo moderno.',600,38,'https://cdn.dummyjson.com/product-images/womens-bags/women-handbag-black/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2016,'Vestido de Gala Negro para Mujer','Vestido de Gala Negro para Mujer es un vestido para mujer con diseño atractivo, ideal para ocasiones casuales, formales o especiales según el estilo.',600,2,'https://cdn.dummyjson.com/product-images/womens-dresses/black-women''s-gown/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2017,'Corsé de Cuero con Falda','Corsé de Cuero con Falda es un vestido para mujer con diseño atractivo, ideal para ocasiones casuales, formales o especiales según el estilo.',450,3,'https://cdn.dummyjson.com/product-images/womens-dresses/corset-leather-with-skirt/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2018,'Corsé con Falda Negra','Corsé con Falda Negra es un vestido para mujer con diseño atractivo, ideal para ocasiones casuales, formales o especiales según el estilo.',400,52,'https://cdn.dummyjson.com/product-images/womens-dresses/corset-with-black-skirt/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2019,'Vestido con Estampado de Guisantes','Vestido con Estampado de Guisantes es un vestido para mujer con diseño atractivo, ideal para ocasiones casuales, formales o especiales según el estilo.',750,8,'https://cdn.dummyjson.com/product-images/womens-dresses/dress-pea/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2020,'Traje Marni Rojo y Negro','Traje Marni Rojo y Negro es un vestido para mujer con diseño atractivo, ideal para ocasiones casuales, formales o especiales según el estilo.',600,1,'https://cdn.dummyjson.com/product-images/womens-dresses/marni-red-&-black-suit/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2021,'Arete de Cristal Verde','Arete de Cristal Verde es una pieza de joyería para mujer que aporta brillo, elegancia y un detalle distintivo al atuendo.',450,8,'https://cdn.dummyjson.com/product-images/womens-jewellery/green-crystal-earring/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2022,'Arete Ovalado Verde','Arete Ovalado Verde es una pieza de joyería para mujer que aporta brillo, elegancia y un detalle distintivo al atuendo.',400,87,'https://cdn.dummyjson.com/product-images/womens-jewellery/green-oval-earring/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2023,'Arete Tropical','Arete Tropical es una pieza de joyería para mujer que aporta brillo, elegancia y un detalle distintivo al atuendo.',350,3,'https://cdn.dummyjson.com/product-images/womens-jewellery/tropical-earring/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2025,'Zapatos de Tacón Calvin Klein','Zapatos de Tacón Calvin Klein son zapatos para mujer que combinan estilo, comodidad y versatilidad para diferentes ocasiones.',300,18,'https://cdn.dummyjson.com/product-images/womens-shoes/calvin-klein-heel-shoes/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2026,'Zapatos Dorados para Mujer','Zapatos Dorados para Mujer son zapatos para mujer que combinan estilo, comodidad y versatilidad para diferentes ocasiones.',135,61,'https://cdn.dummyjson.com/product-images/womens-shoes/golden-shoes-woman/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2027,'Zapatos Pampi','Zapatos Pampi son zapatos para mujer que combinan estilo, comodidad y versatilidad para diferentes ocasiones.',250,3,'https://cdn.dummyjson.com/product-images/womens-shoes/pampi-shoes/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2028,'Zapatos Rojos','Zapatos Rojos son zapatos para mujer que combinan estilo, comodidad y versatilidad para diferentes ocasiones.',200,18,'https://cdn.dummyjson.com/product-images/womens-shoes/red-shoes/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1893,'Exprimidor de Cítricos Amarillo','Exprimidor de Cítricos Amarillo es un accesorio de cocina funcional y resistente, útil para preparar, servir u organizar alimentos de forma práctica.',25,85,'https://cdn.dummyjson.com/product-images/kitchen-accessories/citrus-squeezer-yellow/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1894,'Cortador de Huevos','Cortador de Huevos es un accesorio de cocina funcional y resistente, útil para preparar, servir u organizar alimentos de forma práctica.',15,1,'https://cdn.dummyjson.com/product-images/kitchen-accessories/egg-slicer/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1895,'Estufa Eléctrica','Estufa Eléctrica es un accesorio de cocina funcional y resistente, útil para preparar, servir u organizar alimentos de forma práctica.',550,8,'https://cdn.dummyjson.com/product-images/kitchen-accessories/electric-stove/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1896,'Colador de Malla Fina','Colador de Malla Fina es un accesorio de cocina funcional y resistente, útil para preparar, servir u organizar alimentos de forma práctica.',100,6,'https://cdn.dummyjson.com/product-images/kitchen-accessories/fine-mesh-strainer/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1897,'Tenedor','Tenedor es un accesorio de cocina funcional y resistente, útil para preparar, servir u organizar alimentos de forma práctica.',3,1,'https://cdn.dummyjson.com/product-images/kitchen-accessories/fork/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1898,'Vaso','Vaso es un accesorio de cocina funcional y resistente, útil para preparar, servir u organizar alimentos de forma práctica.',15,3,'https://cdn.dummyjson.com/product-images/kitchen-accessories/glass/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1899,'Rallador Negro','Rallador Negro es un accesorio de cocina funcional y resistente, útil para preparar, servir u organizar alimentos de forma práctica.',20,8,'https://cdn.dummyjson.com/product-images/kitchen-accessories/grater-black/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1900,'Batidora de Mano','Batidora de Mano es un accesorio de cocina funcional y resistente, útil para preparar, servir u organizar alimentos de forma práctica.',15,4,'https://cdn.dummyjson.com/product-images/kitchen-accessories/hand-blender/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1901,'Bandeja para Cubos de Hielo','Bandeja para Cubos de Hielo es un accesorio de cocina funcional y resistente, útil para preparar, servir u organizar alimentos de forma práctica.',30,1,'https://cdn.dummyjson.com/product-images/kitchen-accessories/ice-cube-tray/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1902,'Tamiz de Cocina','Tamiz de Cocina es un accesorio de cocina funcional y resistente, útil para preparar, servir u organizar alimentos de forma práctica.',30,87,'https://cdn.dummyjson.com/product-images/kitchen-accessories/kitchen-sieve/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1903,'Cuchillo','Cuchillo es un accesorio de cocina funcional y resistente, útil para preparar, servir u organizar alimentos de forma práctica.',15,9,'https://cdn.dummyjson.com/product-images/kitchen-accessories/knife/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1905,'Horno de Microondas','Horno de Microondas es un accesorio de cocina funcional y resistente, útil para preparar, servir u organizar alimentos de forma práctica.',820,68,'https://cdn.dummyjson.com/product-images/kitchen-accessories/microwave-oven/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1906,'Soporte Tipo Árbol para Tazas','Soporte Tipo Árbol para Tazas es un accesorio de cocina funcional y resistente, útil para preparar, servir u organizar alimentos de forma práctica.',40,6,'https://cdn.dummyjson.com/product-images/kitchen-accessories/mug-tree-stand/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1907,'Sartén','Sartén es un accesorio de cocina funcional y resistente, útil para preparar, servir u organizar alimentos de forma práctica.',50,1,'https://cdn.dummyjson.com/product-images/kitchen-accessories/pan/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1908,'Plato','Plato es un accesorio de cocina funcional y resistente, útil para preparar, servir u organizar alimentos de forma práctica.',20,3,'https://cdn.dummyjson.com/product-images/kitchen-accessories/plate/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1910,'Olla Plateada con Tapa de Vidrio','Olla Plateada con Tapa de Vidrio es un accesorio de cocina funcional y resistente, útil para preparar, servir u organizar alimentos de forma práctica.',100,1,'https://cdn.dummyjson.com/product-images/kitchen-accessories/silver-pot-with-glass-cap/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1911,'Espátula Ranurada','Espátula Ranurada es un accesorio de cocina funcional y resistente, útil para preparar, servir u organizar alimentos de forma práctica.',10,3,'https://cdn.dummyjson.com/product-images/kitchen-accessories/slotted-turner/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1912,'Especiero','Especiero es un accesorio de cocina funcional y resistente, útil para preparar, servir u organizar alimentos de forma práctica.',10,8,'https://cdn.dummyjson.com/product-images/kitchen-accessories/spice-rack/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1913,'Cuchara','Cuchara es un accesorio de cocina funcional y resistente, útil para preparar, servir u organizar alimentos de forma práctica.',5,1,'https://cdn.dummyjson.com/product-images/kitchen-accessories/spoon/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1914,'Bandeja','Bandeja es un accesorio de cocina funcional y resistente, útil para preparar, servir u organizar alimentos de forma práctica.',15,2,'https://cdn.dummyjson.com/product-images/kitchen-accessories/tray/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1915,'Rodillo de Madera','Rodillo de Madera es un accesorio de cocina funcional y resistente, útil para preparar, servir u organizar alimentos de forma práctica.',20,8,'https://cdn.dummyjson.com/product-images/kitchen-accessories/wooden-rolling-pin/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1916,'Pelador Amarillo','Pelador Amarillo es un accesorio de cocina funcional y resistente, útil para preparar, servir u organizar alimentos de forma práctica.',15,1,'https://cdn.dummyjson.com/product-images/kitchen-accessories/yellow-peeler/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1917,'Apple MacBook Pro de 14 Pulgadas Gris Espacial','Apple MacBook Pro de 14 Pulgadas Gris Espacial es una computadora portátil moderna y potente, adecuada para productividad, entretenimiento y tareas diarias.',14500,3,'https://cdn.dummyjson.com/product-images/laptops/apple-macbook-pro-14-inch-space-grey/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1918,'Portátil Asus Zenbook Pro de Doble Pantalla','Portátil Asus Zenbook Pro de Doble Pantalla es una computadora portátil moderna y potente, adecuada para productividad, entretenimiento y tareas diarias.',13500,8,'https://cdn.dummyjson.com/product-images/laptops/asus-zenbook-pro-dual-screen-laptop/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1919,'Huawei Matebook X Pro','Huawei Matebook X Pro es una computadora portátil moderna y potente, adecuada para productividad, entretenimiento y tareas diarias.',9500,1,'https://cdn.dummyjson.com/product-images/laptops/huawei-matebook-x-pro/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1920,'Lenovo Yoga 920','Lenovo Yoga 920 es una computadora portátil moderna y potente, adecuada para productividad, entretenimiento y tareas diarias.',10500,3,'https://cdn.dummyjson.com/product-images/laptops/lenovo-yoga-920/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1921,'Nueva Portátil DELL XPS 13 9300','Nueva Portátil DELL XPS 13 9300 es una computadora portátil moderna y potente, adecuada para productividad, entretenimiento y tareas diarias.',15000,5,'https://cdn.dummyjson.com/product-images/laptops/new-dell-xps-13-9300-laptop/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1922,'Camisa a Cuadros Azul y Negra','Camisa a Cuadros Azul y Negra es una prenda para hombre cómoda y con estilo, adecuada para ocasiones casuales o semi formales.',150,8,'https://cdn.dummyjson.com/product-images/mens-shirts/blue-&-black-check-shirt/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1923,'Camiseta Gigabyte Aorus para Hombre','Camiseta Gigabyte Aorus para Hombre es una prenda para hombre cómoda y con estilo, adecuada para ocasiones casuales o semi formales.',120,84,'https://cdn.dummyjson.com/product-images/mens-shirts/gigabyte-aorus-men-tshirt/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1924,'Camisa de Cuadros para Hombre','Camisa de Cuadros para Hombre es una prenda para hombre cómoda y con estilo, adecuada para ocasiones casuales o semi formales.',125,6,'https://cdn.dummyjson.com/product-images/mens-shirts/man-plaid-shirt/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1926,'Camisa a Cuadros para Hombre','Camisa a Cuadros para Hombre es una prenda para hombre cómoda y con estilo, adecuada para ocasiones casuales o semi formales.',140,13,'https://cdn.dummyjson.com/product-images/mens-shirts/men-check-shirt/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1927,'Nike Air Jordan 1 Roja y Negra','Nike Air Jordan 1 Roja y Negra son zapatos para hombre diseñados para combinar comodidad, estilo y uso diario o deportivo.',1200,1,'https://cdn.dummyjson.com/product-images/mens-shoes/nike-air-jordan-1-red-and-black/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1928,'Tacos de Béisbol Nike','Tacos de Béisbol Nike son zapatos para hombre diseñados para combinar comodidad, estilo y uso diario o deportivo.',700,1,'https://cdn.dummyjson.com/product-images/mens-shoes/nike-baseball-cleats/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1929,'Zapatillas Puma Future Rider','Zapatillas Puma Future Rider son zapatos para hombre diseñados para combinar comodidad, estilo y uso diario o deportivo.',650,8,'https://cdn.dummyjson.com/product-images/mens-shoes/puma-future-rider-trainers/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1931,'Zapatillas Deportivas Blanco Roto Rojo','Zapatillas Deportivas Blanco Roto Rojo son zapatos para hombre diseñados para combinar comodidad, estilo y uso diario o deportivo.',650,3,'https://cdn.dummyjson.com/product-images/mens-shoes/sports-sneakers-off-white-red/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1932,'Reloj con Correa de Cuero Marrón','Reloj con Correa de Cuero Marrón es un reloj para hombre elegante y funcional, pensado para complementar el estilo personal con precisión y distinción.',120000,58,'https://cdn.dummyjson.com/product-images/mens-watches/brown-leather-belt-watch/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1933,'Longines Master Collection','Longines Master Collection es un reloj para hombre elegante y funcional, pensado para complementar el estilo personal con precisión y distinción.',85000,333,'https://cdn.dummyjson.com/product-images/mens-watches/longines-master-collection/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1934,'Rolex Cellini Date con Esfera Negra','Rolex Cellini Date con Esfera Negra es un reloj para hombre elegante y funcional, pensado para complementar el estilo personal con precisión y distinción.',350000,1,'https://cdn.dummyjson.com/product-images/mens-watches/rolex-cellini-date-black-dial/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1935,'Rolex Cellini Moonphase Men','Rolex Cellini Moonphase es un reloj para hombre elegante y funcional, pensado para complementar el estilo personal con precisión y distinción.',450000,2,'https://cdn.dummyjson.com/product-images/mens-watches/rolex-cellini-moonphase/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1936,'Rolex Datejust','Rolex Datejust es un reloj para hombre elegante y funcional, pensado para complementar el estilo personal con precisión y distinción.',1000000,8,'https://cdn.dummyjson.com/product-images/mens-watches/rolex-datejust/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1937,'Reloj Rolex Submariner','Reloj Rolex Submariner es un reloj para hombre elegante y funcional, pensado para complementar el estilo personal con precisión y distinción.',855000,13,'https://cdn.dummyjson.com/product-images/mens-watches/rolex-submariner-watch/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1938,'Amazon Echo Plus','Amazon Echo Plus es un accesorio móvil práctico y moderno, diseñado para mejorar la experiencia de uso de dispositivos electrónicos.',35,8,'https://cdn.dummyjson.com/product-images/mobile-accessories/amazon-echo-plus/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1939,'Apple AirPods','Apple AirPods es un accesorio móvil práctico y moderno, diseñado para mejorar la experiencia de uso de dispositivos electrónicos.',800,1,'https://cdn.dummyjson.com/product-images/mobile-accessories/apple-airpods/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1940,'Apple AirPods Max Plateados','Apple AirPods Max Plateados es un accesorio móvil práctico y moderno, diseñado para mejorar la experiencia de uso de dispositivos electrónicos.',5600,8,'https://cdn.dummyjson.com/product-images/mobile-accessories/apple-airpods-max-silver/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1942,'Apple HomePod Mini Gris Cósmico','Apple HomePod Mini Gris Cósmico es un accesorio móvil práctico y moderno, diseñado para mejorar la experiencia de uso de dispositivos electrónicos.',250,3,'https://cdn.dummyjson.com/product-images/mobile-accessories/apple-homepod-mini-cosmic-grey/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1943,'Cargador para iPhone Apple','Cargador para iPhone Apple es un accesorio móvil práctico y moderno, diseñado para mejorar la experiencia de uso de dispositivos electrónicos.',200,8,'https://cdn.dummyjson.com/product-images/mobile-accessories/apple-iphone-charger/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1944,'Batería Externa Apple MagSafe','Batería Externa Apple MagSafe es un accesorio móvil práctico y moderno, diseñado para mejorar la experiencia de uso de dispositivos electrónicos.',500,2,'https://cdn.dummyjson.com/product-images/mobile-accessories/apple-magsafe-battery-pack/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1945,'Apple Watch Series 4 Dorado','Apple Watch Series 4 Dorado es un accesorio móvil práctico y moderno, diseñado para mejorar la experiencia de uso de dispositivos electrónicos.',3500,18,'https://cdn.dummyjson.com/product-images/mobile-accessories/apple-watch-series-4-gold/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1946,'Audífonos Inalámbricos Beats Flex','Audífonos Inalámbricos Beats Flex es un accesorio móvil práctico y moderno, diseñado para mejorar la experiencia de uso de dispositivos electrónicos.',1500,13,'https://cdn.dummyjson.com/product-images/mobile-accessories/beats-flex-wireless-earphones/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1948,'Monopié','Monopié es un accesorio móvil práctico y moderno, diseñado para mejorar la experiencia de uso de dispositivos electrónicos.',120,3,'https://cdn.dummyjson.com/product-images/mobile-accessories/monopod/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1949,'Lámpara para Selfies con iPhone','Lámpara para Selfies con iPhone es un accesorio móvil práctico y moderno, diseñado para mejorar la experiencia de uso de dispositivos electrónicos.',20,5,'https://cdn.dummyjson.com/product-images/mobile-accessories/selfie-lamp-with-iphone/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (552,'guantes termicos','guantes termicos',751,10,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSuQR1Ct27moz3D634167fFJF5U50QvjKvvrw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (556,'calentador electrico portatil','calentador electrico portatil',1115,13,'https://img.kwcdn.com/product/algo_check/auto/6c159c651abed328adee64a445ecd709_1752831864264.jpg?imageMogr2/auto-orient%7CimageView2/2/w/800/q/70/format/webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (560,'bikini mujer moderno','bikini mujer moderno',1588,15,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQrfoRmGETZd3QxzPGdXt4escdVsGSlC5oz5g&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (564,'protector solar spf50','protector solar spf50',659,17,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRPA3BhQPz4rwns1XLLY2noikspJxlf2tC91A&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (789,'set de joyería',' conjunto',20,40,'https://m.media-amazon.com/images/I/61w9P0Uh-+L._AC_UF350,350_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (792,'brazalete metálico',' accesorio',9,85,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRtYB4UfFYnIV-zfQ2S3uUlE_V80zKRg9BVFw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (796,'anillo con piedra',' accesorio',12,70,'https://i.ebayimg.com/images/g/HBkAAeSw4TxpU8Au/s-l1200.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (798,'collar minimalista',' accesorio',9,90,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRRWgPZr2D2CzEBBbiXxmUdtbCLtU7XyexByg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (802,'anillo de compromiso',' accesorio',30,20,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTJcfIVVUUVBKPui_D5QSwzYlosSGHrdNF38g&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (815,'dije de estrella',' accesorio',5,120,'https://siman.vtexassets.com/arquivos/ids/7802508-800-auto?v=639064461939170000&width=800&height=auto&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (820,'anillo con diamante sintético',' accesorio',20,40,'https://cdn-media.glamira.com/media/product/newgeneration/view/1/sku/anegy-emerald-7n/diamond/diamond-zirconia_AAAAA/stone2/diamond-zirconia_AAAAA/alloycolour/yellow.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (825,'anillo doble',' accesorio',11,75,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcStd-JfJmPHrVrI5PLr3U0sjilnoV4zq1OItA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (830,'pulsera de plata fina',' accesorio',13,60,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQfn2vi19poZpK8THi_uY9_k-16DGNiikxbMA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (834,'collar con perla única',' accesorio',12,55,'https://i.ebayimg.com/images/g/PlYAAeSw7GxpoGI6/s-l1200.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (846,'collar con cristal brillante',' accesorio',13,60,'https://i.ebayimg.com/images/g/9bQAAOSwz~NkIlAG/s-l1200.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (849,'aretes con perla colgante',' accesorio',7,90,'https://siman.vtexassets.com/arquivos/ids/7802476/105051292-2.jpg?v=639064461872900000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (853,'aretes de moda pequeños',' accesorio',6,110,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS-8RtMnh8utx-74wGBCzI0A9twG3S70XupCw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (858,'collar doble con dije',' accesorio',13,65,'https://siman.vtexassets.com/arquivos/ids/7579798-800-450?v=638997104594670000&width=800&height=450&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (862,'collar con piedra verde',' accesorio',12,60,'https://m.media-amazon.com/images/I/7183Sr2WWhL._AC_UY1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (876,'anillo clásico plateado',' accesorio',9,90,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ5Q-EXRcH-n4_tHgFITl71L0TnBCPPblqfBQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (880,'corrector líquido',' maquillaje facial',7,90,'https://siman.vtexassets.com/arquivos/ids/6028880-800-450?v=638592533250230000&width=800&height=450&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (884,'contorno en crema',' maquillaje facial',9,70,'https://menowgt.com/wp-content/uploads/2021/05/63583c0139d61918940988e5-welling-otwoo-4-color-face-shading.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (889,'pestañas postizas',' maquillaje ojos',4,140,'https://img.nihaojewelry.com/fit-in/0x0/filters:quality(80)/filters:format(webp)/product/2025/9/3/1963219730022141952/Pesta-as-Postizas-Mejores-Ventas-Espesas-Y-Enrolladas-Para-Ampliar-Los-Ojos-Fibra-Sint-tica-Suave-Comodidad-Maquillaje-Puro-Color-En-Paquete-Por-Mayor.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (707,'tabla para picar',' cocina',4,85,'https://hogaruniversal.vtexassets.com/arquivos/ids/163771/I47640-TABLA-PICAR-MEDIANA---01.jpg?v=637625846262500000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (711,'microondas compacto',' electrodoméstico',75,15,'https://img.pacifiko.com/PROD/resize/1/1000x1000/NTU1YjM2OT.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (714,'perchero metálico',' organización',12,40,'https://media.adeo.com/mkp/8edd64747e9316282fecb49d21a29712/media.jpg?width=650&height=650&format=jpg&quality=80&fit=bounds');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (717,'canasta de ropa',' lavandería',7,55,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRYF8RFoWv0zYtWR_p3GAW5G_gUN0b3n3MXzQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (721,'porta papel higiénico',' baño',3,90,'https://walmartgt.vtexassets.com/arquivos/ids/974064/porta-papel-haus-para-bano-blanco-6903669410811.jpg?v=639096358318230000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (731,'termos de acero inoxidable',' cocina',12,35,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRE7drMOsN0io5uDSP5OsItvNhT6VM7i6Q8Rg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (734,'rallador de cocina',' utensilio',3,90,'https://walmartgt.vtexassets.com/arquivos/ids/465485/Rallador-George-Home-4-Lados-Unidad-1-21575.jpg?v=638419033228270000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (739,'guantes para horno',' cocina',4,60,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS57ADg3aOEVUbc7zQPOn7woWGtyUaWbN0u-g&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (743,'dispensador de cereal',' cocina',12,30,'https://cemacogtb2b.vtexassets.com/arquivos/ids/2602747/1156144_20.jpg?v=638798844467570000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (747,'extractor de jugos',' electrodoméstico',35,20,'https://backoffice.max.com.gt/media/catalog/product/J/C/JC151_1.jpg?optimize=high&fit=bounds&height=&width=');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (758,'organizador de zapatos',' almacenamiento',13,30,'https://m.media-amazon.com/images/I/71L2txD5IYL._AC_UF350,350_QL50_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (53,'Pan francés','Pan francés crujiente y esponjoso, típico del desayuno o merienda. Ideal con café o atol.',12,250,'https://walmartgt.vtexassets.com/arquivos/ids/844733/69778_01.jpg?v=638877625726600000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (90,'camisa hombre','camisa hombre',80,6,'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (93,'botas mujer','botas mujer',307,20,'https://caterpillargt.com/cdn/shop/files/30082643-1_aafa36a5-01ef-4e14-8898-4c0f1510ab7a_1024x1024.jpg?v=1762532641');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (99,'pelota de futbol','pelota de futbol',308,20,'https://juguetestoday.com/wp-content/uploads/2025/05/8001011078523.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (103,'camisa verde','camisa verde',134,5,'https://m.media-amazon.com/images/I/41utbXZ+mWL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (106,'gorra mujer ','gorra mujer ',60,16,'https://www.sportline.com.gt/media/catalog/product/1/3/1376705-697_slf_sl.jpg?optimize=medium&bg-color=255,255,255&fit=bounds&height=&width=&canvas=:');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (67,'Gaseosa Salvavidas','Gaseosa Salvavidas, soda de color rojo y sabor a frutas. Refrescante y muy tradicional.',11,380,'https://salvavidasenlinea.com.gt/wp-content/uploads/2024/08/Surtido-Carnaval2-1-600x600.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (71,'Canasta de mercado','Canasta de mimbre o carrizo tejido, resistente para llevar compras al mercado. Ecológica y bonita.',75,59,'https://thumbs.dreamstime.com/b/chicas-en-una-canasta-vendida-un-mercado-de-comida-guatemala-m%C3%BAltiples-pollitos-que-se-venden-local-170764626.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (80,'pelota de basquet','pelota de basquet',312,14,'https://contents.mediadecathlon.com/p3035904/k$2c3a6cde8bc2c6248ed8e219107a3e61/balon-de-baloncesto.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (24,'Jarro de barro','Jarro de barro cocido a mano, ideal para servir atoles o chocolate caliente. Conserva el sabor tradicional.',45,90,'https://d39d5keehoigyv.cloudfront.net/images/upload/14802/card/6541c8ef952946.70345239.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (190,'Le Beau by Jean Paul Gaultier - Eau de Parfum','Oriental Woody Elegance: La fragancia muestra un carácter amaderado oriental, mezclando notas cálidas y cautivadoras como vainilla, ámbar y madera de coco',633,12,'https://fimgs.net/mdimg/perfume-thumbs/dark-375x500.72158.avif');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (196,'luces navidenas led multicolor','luces navidenas led multicolor',383,19,'https://img.pacifiko.com/PROD/resize/1/500x500/Yjk5OTBhYz_690.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (209,'papel regalo navidad disenos surtidos','papel regalo navidad disenos surtidos',1482,6,'https://http2.mlstatic.com/D_NQ_NP_768921-MCO100275828629_122025-O.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (213,'adornos arbol navidad madera','adornos arbol navidad madera',1184,7,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR7ro40DpBcpxkjbCJZ_qKDFd0qDvECwHTT2Q&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (217,'adornos navidad estilo vintage','adornos navidad estilo vintage',971,13,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRnNhZjvJYai-mEBxKIvdx-vRblLROf07UBpg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (221,'confeti metalico colores surtidos','confeti metalico colores surtidos',540,13,'https://cdnx.jumpseller.com/mr-party-mr-dog/image/46904796/resize/1000/1000?1741569508');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (236,'Vestido floral corto mujer','Vestido floral corto mujer',1442,6,'https://m.media-amazon.com/images/I/71q-Ix5OGaL._AC_UY1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (239,'Chaqueta de cuero mujer','Chaqueta de cuero mujer',1093,7,'https://cuerosvelezgt.vtexassets.com/arquivos/ids/363473/1037745-00-01-Chaqueta-de-cuero.jpg?v=638693711269530000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (245,'Pantalón jean clásico hombre','Pantalón jean clásico hombre',161,4,'https://www.patprimo.com/dw/image/v2/BHFM_PRD/on/demandware.static/-/Sites-storefront_catalog_pat/default/dw28b5b2e6/images/hi-res/modelo/Jeans-Hombre-44160369-539_2.jpg?sw=600&sh=720');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (256,'Pijama infantil niña','Pijama infantil niña',188,16,'https://img.kwcdn.com/product/fancy/48a5bbec-b375-4a44-b4f8-1b56088edd50.jpg?imageMogr2/auto-orient%7CimageView2/2/w/800/q/70/format/webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (260,'gorros niña','gorros niña',1421,11,'https://i5.walmartimages.com/asr/044fc9c7-1028-4335-bfd6-f16c27f709c6.c57a724e3874951a6966aeb9e893f820.jpeg?odnHeight=612&odnWidth=612&odnBg=FFFFFF');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (265,'Pijama infantil niño','Pijama infantil niño',657,4,'https://i5.walmartimages.com/asr/8236b2c3-fe10-49a7-bd12-12ac7278d309.c6ad8795cb5a07627c080733ed69e4d7.jpeg?odnHeight=612&odnWidth=612&odnBg=FFFFFF');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (269,'Zapatos casuales niño','Zapatos casuales niño',713,7,'https://siman.vtexassets.com/arquivos/ids/7227864/104981733-1-IA.jpg?v=638920175563430000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (283,'Rastreador GPS para mascotas','Rastreador GPS para mascotas',1294,9,'https://i5.walmartimages.com/asr/b756fc89-a1f9-4ea7-8ea0-5747a6ff0c34.6b2456c06ef8dd25c9dc2d02087d8543.jpeg?odnHeight=612&odnWidth=612&odnBg=FFFFFF');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (287,'Puerta inteligente para mascotas','Puerta inteligente para mascotas',1526,12,'https://bluesphera.com/wp-content/uploads/2025/06/Tecnologia-para-mascotas.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (292,'Carro a control remoto recargable','Carro a control remoto recargable',1493,8,'https://m.media-amazon.com/images/I/71SSU5NK1aL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (296,'Tablet educativa infantil','Tablet educativa infantil',519,19,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ_USLIM13BTSk1uUbYGCI7N-EP27ixImr6dQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (116,'traje tipico completo','traje tipico completo',98,6,'https://www.nantlisfashion.com/cdn/shop/products/TM-74221TrajedeinditohombrejuandiegobordadovirgendeguadalupeNantlisTradiciondeMexico_0dc93237-ba30-497a-b721-ade6790cc7e0.jpg?v=1656627737&width=1445');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (124,'servilletas bordadas a mano','servilletas bordadas a mano',220,18,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRqm2aHBgoEpkhofyJWUEBSq7Epl70vCL4CMQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (128,'anillo de jade verde','anillo de jade verde',204,11,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTEDxtW6qnxpD-Le5iyOlxYUWXd94DAaiGFIg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (132,'dulce de panela guatemalteco','dulce de panela guatemalteco',348,15,'https://misraicesproductoslatinos.com/cdn/shop/files/Screenshot_20231031_110949_Chrome.jpg?v=1698750675');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (144,'disfraz halloween fantasma clasico','disfraz halloween fantasma clasico',201,16,'https://i.pinimg.com/originals/1b/e5/a2/1be5a27d7cce6f3ad03049e0e029f25b.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (148,'disfraz halloween payaso terrorifico','disfraz halloween payaso terrorifico',284,20,'https://m.media-amazon.com/images/I/618DlguJoYL._AC_UY1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (151,'disfraz halloween superheroe nino','disfraz halloween superheroe nino',263,16,'https://images.halloweencostumes.com.mx/products/8469/1-2/disfraz-de-batman-para-bebe.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (157,'disfraz halloween astronauta nino','disfraz halloween astronauta nino',380,4,'https://images.halloweencostumes.com.mx/products/5750/1-1/disfraz-de-astronauta-para-ninos.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (174,'Armani Beauty - Stronger With You Intensely','Perfume ideal para ocasiones especiales. 200ml',1310,9,'https://img.pacifiko.com/PROD/resize/1/1000x1000/MTA1ZWE1NT.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (388,'Pin decorativo','Pin decorativo',142,4,'https://m.media-amazon.com/images/I/81iBSgO++ZL._AC_UY1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (390,'Soporte para celular de mesa','Soporte para celular de mesa',1303,19,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSPE2ez05mmFb_kBbdt5fP0F0M0o3uiLbg8XA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (395,'Funda para audífonos','Funda para audífonos',398,20,'https://plazavea.vteximg.com.br/arquivos/ids/28988397-418-418/imageUrl_7.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (399,'Cuerda para saltar','Cuerda para saltar',1327,14,'https://d2j6dbq0eux0bg.cloudfront.net/images/13467108/products/246585352/3675008254.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (402,'Esterilla de yoga','Esterilla de yoga',224,10,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRriJ95aTUdYQQtzpaGddFpXVveJarDdcf98Q&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (418,'Barra para dominadas','Barra para dominadas',1050,17,'https://sears.com.gt/wp-content/uploads/imgSears/237591-2.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (422,'ramo de flores rosas','ramo de flores rosas',1018,17,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRHYI0xW42cJuRm3H_LsnR28UQw5opH2E6ffA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (424,'bolso elegante para dama','bolso elegante para dama',716,12,'https://http2.mlstatic.com/D_NQ_NP_654870-MLC104386541741_012026-O-bolso-de-gran-capacidad-bolso-de-madre-para-mujer-elegante.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (429,'cojin personalizado mama','cojin personalizado mama',1600,16,'https://i.etsystatic.com/6648559/r/il/0112bd/4698296511/il_570xN.4698296511_nxvd.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (446,'zapatos elegantes hombre','zapatos elegantes hombre',1150,15,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTRH2UFympU9Vzt-q9z33GzQ60SGPW8DzTzhg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (450,'mochila ejecutiva hombre','mochila ejecutiva hombre',202,5,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTZNbFYB2RbYSdLDh7MbTABwVfr9cIlrxoJNg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (454,'herramienta electrica taladro','herramienta electrica taladro',1276,20,'https://gt.epaenlinea.com/media/catalog/product/cache/7ef93ababdbb898b8ca22b335822a42b/4/6/46d13ea6-ce81-4957-abd7-fb74b52ff448.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (460,'carro a control remoto','carro a control remoto',550,15,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRN06F9YTZhsmC-Czk63siKJ0XcHJUzQJYyRQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2030,'Rolex Cellini Moonphase Women','Rolex Cellini Moonphase es un reloj para mujer elegante y funcional, perfecto para complementar distintos estilos con un toque sofisticado.',150000,8,'https://cdn.dummyjson.com/product-images/womens-watches/rolex-cellini-moonphase/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2031,'Rolex Datejust para Mujer','Rolex Datejust para Mujer es un reloj para mujer elegante y funcional, perfecto para complementar distintos estilos con un toque sofisticado.',135000,6,'https://cdn.dummyjson.com/product-images/womens-watches/rolex-datejust-women/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2032,'Reloj Dorado para Mujer','Reloj Dorado para Mujer es un reloj para mujer elegante y funcional, perfecto para complementar distintos estilos con un toque sofisticado.',200000,8,'https://cdn.dummyjson.com/product-images/womens-watches/watch-gold-for-women/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2033,'Reloj de Pulsera para Mujer','Reloj de Pulsera para Mujer es un reloj para mujer elegante y funcional, perfecto para complementar distintos estilos con un toque sofisticado.',150,5,'https://cdn.dummyjson.com/product-images/womens-watches/women''s-wrist-watch/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2034,'Patek Philippe Nautilus 7010/1r-012 - Reloj para mujer','Reloj para mujer Patek Philippe Nautilus Caja de oro rosa de 18 quilates de 32 mm con 46 diamantes (~ 0,73 ct.), esfera dorada con marcadores de hora luminiscentes de oro, calibre E23-250 S C movimiento de cuarzo con fecha y segundos de barrido, pulsera de oro rosa de 18 quilates',325000,3,'https://m.media-amazon.com/images/I/61DW5WNhBgL._AC_SX679_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (471,'lonchera infantil','lonchera infantil',1316,17,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSqjysr8eN-69Wro_7rMTFSdw-YtX8qvgFmWQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (474,'pista de carros juguete','pista de carros juguete',1166,4,'https://m.media-amazon.com/images/I/715RsDvioHL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (478,'carpa infantil juego','carpa infantil juego',1346,4,'https://www.ecodukatoys.com/1980-tm_thickbox_default/arpa-para-ninos-de-hape.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (482,'incienso aromatico altar','incienso aromatico altar',262,15,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSBS-3mrAZwrUPdj6XovZ6HmvJbN5sjZMilOg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (486,'maquillaje catrina profesional','maquillaje catrina profesional',982,4,'https://www.dondisfraz.com/cdn/shop/products/kit-de-maquillaje-de-catrina-eco_2-986295.jpg?v=1691657356');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (310,'Llave de tubo','Llave de tubo',197,16,'https://solarsa.com.gt/wp-content/uploads/2021/05/llave-para-tubo.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (313,'Amoladora angular','Amoladora angular',766,19,'https://cdn.prod.website-files.com/659ec4c46416185b06fdf3e8/659ec4c46416185b06fdf8fd_AG-115-D_ProductImage.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (318,'Soplete de gas','Soplete de gas',331,16,'https://ferreteriavidri.com/images/items/large/56509.jpg?v=6854');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (322,'Pistola de pintura','Pistola de pintura',1447,17,'https://ferreteriavidri.com/images/items/large/412288.jpg?v=6854');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (333,'Maní salado','Maní salado',780,10,'https://walmartgt.vtexassets.com/arquivos/ids/773741/33409_03.jpg?v=638766273716170000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (336,'Pretzels','Pretzels',1597,4,'https://walmartgt.vtexassets.com/arquivos/ids/477183/Snacks-Snyders-Mini-Pretzels-255-2gr-1-7361.jpg?v=638423244908830000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (342,'Regadera','Regadera',824,16,'https://m.media-amazon.com/images/I/61HqTm2dE1L.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (345,'Maceta de barro','Maceta de barro',1508,17,'https://cemacogt.vtexassets.com/arquivos/ids/585577-800-800?v=638439134578570000&width=800&height=800&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (349,'Azadón','Azadón',1231,20,'https://ferreteriavidri.com/images/items/large/169542.jpg?v=6853');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (365,'Pista de autos','Pista de autos',1325,20,'https://m.media-amazon.com/images/I/81HnQ+CsaSL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (368,'Juego de memoria','Juego de memoria',501,11,'https://m.media-amazon.com/images/I/71XDR60VJJL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (371,'Patines en línea','Patines en línea',323,16,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSHxwZgjS3YEyMlqZ-R7C0CM0429Fnf42hQUw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (375,'Tienda de campaña infantil','Tienda de campaña infantil',1484,18,'https://images-na.ssl-images-amazon.com/images/I/71b4g+Q45LL._AC_UL375_SR375.375_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (378,'Set de construcción magnético','Set de construcción magnético',487,6,'https://m.media-amazon.com/images/I/81lnXTGXv+L._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (578,'hamaca colgante','hamaca colgante',1251,14,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ-hqOnzmvOvIK6LmbSQOLDZFSUGc-GXWrBqQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (581,'cable USB tipo C',' cable resistente para carga y datos',10,120,'https://ishop.gt/cdn/shop/files/MU2G3.jpg?v=1721756068');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (584,'bocina portátil',' altavoz bluetooth con buen sonido',36,50,'https://click.gt/cdn/shop/files/929139.jpg?v=1728427169');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (587,'memoria USB 32GB',' dispositivo de almacenamiento portátil',9,150,'https://cdn.kemik.gt/2017/04/kingston-datatraveler-50-32gb-usb-3-1-2_1-526x526.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (591,'cámara web',' cámara HD para videollamadas',28,70,'https://picacia.gt/cdn/shop/files/pag-BOY-CAM-CM6A-8.png?v=1744650068');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (605,'smartwatch deportivo resistente',' reloj inteligente resistente al agua',70,30,'https://garminguatemala.com/wp-content/uploads/2026/01/cf-xl-5-1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (607,'bocina inteligente',' altavoz con asistente de voz',85,20,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSxMjPwKaA-OFbiwRka5RHRZcUYQbp_zG6kuQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (611,'enchufe inteligente',' control remoto de energía',20,70,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQN49HWNxe8GBQqbMyA2Dz38mjvEvGxwN72OQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (614,'mini proyector',' proyector portátil HD',120,15,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRkKSiA20X1h7S3fc-PsZLTMhPZ6nWyfMIXXQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (629,'pañales desechables talla RN',' higiene del bebé',13,100,'https://i.ebayimg.com/images/g/oIAAAeSw6Ydp5r~j/s-l1200.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (631,'toallitas húmedas hipoalergénicas',' limpieza suave',6,200,'https://d31f1ehqijlcua.cloudfront.net/n/c/d/f/d/cdfd280978cd83b7fb0ad95b70987742217e7547_BabyWipes_777768_04.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (636,'aceite corporal para bebé',' hidratación',6,75,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQzumOszpNpGo-uF_FiiDNwW_is7UdyqbMh3w&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (640,'esterilizador de biberones',' higiene',18,40,'https://cemacogt.vtexassets.com/arquivos/ids/2925045/1149737_5.jpg?v=638774136416600000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (653,'móvil musical para cuna',' entretenimiento',15,40,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSmE3swJzctSH6jFnlieLBBgu_5Wf_mup7lqQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (658,'peluche suave bebé',' juguete',8,90,'https://cdn.kemik.gt/2023/07/713rOw5qQYL._SL1500_.-522x500.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (661,'coche para bebé',' transporte',65,15,'https://siman.vtexassets.com/arquivos/ids/7811870-800-auto?v=639066019109200000&width=800&height=auto&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (665,'aspirador nasal bebé',' salud',5,100,'https://m.media-amazon.com/images/I/61SkNCkJ1-L._AC_UF350,350_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (669,'peine para bebé',' higiene',2,150,'https://walmartgt.vtexassets.com/arquivos/ids/373186/Set-De-Peines-Para-Bebe-1-37877.jpg?v=638221704594100000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (682,'recogedor con mango',' limpieza',4,90,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT5NW4F7oJE0Y0YNPDOQ2Kz-FxVDKxtV25w-A&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (686,'esponja multiuso',' limpieza',1,180,'https://walmartgt.vtexassets.com/arquivos/ids/971412/limpiador-haus-de-cocina-2-piezas-0755329012110.jpg?v=639093702638970000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (690,'ambientador en spray',' fragancia',3,130,'https://walmartgt.vtexassets.com/arquivos/ids/730583-800-450?v=638718933709500000&width=800&height=450&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (693,'extensión eléctrica',' electricidad',6,70,'https://gt.epaenlinea.com/media/catalog/product/cache/200d1c1e4e9e1e0b76530de77567e779/c/b/cb45b803-008d-4cff-98c9-cd6ee013a32d.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (499,'ramo de rosas rojas','ramo de rosas rojas',1362,13,'https://m.media-amazon.com/images/I/71ZbMRfaDhL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (502,'chocolates finos','chocolates finos',1598,16,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRFPSL_htmbbdWYx-dlX2PqW-Be8wgHbl_8eg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (507,'perfume romantico mujer','perfume romantico mujer',685,8,'https://m.media-amazon.com/images/I/7161kmixRsL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (510,'velas aromaticas romanticas','velas aromaticas romanticas',1274,16,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQLY6YpvuhZfAcaOJbj6MRrhNTg64jgVlDUig&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (513,'anillo promesa pareja','anillo promesa pareja',791,16,'https://thumbs.dreamstime.com/b/el-d%C3%ADa-de-tarjetas-del-san-valent%C3%ADn-me-casa-caja-anillo-compromiso-la-boda-con-regalo-rosa-rojo-107283453.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (527,'accesorios fiesta carnaval','accesorios fiesta carnaval',188,12,'https://thumbs.dreamstime.com/b/accesorios-de-carnaval-dispuestos-en-una-composici%C3%B3n-din%C3%A1mica-y-colorida-aislados-sobre-fondo-blanco-426675990.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (532,'matracas tradicionales','matracas tradicionales',1177,8,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQbLbrxHPY8PhAW4kIem888gFLoAcgXQxEZ0A&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (536,'marmiba decorativa guatemala','marmiba decorativa guatemala',1372,20,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSKyqptGNFjgVXGMrIim7ah-_dHP1sfB9itXw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (540,'incienso religioso','incienso religioso',369,5,'https://image.jimcdn.com/app/cms/image/transf/none/path/sddf145edd5b05541/image/i988ae11e4e0644fd/version/1677094219/image.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1347,'cinturón powerlifting',' fuerza',25,40,'https://img.pacifiko.com/PROD/resize/1/500x500/NWYyMzUxZG.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1350,'toalla deportiva',' accesorios',7,110,'https://i0.wp.com/novoplast.gt/wp-content/uploads/2023/09/toalla-sporty-promocionales-novoplast-guatemala7.jpg?fit=700%2C700&ssl=1');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1355,'rueda masaje pies',' recuperación',12,60,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTGCTYtIGuvMnI-g3Fh9uxRQobjgsJjX48H3Q&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1357,'electroestimulador',' tecnología',40,30,'https://i5.walmartimages.com/asr/ab4191c1-7e45-4d94-9516-7996672c6453.7a267bca7d236431979c2a93f2d7c72d.jpeg?odnHeight=612&odnWidth=612&odnBg=FFFFFF');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1368,'plataforma salto pliométrico',' entrenamiento',50,15,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSQBNPL05NLRQSyyVzGZ_Q3v8EDjXGLtUG5fQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1373,'guantes entrenamiento pesado',' accesorios',14,70,'https://m.media-amazon.com/images/I/71htuHDJ9xL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1377,'kit fitness premium',' set',200,10,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSvj-epc7x234tlKDzPiOWJIFz7Nvf82f08mA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1380,'libros sensoriales',' libros diseñados para estimular los sentidos',150,10,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTF8BUOhcBvyxZGEdjaGN_1VE9lAT4LrLi3tg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1384,'libros ilustrados adultos',' libros con ilustraciones complejas',240,7,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRqQvisU4-SKfYLrgBkn0eyU6j-bj9d6cglEA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1610,'armónica cromática 16 agujeros',' jazz y clásico',45,15,'https://www.leccionesdearmonica.com/wp-content/uploads/2011/04/Hohner-64-Chromonica.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1615,'oboe estudiantil',' lengüeta doble',350,4,'https://m.media-amazon.com/images/I/61YtkVCibRL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1618,'guitarra requinto',' guitarra pequeña de cuerdas metálicas',130,10,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS_f0zc4C4zwI2Lg9OA-xuxloVO5G5Xo9InXA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1623,'campana de viento eólica',' decoración musical',15,30,'https://image.made-in-china.com/2f0j00wZdcftMHLikW/Wood-Musical-Wind-Chimes-Elements-Wind-Chime-Handmade-Musical-Instrument-Yoga-Meditation-Ornament-Wind-Chimes.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1640,'pedal de loop',' grabación en vivo',60,18,'https://m.media-amazon.com/images/I/61Yldqg8X5L.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1644,'pedal de compresor',' nivelador de señal',42,20,'https://www.casainstrumental.com/wp-content/uploads/2022/09/RC-500-3.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1647,'pedal de flanger',' sonido jet',38,20,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRwkUcxFuMMq4rKUNK56P6I9N9gn5LieXl0Cg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1651,'pedal de ecualizador',' control de frecuencias',45,20,'https://store.redmusiccorp.com.gt/web/image/product.template/25395/image_1920?unique=2db2745');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1655,'pedal de harmonizer',' armonías automáticas',65,15,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ6HDMSotqHtJ3Kj64tQj-W8bwQMSpQoY0aOg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (762,'librero de madera',' muebles',45,15,'https://d39d5keehoigyv.cloudfront.net/images/upload/3441/card/642489e24193b2.80929752.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (766,'hamaca tradicional',' descanso',20,25,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQKtpiZSWe14KB2OXDfVwo6mTtLpU3OmWFyKQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (770,'trampa para insectos',' hogar',6,65,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQw8tZ4P9utOJxwK996effwQc_LSzMYAdh9ug&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (773,'cepillo para ropa',' limpieza',3,110,'https://walmartgt.vtexassets.com/arquivos/ids/854525/31719_01.jpg?v=638889732847970000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (776,'blanqueador líquido',' limpieza',4,85,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT6P12rDKEV92CLvyZoe-Rs2HKMFjwFAp-bng&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (981,'cuaderno rayado',' útiles escolares',4,145,'https://platino.com.gt/image/cache/catalog/product/694cee30dffe9_11523_1-320x320.jpg.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (985,'bolígrafo negro',' escritura',1,240,'https://platino.com.gt/image/cache/catalog/product/694cf7464f567_20285-1000x1000.jpg.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (987,'marcador permanente',' útiles',2,180,'https://www.officedepot.com.gt/medias/26842.jpg-1200ftw?context=bWFzdGVyfHJvb3R8MTU0NzU0fGltYWdlL2pwZWd8YURKbUwyZzRaaTh4TURBd09UY3dPVFkwTVRjMU9DNXFjR2N8NjRhNzdhY2U3NGVjNDg4MmZlODMyMmFiZTY1M2E1ZThlZmQ4YTg5OWE4MzJmMDA1MjdmZmQxZDhlYzRiZWNmOA');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (993,'transportador',' geometría',2,150,'https://www.officedepot.com.gt/medias/2882.jpg-1200ftw?context=bWFzdGVyfHJvb3R8MzUzMTc5fGltYWdlL2pwZWd8YUdKbUwyaGpNUzh4TURBeU1UVTNORGMzTURjeE9DNXFjR2N8ZGU5NjJjYTg1YTY0YzBmMTdmMDAwOTkyN2M1ODZjNjlmMGNhNzZlZTg1YmYwOTQ3YzEyYzBiZjgwZGJhNWY2Yw');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1002,'hojas de colores pack',' papel',6,90,'https://www.officedepot.com.gt/medias/37458.jpg-1200ftw?context=bWFzdGVyfHJvb3R8NTIxMjE3fGltYWdlL2pwZWd8YURkaUwyZ3dOUzg1T1RRek9Ua3hORGcwTkRRMkxtcHdad3w4MjAxOGM3NjY3ODE1Nzc5MTYwZjI1M2M5YjlmM2FlMThhOGJiM2RlNmViOWIxMzlmY2Q2ZGIxYmVhOGYwMGMz');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1010,'corrector en cinta',' escritura',2,140,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTmKx_BGeiBj5BCOoYrf7VC117rNAM9HsgUaA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1014,'pinceles pack',' pintura',4,100,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSaupAvxpkealJevwtg_v8f5ST-Q_bN_S_4ng&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1017,'cuaderno de dibujo',' arte',5,90,'https://ofixmx.vtexassets.com/arquivos/ids/191703/CUADERNO-AGUILUCHO-229X319-50H-BLANCO-ESTRELLA.jpg?v=638532526241000000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1032,'minas para lápiz mecánico',' escritura',2,200,'https://platino.com.gt/image/cache/catalog/product/694cf8f0ac413_50713-1000x1000.jpg.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1035,'resaltadores pastel pack',' útiles',4,130,'https://walmartgt.vtexassets.com/arquivos/ids/926155/resaltadores-pen-gear-colores-pastel-6-pzas-6939540590778.jpg?v=639016994703500000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1040,'transportador 360 grados',' geometría',2,110,'https://m.media-amazon.com/images/I/512BZXQ5dVL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1044,'estuche rígido',' accesorios',7,80,'https://moonstone-gt.com/cdn/shop/products/Screenshot_20230103_095921.jpg?v=1735931840');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1046,'carpeta con cierre',' organización',5,120,'https://www.officedepot.com.gt/medias/40683.jpg-1200ftw?context=bWFzdGVyfHJvb3R8MjgxMzU1fGltYWdlL2pwZWd8YURVekwyZzJNUzh4TVRJME56QTNPRGcyTmprM05DODBNRFk0TXk1cWNHZGZNVEl3TUdaMGR3fDQwYTMyYWE1YTM1NWM2NTA1ZmI5N2ZkZTU2ZWU0YWRjYTMxZWYzMzNhZGZmZWUyMTQ5NWFmNzVlYWMxMTVhYTM');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1057,'corrector tipo pluma',' escritura',3,130,'https://platino.com.gt/image/cache/catalog/product/694cf8771b0de_50256-1000x1000.jpg.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1061,'acuarelas profesionales',' pintura',7,70,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQuP-rUO8IfQbdK4mtBUGGjER0qNUw9VnrNZg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1065,'cuaderno ecológico',' útiles escolares',5,90,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSbjMlRIfRp_JvdEjn2mFLeP7oZ2kqGfQkOOA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1070,'etiquetas escolares pack',' organización',3,140,'https://platino.com.gt/image/cache/catalog/product/694cf074c1c84_14105-3-1000x1000.jpg.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1075,'mochila juvenil',' accesorios',22,45,'https://walmartgt.vtexassets.com/arquivos/ids/958837/mochila-ozark-trail-compatible-con-hidratacion-surtido-0844093004510.jpg?v=639068733746300000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1084,'mini nevera USB',' tecnología',20,40,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRWqiY7fIKnC81WWtFuawrPIsDfpBzWackuMw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1087,'mesa plegable playa',' camping',22,30,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR-4IlBkt3o9l2-viMGj2QldGQJh3ya8ohSxA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1091,'botella plegable silicona',' hidratación',8,90,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRKfPXlkhMNUW0ZdSO5wjBXedunaNWXOze0RQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1095,'parrilla portátil plegable',' camping',40,15,'https://image.made-in-china.com/202f0j00OkdVlfTsbGUb/Lightweight-Barbecue-Grill-Portable-Picnic-Stove-Camping-Travel-Outdoor-Wyz16083.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1100,'sombrero tipo safari',' protección solar',13,65,'https://m.media-amazon.com/images/I/61OBvdb-xlL._AC_UY350_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (899,'esponja de maquillaje',' herramientas',3,180,'https://walmartgt.vtexassets.com/arquivos/ids/828552-800-450?v=638854365759330000&width=800&height=450&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (904,'agua micelar',' cuidado facial',6,110,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQf30iWr-XMGhqXq8ErczKI8uhHBE6Txxm-Dg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (908,'mascarilla facial',' cuidado facial',5,130,'https://img.pacifiko.com/PROD/resize/1/1000x1000/YzUxOGJkZj_6.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (911,'corrector en barra',' maquillaje facial',7,80,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSXBf8GKBjdP-hwHnLbOsTFSnHJzSHquvqwjA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (915,'sombras líquidas',' maquillaje ojos',7,85,'https://m.media-amazon.com/images/I/71SoYb+5w3L._AC_UF1000,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (928,'estuche de maquillaje',' accesorios',10,80,'https://www.dressygt.com/cdn/shop/files/Disenosintitulo-2026-04-23T133642.255.png?crop=center&height=800&v=1776973024&width=800');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (933,'iluminador en barra',' maquillaje facial',7,80,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR7nUTWog9TCtAn5sYv9g8rp_oHU11nUYJRPQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (937,'lápiz blanco para ojos',' maquillaje ojos',4,110,'https://http2.mlstatic.com/D_NQ_NP_619841-MLM53836086560_022023-O.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (940,'adhesivo transparente pestañas',' maquillaje ojos',4,125,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR6WtGsDec9bcX-gWusWXQpE1SL9GSmeGtHPg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (944,'labial hidratante',' maquillaje labios',5,140,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS1nDYwGceegbqqmhCa_J8tc4MUNWkcvykN7Q&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (957,'scrub facial',' cuidado facial',7,85,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRz6lNWm5LZgqCyTOFdi-HvA4072z9BkW-eGQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (961,'corrector iluminador',' maquillaje facial',8,75,'https://m.media-amazon.com/images/I/610XdmqjD7L._AC_UF1000,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (964,'kit contorno profesional',' maquillaje facial',14,50,'https://m.media-amazon.com/images/S/aplus-media-library-service-media/3a83315f-4157-4aca-abd0-77447ceb2755.__CR0,0,970,600_PT0_SX970_V1___.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (969,'labial metálico',' maquillaje labios',6,120,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR3gk87mOhulK9GHUOK_FgKwkGAaE9V-BSbQQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1195,'funda para asiento',' protección',22,50,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSPwWFrTX4nVBh6JULnT1MAIyVxA1u3n7eKIw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1200,'difusor aceites auto',' fragancia',6,120,'https://image.made-in-china.com/202f0j00GkvhYgtnYSoz/Scenta-Luxury-Aluminum-Custom-Air-Freshener-Aroma-Diffuser-Fragrance-Essential-Oil-Car-Diffuser-Vent-Clip.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1205,'paños microfibra auto',' limpieza',4,160,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ_-c1F-DMQMbJ6t0Srmq6gT6ipDvuPza41pA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1209,'pistola agua presión',' lavado',12,65,'https://www.dhresource.com/webp/m/0x0/f2/albu/g21/M01/91/55/rBVaq2Ekx4qAWsoqAAHhP-qlhzs081.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1213,'sellador pintura auto',' cuidado',14,60,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQk-ODYu5yuVnIp4Pni35ZU0RW7nbb9EM3B2g&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1225,'tiras LED exteriores',' iluminación',20,55,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQZwPl8LauNoJrl3N9MW0Ah0QbUA0jB-274OQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1229,'espejo retrovisor cámara',' seguridad',45,30,'https://mitecno.gt/image/cache/catalog/1-144/00085/Retrovisor-para-Carro-DVR-camara-trasera-1000x1000.jpg.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1233,'alarma auto inteligente',' seguridad',60,25,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTnvRKRJ0ZRBk5h_R4_GiNg0YnCpIL9y3ZTOQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1237,'llave inteligente universal',' tecnología',35,30,'https://m.media-amazon.com/images/I/71FFcXf7bxL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1241,'batería portátil emergencia',' energía',700,20,'https://mitecno.gt/image/catalog/289-434/00345/jumper-para-carro.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1255,'almohada cervical viaje',' comodidad',9,90,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSNSS5nW2uvhzw2k1yvjt0oG0gZNJTgHLGvqw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1260,'ventilador doble auto',' clima',15,70,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTjf3lD-y2VjNmNSCJPKI5nudKVTbfpJbT_gQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1264,'detector monóxido carbono',' seguridad',22,30,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS5Lfw182cZGHouNuJp-wcyNeRnoKwzlcoZtA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1268,'vinil decorativo auto',' decoración',12,80,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR_vVwL-JLR6XnUmoD3nwXilkvOSJSVybkf9w&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1271,'cámara interior cabina',' seguridad',25,40,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRLmFj9-7xWjYCmI6DKxnCEfzbXEoxmROZ8Lw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1285,'rueda abdominal',' core',13,75,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQM7_-tkLLrrLl84G8MoHQIZ_zfUQ9Z17A8nA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1289,'botella shaker',' suplementos',6,120,'https://m.media-amazon.com/images/I/61mfcBuidzL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1292,'pulsera actividad',' tecnología',20,60,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTm8i9y1BNkKbZ1ZilapuNpZYh-Qr21MOUl2g&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1296,'mini trampolín fitness',' cardio',55,20,'https://img.pacifiko.com/PROD/resize/1/500x500/B07X3S5C3P.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1299,'cuerda batalla',' fuerza',35,25,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTTxxnVlukvUUATZCw17OmVpweQeF1qUIkV7g&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1303,'banco ejercicio plegable',' gym',80,15,'https://img.pacifiko.com/PROD/resize/1/1000x1000/OGQ2NDAzNG_6_904.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1113,'flotador con portavasos',' piscina',12,80,'https://m.media-amazon.com/images/I/91h7py795gL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1117,'mochila snorkel set',' playa',35,25,'https://m.media-amazon.com/images/I/81n1uR3JJHL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1120,'dispensador hielo portátil',' bebidas',70,10,'https://walmartgt.vtexassets.com/arquivos/ids/858001-800-450?v=638899210013370000&width=800&height=450&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1125,'ventilador cuello portátil',' tecnología',15,75,'https://cdn.kemik.gt/2024/09/NECKFANSMARTEC-1200x1200-03.-545x500.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1128,'spray refrescante corporal',' cuidado',6,120,'https://backoffice.max.com.gt/media/catalog/product/9/d/9d12238bb49d0e02.jpg?optimize=high&fit=bounds&height=&width=');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1142,'altavoz resistente agua',' audio',28,40,'https://m.media-amazon.com/images/I/81nmTIlZBmL.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1145,'pulsera supervivencia',' camping',6,100,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTviBFqS0Pnx1BJfrOT8RbQlcHU_pv-obWHHw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1148,'kit primeros auxilios compacto',' seguridad',10,80,'https://m.media-amazon.com/images/I/81h8hKYU8uL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1151,'enfriador eléctrico auto',' auto',55,15,'https://cl-cenco-pim-resizer.ecomm.cencosud.com/unsafe/adaptive-fit-in/3840x0/filters:quality(75)/prd-cl/product-medias/f49f1411-d53b-46c0-999f-b9315c8169b2/MK64QYIX58/MK64QYIX58-1/1713803311890-MK64QYIX58-1-4.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1169,'organizador playa compacto',' accesorios',10,90,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSg2kbsEhXtUYsBFyXF1eFRl9zhwOlXJcRHkQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1173,'gafas buceo profesional',' playa',30,25,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRN8bv4QC0Q8UvWaNESBihWKtZTQCrOZ2aj8A&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1178,'kit verano premium',' set',80,15,'https://http2.mlstatic.com/D_NQ_NP_977667-MLA98543833213_112025-O.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1181,'soporte magnético celular',' accesorios',7,120,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQtX0h7Usrso0a10VH6aSnkNJ6tKXrN3CNmeg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1185,'inflador eléctrico llantas',' emergencia',28,45,'https://www.importacionesabu.com.gt/wp-content/uploads/2025/10/TI4003.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1398,'libros de hábitos III',' libros para mejorar rutinas diarias',170,10,'https://m.media-amazon.com/images/I/61otXumHQ7L._AC_UF350,350_QL50_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1402,' libros inteligencia artificial|conceptos y aplicaciones de IA',' colección tecnología',260,6,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSEuQsDiIHrnNzJFaBlYZownfoy30zM-oPPcA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1406,'libros negociación',' técnicas para negociar mejor',200,7,'https://m.media-amazon.com/images/I/61St3P-EW0L._AC_UF1000,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1410,'libros ciencia curiosa',' datos científicos poco conocidos',220,7,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR93A58_TUYjqTqokJLnURBiqn37_h5eSg2bA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1425,'libro los 7 hábitos de la gente altamente efectiva',' liderazgo',20,35,'https://tienda.sophosenlinea.com/imagenes/9788449/978844933115.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1429,'libro el hombre en busca de sentido',' libro de filosofía',15,50,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR_PGo8YYBe6HsSmHJPNx6KtTWOP10gx2t6ew&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1433,'relajación y descanso estrés',' artículos para reducir estrés',170,11,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTnZWBUCMvHQCR4VAV-dsVG7ifEjYgi_KxfUw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1438,'bienestar mental',' productos para equilibrio emocional',190,10,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQZA1jfiCuZ7oZguekPmo1iAR-Fi3-32teocg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1452,'jengibre en cápsulas',' antiinflamatorio natural',10,80,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT07Sht58XPiZIQysSrKMPjtDZZLmjW3O1Vvg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1456,'sulfato de glucosamina',' articulaciones',16,55,'https://cloudinary.images-iherb.com/image/upload/f_auto,q_auto:eco/ugc/20230328/32dd5eff-9bb6-4841-b7a7-7678918236ae/m.jpeg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1461,'gasa estéril 10x10cm pack 20',' curación de heridas',4,180,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRG4Q1jxl7gHo58ql4FzeZmioFeqzXd0umLrA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1464,'agua oxigenada 500ml',' limpieza de heridas',3,130,'https://walmartgt.vtexassets.com/arquivos/ids/963374/agua-oxigenada-vesa-500-ml-7401128904646.jpg?v=639075810345130000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1476,'suero oral electrolitos',' rehidratación',2,180,'https://img.pacifiko.com/PROD/resize/0/1000x1000/N2RmZWVlOT.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1479,'hielo instantáneo desechable',' lesiones deportivas',3,90,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQPtqoeZz6Eb1ouRcp1m7CMAZ3NIQwq8YCgQQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1483,'jarabe expectorante',' elimina flemas',9,75,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTcqb6F0rENS4sUBY7r8qo1FxSO1ZKd0jgyWA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1487,'crema antibiótica triple',' infecciones menores piel',8,85,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQHHud1kvYLx97Ldr9j99lDdJyOUVq6B3tImw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1491,'potasio 99mg',' electrolitos y energía',9,80,'https://cloudinary.images-iherb.com/image/upload/f_auto,q_auto:eco/images/nrt/nrt01110/r/67.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1503,'estetoscopio básico',' auscultación médica',25,30,'https://casamedica.com.gt/cdn/shop/files/adc-670g-4932483_1024x1024.jpg?v=1774976590');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1507,'lancetas pack 100',' pinchazo digital',8,80,'https://walmartgt.vtexassets.com/arquivos/ids/326937-800-450?v=638052682322700000&width=800&height=450&aspect=true');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1511,'silla de ruedas plegable',' movilidad',120,10,'https://walmartgt.vtexassets.com/arquivos/ids/970372/image-bdec9f07f64a40dda0a6fedd039efc13.jpg?v=639092725472100000');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1516,'tobillera elástica',' estabilidad tobillo',12,55,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTavuSFDLr4zYK-FcZxgq9fpKxozoxz425TUg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1314,'barra paralelas',' calistenia',35,25,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRafQTszeIsVP_loU_UkQ4wIol8J9YotgYftA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1319,'botella térmica',' hidratación',10,90,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQUrYjDTByAnwg9II_fLKx4u6DEr7JV-8Lasw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1323,'conos entrenamiento',' accesorios',12,60,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSsrWWgFDrnP1cYQ6J0r3dEa1NAxOaTDW8tcw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1328,'muñequeras deportivas',' protección',8,100,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSyzK7wNl4j9DhpaarhMCGrnA48fpsfF7JGrw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1332,'plataforma vibratoria',' fitness',120,10,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQNVb9ZC25JZwnXOA0rzEWXK9MfnKWcTigU8w&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1343,'botella ciclismo',' hidratación',7,120,'https://m.media-amazon.com/images/I/71bGWAN76iS._AC_UF350,350_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1672,'soporte de piso para parlante',' estudio',25,25,'https://brasforma.com.br/wp-content/uploads/sites/3/2016/01/PBR0.2_2-1.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1676,'correa de cuero para bajo',' ancha y resistente',22,25,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTe0fSWKWIYbdwc8fMksbIdwFjGjhj14DBdag&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1681,'bolso tote grande para trabajo',' capacidad amplia',30,35,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSfLV7KiZwMdT8s2Sk45dR3xJHN2wDxZGWOyw&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1682,'bandolera casual mujer',' correa ajustable',18,50,' https://cdn.aarp.net/content/dam/aarpe/es/home/entretenimiento/moda-y-estilo/info-2024/elegir-bolso-de-mano-con-estilo/_jcr_content/root/container_main/container_body_main/container_body2/container_body_cf/body_two_cf_one/par0/articlecontentfragme/cfimage.coreimg.50.932.jpeg/content/dam/aarp/entertainment/beauty-and-style/2024/02/1140-choose-a-body-friendly-style-esp.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1689,'morral de tela',' estilo casual',16,50,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSIYPoGL3qnv-ejxAzYZ9Op4okaDAAikHMg6A&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1693,'bolso con estampado floral',' primavera',19,45,' https://i.ebayimg.com/images/g/-6IAAeSwxXhp8KS7/s-l1200.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1696,'neceser cosmético impermeable',' organizador',7,90,' https://m.media-amazon.com/images/I/61oPvXn6kUL._AC_UY900_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1699,'morral tipo capuche',' juvenil',17,50,' https://images-na.ssl-images-amazon.com/images/I/71T6f8kbJJL._AC_UL375_SR375,375_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1702,'bolsa térmica para almuerzo',' comida',9,70,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTrNk966wK78YChbBBszw1rxEimKwYsSbxaNg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1707,'mochila impermeable para camping',' mochila impermeable para camping',40,25,' https://img.pacifiko.com/PROD/resize/1/500x500/M2JkYjBkMj.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1529,'cinta kinesiológica 5m',' soporte deportivo muscular',10,70,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTpl2tzDD4HbBHjydjJzjyLdSQr__rIgpbzoA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1534,'teclado electrónico 61 teclas',' para principiantes',120,12,'https://m.media-amazon.com/images/I/61-KQP2n7yS._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1537,'batería electrónica compacta',' práctica silenciosa',280,8,'https://m.media-amazon.com/images/I/51+frqyS2mL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1541,'saxofón alto estudiantil',' viento madera',380,5,'https://m.media-amazon.com/images/I/512c4zlxP5L._AC_UF350,350_QL50_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1555,'marimba de estudio 2 octavas',' percusión melódica',180,8,'https://images-na.ssl-images-amazon.com/images/I/61nuuVssDyL._AC_UL495_SR435,495_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1559,'sintetizador analógico',' diseño de sonidos',200,8,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSSIJD0k-evd9BlWM-WgHLKd6Pulxh7WXTvew&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1563,'metrónomo digital',' ritmo y tempo',22,35,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQE9tYeJRam1NdPWlsdrjISgk2FzaVWYXr1cA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2101,'Teclado Mecánico RGB','Teclado mecánico con switches Cherry MX Red y retroiluminación RGB personalizable.',450,30,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ8fuwVbuYqwblz8QO0pvdW4DtlEGysCazhcQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1567,'cuerdas para guitarra acústica pack',' 3 juegos',12,50,'https://m.media-amazon.com/images/I/91F5Ogw938L.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1570,'estuche rígido para violín',' transporte seguro',45,20,'https://m.media-amazon.com/images/I/51iRMW0-NpL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1581,'guitarra electroacústica',' conectividad y sonido natural',140,12,'https://m.media-amazon.com/images/I/71xgM3lex3L.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1585,'cavaquinho portugués',' similar al ukelele',65,12,'https://upload.wikimedia.org/wikipedia/commons/4/42/Vea.cavaquinho.png');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1588,'tambor djembe 10 pulgadas',' percusión africana',45,20,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSbRwuTpJsUbbGP8i6FW8Gc4a4PH_mu9rKUoA&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1593,'pandereta con piel',' ritmo tradicional',18,30,'https://m.media-amazon.com/images/I/81OK3denexL._AC_UF894,1000_QL80_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1596,'güiro puertorriqueño',' raspador',10,35,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSStbR7a_cUtE8AZoMv8M0p3PhWgK8UoNVY-w&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1793,'libros viajes extremos',' historias de exploraciones inusuales',210,7,'https://images.prismic.io/wonderbly/cabe1874-8550-415e-85ea-0977e5708a59_YMP_Carousel_01.jpg?auto=compress%2Cformat');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1798,'libros arte digital',' libros sobre diseño y creación digital',240,6,'https://www.ybj-printing.com/wp-content/uploads/2018/05/eq_7.jpg.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1801,'libros storytelling',' libros sobre contar historias',190,8,'https://cdn.shopify.com/s/files/1/1994/4551/files/417-550_CreativeWriting_cover_MG_0535.jpg?v=1733421701');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1806,'libros mindfulness',' libros de atención plena',170,10,'https://images.prismic.io/wonderbly/323f7b19-6d91-4c5c-bd07-bf58b7b4b92d_YMP_Carousel_02.jpg?auto=compress%2Cformat');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1817,'libros astrología I',' interpretación de signos y cartas',190,9,'https://images.prismic.io/wonderbly/ecb1973d-0328-4b63-8d4b-eb988b43ac14_YMP_Carousel_03.jpg?auto=compress%2Cformat');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1822,'vitaminas y minerales I',' apoyo nutricional para el cuerpo',160,12,'https://cloudinary.images-iherb.com/image/upload/f_auto,q_auto:eco/images/ncs/ncs67942/y/8.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1826,'fitness en casa',' accesorios para ejercicio en hogar',200,9,'https://imagenes.elpais.com/resizer/v2/WTUXOAISPJGFZLZ4UFINUWLDV4.jpg?auth=634268450052da98e482571d482da19468ca5c08b1f277997c0f6e06777df520&width=414');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1831,'cuidado facial',' productos para piel del rostro',150,12,'https://kocarebeauty.com/cdn/shop/articles/skin_care_cuidado_facial.jpg?v=1618430206&width=1100');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1840,'Máscara de Pestañas Essence Lash Princess','Máscara de Pestañas Essence Lash Princess es un producto de belleza práctico y de buena calidad, ideal para realzar tu rutina diaria con un acabado atractivo y duradero.',20,2,'https://cdn.dummyjson.com/product-images/beauty/essence-mascara-lash-princess/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1847,'Dior Jadore','Dior Jadore es una fragancia elegante y versátil, pensada para aportar frescura, estilo y un aroma agradable en distintas ocasiones.',1200,5,'https://static.soyfetiche.com/storage/skus/202411070910Djdh.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1866,'Frasco de Miel','Frasco de Miel es un producto alimenticio fresco y práctico, ideal para consumo diario o para preparar diferentes recetas en casa.',35,58,'https://cdn.dummyjson.com/product-images/groceries/honey-jar/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1872,'Mora','Mora es un producto alimenticio fresco y práctico, ideal para consumo diario o para preparar diferentes recetas en casa.',10,1,'https://cdn.dummyjson.com/product-images/groceries/mulberry/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1887,'Espátula de Bambú','Espátula de Bambú es un accesorio de cocina funcional y resistente, útil para preparar, servir u organizar alimentos de forma práctica.',15,8,'https://cdn.dummyjson.com/product-images/kitchen-accessories/bamboo-spatula/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1718,'bolso de hombro con cadenas',' estilo moderno',23,40,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQQA0yWq_nY3WUTOAB6ieDdXGK67xg0_9tZVg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1722,'riñonera ajustable deportiva',' elástica',9,75,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS2fALvlNeQqJeObyGbDnjIEmRG7lisEk9xBg&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1726,'bolso tipo cofre',' rígido',27,35,' https://s.alicdn.com/@sc04/kf/H0c8f573385154530ad0211c07c285c7aY.jpg_300x300.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1729,'bolso de fiesta con manga',' elegante',22,40,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSBr0OPEoRB1QDZH3eEsCIAT14uE--oLJMjXQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1733,'bolso tipo mochila cruzada infantil',' para niñas',12,70,' https://m.media-amazon.com/images/I/61ru7i31XxL._AC_UY1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1745,'morral de cuerda ajustable',' juvenil',8,80,' https://s.alicdn.com/@sc04/kf/Aa5d07b862c304d89bfb8130fd3b19456I/Cotton-Quilted-Shoulder-Tote-Bag-Large-Indian-Luggage-Washable-Weekender-Tote-Bag.jpg_300x300.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1751,'bolso de mano colorido',' verano',15,55,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSeg70KQ0Drxd6sytshUJ7pD6I0AFpAEZc-gQ&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1755,'bolsa para zapatos de viaje',' organizadora',7,85,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQy9qa3YtkCVKkZTOCjkwhhag3v8qTzLxJP3A&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1771,'neceser de viaje con gancho',' colgable',10,65,' https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQl74kAlXnCc4Id1e5SY5H_kWUU-V7HFt_g8w&s');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1774,'cartera de mano con tapa magnética',' práctica',11,70,' https://image.made-in-china.com/202f0j00HfKoVMzChquI/Handbags-2023-Young-Lady-Fashion-Small-Bags-Lady-Popular-Design-Purses.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1779,'neceser de baño impermeable',' viajes',8.5,80,' https://m.media-amazon.com/images/I/71VXYHvDnrL._AC_UY1000_.jpg');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1782,'libros sensoriales grandes',' libros diseñados para estimular los sentidos',150,10,'https://shopsensia.com.au/cdn/shop/files/book3.jpg?crop=center&height=1069&v=1692597470&width=1337');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1961,'iPhone 6','iPhone 6 es un teléfono inteligente con funciones útiles para comunicación, fotografía, entretenimiento y uso diario.',5000,8,'https://cdn.dummyjson.com/product-images/smartphones/iphone-6/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1966,'Oppo K1','Oppo K1 es un teléfono inteligente con funciones útiles para comunicación, fotografía, entretenimiento y uso diario.',1850,7,'https://cdn.dummyjson.com/product-images/smartphones/oppo-k1/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1983,'Casco de Críquet','Casco de Críquet es un accesorio deportivo diseñado para entrenamiento, práctica o juego, ofreciendo utilidad y buen desempeño.',300,4,'https://cdn.dummyjson.com/product-images/sports-accessories/cricket-helmet/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1988,'Palo de Golf Hierro','Palo de Golf Hierro es un accesorio deportivo diseñado para entrenamiento, práctica o juego, ofreciendo utilidad y buen desempeño.',120,42,'https://cdn.dummyjson.com/product-images/sports-accessories/iron-golf/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2001,'Vestido Azul','Vestido Azul es una prenda superior cómoda y con estilo, adecuada para diferentes ocasiones y combinaciones de vestuario.',350,8,'https://cdn.dummyjson.com/product-images/tops/blue-frock/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2006,'300 Touring','300 Touring es un vehículo diseñado para ofrecer comodidad, desempeño y practicidad en distintos tipos de recorridos.',75000,1,'https://cdn.dummyjson.com/product-images/vehicle/300-touring/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2024,'Pantufla Negra y Marrón','Pantufla Negra y Marrón son zapatos para mujer que combinan estilo, comodidad y versatilidad para diferentes ocasiones.',100,5,'https://cdn.dummyjson.com/product-images/womens-shoes/black-&-brown-slipper/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (2029,'IWC Ingenieur Automático de Acero','IWC Ingenieur Automático de Acero es un reloj para mujer elegante y funcional, perfecto para complementar distintos estilos con un toque sofisticado.',450000,3,'https://cdn.dummyjson.com/product-images/womens-watches/iwc-ingenieur-automatic-steel/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1904,'Lonchera','Lonchera es un accesorio de cocina funcional y resistente, útil para preparar, servir u organizar alimentos de forma práctica.',55,1,'https://cdn.dummyjson.com/product-images/kitchen-accessories/lunch-box/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1909,'Pinzas Rojas','Pinzas Rojas es un accesorio de cocina funcional y resistente, útil para preparar, servir u organizar alimentos de forma práctica.',11,18,'https://cdn.dummyjson.com/product-images/kitchen-accessories/red-tongs/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1925,'Camisa de Manga Corta para Hombre','Camisa de Manga Corta para Hombre es una prenda para hombre cómoda y con estilo, adecuada para ocasiones casuales o semi formales.',135,28,'https://cdn.dummyjson.com/product-images/mens-shirts/man-short-sleeve-shirt/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1930,'Zapatillas Deportivas Blanco Roto y Rojo','Zapatillas Deportivas Blanco Roto y Rojo son zapatos para hombre diseñados para combinar comodidad, estilo y uso diario o deportivo.',650,1,'https://cdn.dummyjson.com/product-images/mens-shoes/sports-sneakers-off-white-&-red/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1941,'Cargador Inalámbrico Apple AirPower','Cargador Inalámbrico Apple AirPower es un accesorio móvil práctico y moderno, diseñado para mejorar la experiencia de uso de dispositivos electrónicos.',1000,1,'https://cdn.dummyjson.com/product-images/mobile-accessories/apple-airpower-wireless-charger/1.webp');
Insert into CHAPINMARKET.PRODUCTOS (ID,NOMBRE,DESCRIPCION,PRECIO,STOCK,IMAGENES) values (1947,'Funda de Silicona para iPhone 12 con MagSafe Color Ciruela','Funda de Silicona para iPhone 12 con MagSafe Color Ciruela es un accesorio móvil práctico y moderno, diseñado para mejorar la experiencia de uso de dispositivos electrónicos.',300,8,'https://cdn.dummyjson.com/product-images/mobile-accessories/iphone-12-silicone-case-with-magsafe-plum/1.webp');
REM INSERTING into CHAPINMARKET.PRODUCTO_TEMPORADAS
SET DEFINE OFF;
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (10,1);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (11,1);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (12,1);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (13,1);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (14,1);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (15,1);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (16,1);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (17,1);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (18,1);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (19,1);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (20,1);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (21,1);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (22,1);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (23,1);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (33,1);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (34,1);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (35,1);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (40,4);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (42,4);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (74,1);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (75,1);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (76,1);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (140,8);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (141,8);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (142,8);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (143,8);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (144,8);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (145,8);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (146,8);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (147,8);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (148,8);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (149,8);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (150,8);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (151,8);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (152,8);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (153,8);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (154,8);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (155,8);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (156,8);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (157,8);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (158,8);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (159,8);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (194,2);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (195,2);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (196,2);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (197,2);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (198,2);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (199,2);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (200,2);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (201,2);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (202,2);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (203,2);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (204,2);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (205,2);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (206,2);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (207,2);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (208,2);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (209,2);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (210,2);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (211,2);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (212,2);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (213,2);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (214,2);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (215,2);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (216,2);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (217,2);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (218,2);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (219,2);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (220,2);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (221,2);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (222,2);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (223,2);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (224,2);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (225,2);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (226,2);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (227,2);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (228,2);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (229,2);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (230,2);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (231,2);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (232,2);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (233,2);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (289,3);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (289,9);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (291,9);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (294,3);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (294,9);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (295,9);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (296,3);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (419,5);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (420,5);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (421,5);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (422,5);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (423,5);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (424,5);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (425,5);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (426,5);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (431,5);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (432,5);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (433,5);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (435,5);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (436,5);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (437,5);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (438,5);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (439,6);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (440,6);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (441,6);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (442,6);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (443,6);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (444,6);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (445,6);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (446,6);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (447,6);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (448,6);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (451,6);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (454,6);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (455,6);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (458,6);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (468,3);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (470,3);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (471,3);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (472,3);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (479,8);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (486,8);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (487,8);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (499,10);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (500,10);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (501,10);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (502,10);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (503,10);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (504,10);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (505,10);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (506,10);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (507,10);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (508,10);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (509,10);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (510,10);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (511,10);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (512,10);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (513,10);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (514,10);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (515,10);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (516,10);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (517,10);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (518,10);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (529,1);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (530,1);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (531,1);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (532,1);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (533,1);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (534,1);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (535,1);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (536,1);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (537,1);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (538,1);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (539,4);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (540,4);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (541,4);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (542,4);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (543,4);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (544,4);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (545,4);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (546,4);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (547,4);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (548,4);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (559,7);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (560,7);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (561,7);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (562,7);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (563,7);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (564,7);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (565,7);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (566,7);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (567,7);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (568,7);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (569,7);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (570,7);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (571,7);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (572,7);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (573,7);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (574,7);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (575,7);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (585,9);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (586,9);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (590,9);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (600,9);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (601,9);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (608,9);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (616,9);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (621,9);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (979,3);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (980,3);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (981,3);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (982,3);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (984,3);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (985,3);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (986,3);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (988,3);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (989,3);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (995,3);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (996,3);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (997,3);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (1007,3);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (1018,3);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (1019,3);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (1020,3);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (1026,3);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (1027,3);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (1028,3);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (1103,7);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (1104,7);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (1112,7);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (1115,7);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (1118,7);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (1135,7);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (1156,7);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (1160,7);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (1178,7);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (1917,9);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (1918,9);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (1919,9);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (1920,9);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (1921,9);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (2035,9);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (2036,9);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (2037,9);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (2038,6);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (2039,6);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (2084,10);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (2085,10);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (2086,10);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (2087,10);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (2088,10);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (2089,10);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (2090,10);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (2091,10);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (2092,10);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (2095,3);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (2096,3);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (2097,3);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (2098,9);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (2099,9);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (2100,3);
Insert into CHAPINMARKET.PRODUCTO_TEMPORADAS (PRODUCTO_ID,TEMPORADA_ID) values (2101,9);
REM INSERTING into CHAPINMARKET.RESENAS
SET DEFINE OFF;
REM INSERTING into CHAPINMARKET.TARJETAS
SET DEFINE OFF;
Insert into CHAPINMARKET.TARJETAS (ID,USUARIO_ID,TITULAR,NUMERO_ENMASCARADO,TIPO,VENCIMIENTO) values (181,17,'Walter Josué Ruiz Gálvez','****4687','Tarjeta','10/27');
REM INSERTING into CHAPINMARKET.TEMPORADAS
SET DEFINE OFF;
Insert into CHAPINMARKET.TEMPORADAS (ID,NOMBRE,FECHA_INICIO,FECHA_FIN,DESCRIPCION) values (1,'Fiestas patrias',to_date('01/09/26','DD/MM/RR'),to_date('30/09/26','DD/MM/RR'),'Celebra el mes de la independencia con productos típicos, banderas y artesanías guatemaltecas.');
Insert into CHAPINMARKET.TEMPORADAS (ID,NOMBRE,FECHA_INICIO,FECHA_FIN,DESCRIPCION) values (2,'Fin de año y Navidad',to_date('01/12/26','DD/MM/RR'),to_date('31/12/26','DD/MM/RR'),'Regalos navideños, luces, árboles de Navidad y decoración para despedir el año.');
Insert into CHAPINMARKET.TEMPORADAS (ID,NOMBRE,FECHA_INICIO,FECHA_FIN,DESCRIPCION) values (3,'Regreso a clases',to_date('05/01/26','DD/MM/RR'),to_date('28/02/26','DD/MM/RR'),'Útiles escolares, mochilas, tecnología y uniformes para el inicio del ciclo escolar.');
Insert into CHAPINMARKET.TEMPORADAS (ID,NOMBRE,FECHA_INICIO,FECHA_FIN,DESCRIPCION) values (4,'Semana Santa',to_date('15/03/26','DD/MM/RR'),to_date('05/04/26','DD/MM/RR'),'Pescados, mariscos, velas y artículos religiosos para Semana Santa.');
Insert into CHAPINMARKET.TEMPORADAS (ID,NOMBRE,FECHA_INICIO,FECHA_FIN,DESCRIPCION) values (5,'Día de la Madre',to_date('01/05/26','DD/MM/RR'),to_date('15/05/26','DD/MM/RR'),'Regalos para mamá: joyería, flores, perfumes y experiencias.');
Insert into CHAPINMARKET.TEMPORADAS (ID,NOMBRE,FECHA_INICIO,FECHA_FIN,DESCRIPCION) values (6,'Día del Padre',to_date('05/06/26','DD/MM/RR'),to_date('22/06/26','DD/MM/RR'),'Obsequios para papá: herramientas, ropa, tecnología y más.');
Insert into CHAPINMARKET.TEMPORADAS (ID,NOMBRE,FECHA_INICIO,FECHA_FIN,DESCRIPCION) values (7,'Vacaciones de Verano',to_date('01/06/26','DD/MM/RR'),to_date('31/08/26','DD/MM/RR'),'Todo para disfrutar el verano: trajes de baño, bloqueadores, juguetes de playa.');
Insert into CHAPINMARKET.TEMPORADAS (ID,NOMBRE,FECHA_INICIO,FECHA_FIN,DESCRIPCION) values (8,'Halloween',to_date('25/09/26','DD/MM/RR'),to_date('31/10/26','DD/MM/RR'),'Disfraces, maquillaje y decoración para la Noche de Brujas.');
Insert into CHAPINMARKET.TEMPORADAS (ID,NOMBRE,FECHA_INICIO,FECHA_FIN,DESCRIPCION) values (9,'Black Friday',to_date('15/11/26','DD/MM/RR'),to_date('30/11/26','DD/MM/RR'),'Los mayores descuentos del año en electrónica, moda y todo el sitio.');
Insert into CHAPINMARKET.TEMPORADAS (ID,NOMBRE,FECHA_INICIO,FECHA_FIN,DESCRIPCION) values (10,'San Valentín',to_date('01/02/26','DD/MM/RR'),to_date('18/02/26','DD/MM/RR'),'Regalos románticos, chocolates, flores y detalles para el amor.');
Insert into CHAPINMARKET.TEMPORADAS (ID,NOMBRE,FECHA_INICIO,FECHA_FIN,DESCRIPCION) values (11,'Cyber Monday',to_date('01/12/26','DD/MM/RR'),to_date('02/12/26','DD/MM/RR'),'Descuentos especiales en línea para lunes y martes');
Insert into CHAPINMARKET.TEMPORADAS (ID,NOMBRE,FECHA_INICIO,FECHA_FIN,DESCRIPCION) values (12,'Dia del Cariño',to_date('14/02/26','DD/MM/RR'),to_date('20/02/26','DD/MM/RR'),'Descuentos especiales para los enamorados');
REM INSERTING into CHAPINMARKET.TRANSACCIONES
SET DEFINE OFF;
REM INSERTING into CHAPINMARKET.USUARIOS
SET DEFINE OFF;
Insert into CHAPINMARKET.USUARIOS (ID,NOMBRE,CORREO,CONTRASENA,DIRECCION,ES_ADMIN,PASSWORD_HASH,TELEFONO) values (18,'Emily','emily@gmail.com','$2y$10$mY3mtVxGOdSMWPmUxI6t3.8FUf7Fj4xqTSTSjY9qmKWCRVpsnk/WW','Zona 1, Guatemala',0,null,null);
Insert into CHAPINMARKET.USUARIOS (ID,NOMBRE,CORREO,CONTRASENA,DIRECCION,ES_ADMIN,PASSWORD_HASH,TELEFONO) values (17,'Walter Josué Ruiz Gálvez','wruizg1@miumg.edu.gt','$2y$10$5Ab/iEDgZl31M.Da6n35jOi9xAV6F0VYE5YS/Vpp..xJl2klN5vZa','Chimaltenango, Guatemala',0,null,null);
Insert into CHAPINMARKET.USUARIOS (ID,NOMBRE,CORREO,CONTRASENA,DIRECCION,ES_ADMIN,PASSWORD_HASH,TELEFONO) values (19,'María García','maria.garcia@email.com','$2y$10$5Ab/iEDgZl31M.Da6n35jOi9xAV6F0VYE5YS/Vpp..xJl2klN5vZa','Zona 10, Ciudad de Guatemala',0,null,'55551234');
--------------------------------------------------------
--  DDL for Index IDX_CARRITOS_SESSION
--------------------------------------------------------

  CREATE INDEX "CHAPINMARKET"."IDX_CARRITOS_SESSION" ON "CHAPINMARKET"."CARRITOS" ("SESSION_ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index IDX_PC_CATEGORIA
--------------------------------------------------------

  CREATE INDEX "CHAPINMARKET"."IDX_PC_CATEGORIA" ON "CHAPINMARKET"."PRODUCTO_CATEGORIAS" ("CATEGORIA_ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index IDX_PEDIDOS_CORREO_CONTACTO
--------------------------------------------------------

  CREATE INDEX "CHAPINMARKET"."IDX_PEDIDOS_CORREO_CONTACTO" ON "CHAPINMARKET"."PEDIDOS" ("CORREO_CONTACTO") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index IDX_PEDIDOS_SESSION
--------------------------------------------------------

  CREATE INDEX "CHAPINMARKET"."IDX_PEDIDOS_SESSION" ON "CHAPINMARKET"."PEDIDOS" ("SESSION_ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index IDX_PTS_PRODUCTO
--------------------------------------------------------

  CREATE INDEX "CHAPINMARKET"."IDX_PTS_PRODUCTO" ON "CHAPINMARKET"."PRODUCTO_TEMPORADAS" ("PRODUCTO_ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index IDX_PTS_TEMPORADA
--------------------------------------------------------

  CREATE INDEX "CHAPINMARKET"."IDX_PTS_TEMPORADA" ON "CHAPINMARKET"."PRODUCTO_TEMPORADAS" ("TEMPORADA_ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index PK_CALIFICACIONES
--------------------------------------------------------

  CREATE UNIQUE INDEX "CHAPINMARKET"."PK_CALIFICACIONES" ON "CHAPINMARKET"."CALIFICACIONES" ("PRODUCTO_ID", "USUARIO_ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index PK_FAVORITOS
--------------------------------------------------------

  CREATE UNIQUE INDEX "CHAPINMARKET"."PK_FAVORITOS" ON "CHAPINMARKET"."FAVORITOS" ("ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index SYS_C008375
--------------------------------------------------------

  CREATE UNIQUE INDEX "CHAPINMARKET"."SYS_C008375" ON "CHAPINMARKET"."CATEGORIAS" ("ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index SYS_C008380
--------------------------------------------------------

  CREATE UNIQUE INDEX "CHAPINMARKET"."SYS_C008380" ON "CHAPINMARKET"."TEMPORADAS" ("ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index SYS_C008384
--------------------------------------------------------

  CREATE UNIQUE INDEX "CHAPINMARKET"."SYS_C008384" ON "CHAPINMARKET"."PRODUCTOS" ("ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index SYS_C008387
--------------------------------------------------------

  CREATE UNIQUE INDEX "CHAPINMARKET"."SYS_C008387" ON "CHAPINMARKET"."PRODUCTO_CATEGORIAS" ("PRODUCTO_ID", "CATEGORIA_ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index SYS_C008392
--------------------------------------------------------

  CREATE UNIQUE INDEX "CHAPINMARKET"."SYS_C008392" ON "CHAPINMARKET"."PRODUCTO_TEMPORADAS" ("PRODUCTO_ID", "TEMPORADA_ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index SYS_C008399
--------------------------------------------------------

  CREATE UNIQUE INDEX "CHAPINMARKET"."SYS_C008399" ON "CHAPINMARKET"."USUARIOS" ("ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index SYS_C008400
--------------------------------------------------------

  CREATE UNIQUE INDEX "CHAPINMARKET"."SYS_C008400" ON "CHAPINMARKET"."USUARIOS" ("CORREO") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index SYS_C008404
--------------------------------------------------------

  CREATE UNIQUE INDEX "CHAPINMARKET"."SYS_C008404" ON "CHAPINMARKET"."CARRITOS" ("ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index SYS_C008408
--------------------------------------------------------

  CREATE UNIQUE INDEX "CHAPINMARKET"."SYS_C008408" ON "CHAPINMARKET"."CARRITO_ITEMS" ("ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index SYS_C008513
--------------------------------------------------------

  CREATE UNIQUE INDEX "CHAPINMARKET"."SYS_C008513" ON "CHAPINMARKET"."PEDIDOS" ("ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index SYS_C008519
--------------------------------------------------------

  CREATE UNIQUE INDEX "CHAPINMARKET"."SYS_C008519" ON "CHAPINMARKET"."PEDIDO_ITEMS" ("ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index SYS_C008524
--------------------------------------------------------

  CREATE UNIQUE INDEX "CHAPINMARKET"."SYS_C008524" ON "CHAPINMARKET"."DIRECCIONES" ("ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index SYS_C008528
--------------------------------------------------------

  CREATE UNIQUE INDEX "CHAPINMARKET"."SYS_C008528" ON "CHAPINMARKET"."TARJETAS" ("ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index SYS_C008536
--------------------------------------------------------

  CREATE UNIQUE INDEX "CHAPINMARKET"."SYS_C008536" ON "CHAPINMARKET"."TRANSACCIONES" ("ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index SYS_C008607
--------------------------------------------------------

  CREATE UNIQUE INDEX "CHAPINMARKET"."SYS_C008607" ON "CHAPINMARKET"."RESENAS" ("ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index UQ_FAV_USU_PROD
--------------------------------------------------------

  CREATE UNIQUE INDEX "CHAPINMARKET"."UQ_FAV_USU_PROD" ON "CHAPINMARKET"."FAVORITOS" ("USUARIO_ID", "PRODUCTO_ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index PK_CALIFICACIONES
--------------------------------------------------------

  CREATE UNIQUE INDEX "CHAPINMARKET"."PK_CALIFICACIONES" ON "CHAPINMARKET"."CALIFICACIONES" ("PRODUCTO_ID", "USUARIO_ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index SYS_C008408
--------------------------------------------------------

  CREATE UNIQUE INDEX "CHAPINMARKET"."SYS_C008408" ON "CHAPINMARKET"."CARRITO_ITEMS" ("ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index IDX_CARRITOS_SESSION
--------------------------------------------------------

  CREATE INDEX "CHAPINMARKET"."IDX_CARRITOS_SESSION" ON "CHAPINMARKET"."CARRITOS" ("SESSION_ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index SYS_C008404
--------------------------------------------------------

  CREATE UNIQUE INDEX "CHAPINMARKET"."SYS_C008404" ON "CHAPINMARKET"."CARRITOS" ("ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index SYS_C008375
--------------------------------------------------------

  CREATE UNIQUE INDEX "CHAPINMARKET"."SYS_C008375" ON "CHAPINMARKET"."CATEGORIAS" ("ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index SYS_C008524
--------------------------------------------------------

  CREATE UNIQUE INDEX "CHAPINMARKET"."SYS_C008524" ON "CHAPINMARKET"."DIRECCIONES" ("ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index PK_FAVORITOS
--------------------------------------------------------

  CREATE UNIQUE INDEX "CHAPINMARKET"."PK_FAVORITOS" ON "CHAPINMARKET"."FAVORITOS" ("ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index UQ_FAV_USU_PROD
--------------------------------------------------------

  CREATE UNIQUE INDEX "CHAPINMARKET"."UQ_FAV_USU_PROD" ON "CHAPINMARKET"."FAVORITOS" ("USUARIO_ID", "PRODUCTO_ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index SYS_C008519
--------------------------------------------------------

  CREATE UNIQUE INDEX "CHAPINMARKET"."SYS_C008519" ON "CHAPINMARKET"."PEDIDO_ITEMS" ("ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index IDX_PEDIDOS_SESSION
--------------------------------------------------------

  CREATE INDEX "CHAPINMARKET"."IDX_PEDIDOS_SESSION" ON "CHAPINMARKET"."PEDIDOS" ("SESSION_ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index SYS_C008513
--------------------------------------------------------

  CREATE UNIQUE INDEX "CHAPINMARKET"."SYS_C008513" ON "CHAPINMARKET"."PEDIDOS" ("ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index IDX_PEDIDOS_CORREO_CONTACTO
--------------------------------------------------------

  CREATE INDEX "CHAPINMARKET"."IDX_PEDIDOS_CORREO_CONTACTO" ON "CHAPINMARKET"."PEDIDOS" ("CORREO_CONTACTO") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index IDX_PC_CATEGORIA
--------------------------------------------------------

  CREATE INDEX "CHAPINMARKET"."IDX_PC_CATEGORIA" ON "CHAPINMARKET"."PRODUCTO_CATEGORIAS" ("CATEGORIA_ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index SYS_C008387
--------------------------------------------------------

  CREATE UNIQUE INDEX "CHAPINMARKET"."SYS_C008387" ON "CHAPINMARKET"."PRODUCTO_CATEGORIAS" ("PRODUCTO_ID", "CATEGORIA_ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index SYS_C008384
--------------------------------------------------------

  CREATE UNIQUE INDEX "CHAPINMARKET"."SYS_C008384" ON "CHAPINMARKET"."PRODUCTOS" ("ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index IDX_PTS_PRODUCTO
--------------------------------------------------------

  CREATE INDEX "CHAPINMARKET"."IDX_PTS_PRODUCTO" ON "CHAPINMARKET"."PRODUCTO_TEMPORADAS" ("PRODUCTO_ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index IDX_PTS_TEMPORADA
--------------------------------------------------------

  CREATE INDEX "CHAPINMARKET"."IDX_PTS_TEMPORADA" ON "CHAPINMARKET"."PRODUCTO_TEMPORADAS" ("TEMPORADA_ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index SYS_C008392
--------------------------------------------------------

  CREATE UNIQUE INDEX "CHAPINMARKET"."SYS_C008392" ON "CHAPINMARKET"."PRODUCTO_TEMPORADAS" ("PRODUCTO_ID", "TEMPORADA_ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index SYS_C008607
--------------------------------------------------------

  CREATE UNIQUE INDEX "CHAPINMARKET"."SYS_C008607" ON "CHAPINMARKET"."RESENAS" ("ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index SYS_C008528
--------------------------------------------------------

  CREATE UNIQUE INDEX "CHAPINMARKET"."SYS_C008528" ON "CHAPINMARKET"."TARJETAS" ("ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index SYS_C008380
--------------------------------------------------------

  CREATE UNIQUE INDEX "CHAPINMARKET"."SYS_C008380" ON "CHAPINMARKET"."TEMPORADAS" ("ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index SYS_C008536
--------------------------------------------------------

  CREATE UNIQUE INDEX "CHAPINMARKET"."SYS_C008536" ON "CHAPINMARKET"."TRANSACCIONES" ("ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index SYS_C008399
--------------------------------------------------------

  CREATE UNIQUE INDEX "CHAPINMARKET"."SYS_C008399" ON "CHAPINMARKET"."USUARIOS" ("ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index SYS_C008400
--------------------------------------------------------

  CREATE UNIQUE INDEX "CHAPINMARKET"."SYS_C008400" ON "CHAPINMARKET"."USUARIOS" ("CORREO") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Trigger TRG_DIRECCION_ID
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "CHAPINMARKET"."TRG_DIRECCION_ID" 
BEFORE INSERT ON direcciones
FOR EACH ROW
BEGIN
    SELECT seq_direccion.NEXTVAL INTO :NEW.id FROM DUAL;
END;

/
ALTER TRIGGER "CHAPINMARKET"."TRG_DIRECCION_ID" ENABLE;
--------------------------------------------------------
--  DDL for Trigger TRG_FAVORITOS_ID
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "CHAPINMARKET"."TRG_FAVORITOS_ID" 
    BEFORE INSERT ON FAVORITOS
    FOR EACH ROW
BEGIN
    IF :new.id IS NULL THEN
        :new.id := seq_favorito.NEXTVAL;
    END IF;
END;

/
ALTER TRIGGER "CHAPINMARKET"."TRG_FAVORITOS_ID" ENABLE;
--------------------------------------------------------
--  DDL for Trigger TRG_RESENAS_ID
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "CHAPINMARKET"."TRG_RESENAS_ID" 
    BEFORE INSERT ON resenas
    FOR EACH ROW
     WHEN (NEW.id IS NULL) BEGIN
    SELECT seq_resena.NEXTVAL
    INTO   :NEW.id
    FROM   DUAL;
END trg_resenas_id;

/
ALTER TRIGGER "CHAPINMARKET"."TRG_RESENAS_ID" ENABLE;
--------------------------------------------------------
--  DDL for Trigger TRG_TARJETA_ID
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "CHAPINMARKET"."TRG_TARJETA_ID" 
BEFORE INSERT ON tarjetas
FOR EACH ROW
BEGIN
    SELECT seq_tarjeta.NEXTVAL INTO :NEW.id FROM DUAL;
END;

/
ALTER TRIGGER "CHAPINMARKET"."TRG_TARJETA_ID" ENABLE;
--------------------------------------------------------
--  DDL for Trigger TRG_USUARIOS_ID
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "CHAPINMARKET"."TRG_USUARIOS_ID" 
BEFORE INSERT ON usuarios
FOR EACH ROW
BEGIN
    IF :NEW.id IS NULL THEN
        SELECT seq_usuarios.NEXTVAL INTO :NEW.id FROM DUAL;
    END IF;
END;

/
ALTER TRIGGER "CHAPINMARKET"."TRG_USUARIOS_ID" ENABLE;
--------------------------------------------------------
--  DDL for Trigger TRG_DIRECCION_ID
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "CHAPINMARKET"."TRG_DIRECCION_ID" 
BEFORE INSERT ON direcciones
FOR EACH ROW
BEGIN
    SELECT seq_direccion.NEXTVAL INTO :NEW.id FROM DUAL;
END;

/
ALTER TRIGGER "CHAPINMARKET"."TRG_DIRECCION_ID" ENABLE;
--------------------------------------------------------
--  DDL for Trigger TRG_FAVORITOS_ID
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "CHAPINMARKET"."TRG_FAVORITOS_ID" 
    BEFORE INSERT ON FAVORITOS
    FOR EACH ROW
BEGIN
    IF :new.id IS NULL THEN
        :new.id := seq_favorito.NEXTVAL;
    END IF;
END;

/
ALTER TRIGGER "CHAPINMARKET"."TRG_FAVORITOS_ID" ENABLE;
--------------------------------------------------------
--  DDL for Trigger TRG_RESENAS_ID
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "CHAPINMARKET"."TRG_RESENAS_ID" 
    BEFORE INSERT ON resenas
    FOR EACH ROW
     WHEN (NEW.id IS NULL) BEGIN
    SELECT seq_resena.NEXTVAL
    INTO   :NEW.id
    FROM   DUAL;
END trg_resenas_id;

/
ALTER TRIGGER "CHAPINMARKET"."TRG_RESENAS_ID" ENABLE;
--------------------------------------------------------
--  DDL for Trigger TRG_TARJETA_ID
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "CHAPINMARKET"."TRG_TARJETA_ID" 
BEFORE INSERT ON tarjetas
FOR EACH ROW
BEGIN
    SELECT seq_tarjeta.NEXTVAL INTO :NEW.id FROM DUAL;
END;

/
ALTER TRIGGER "CHAPINMARKET"."TRG_TARJETA_ID" ENABLE;
--------------------------------------------------------
--  DDL for Trigger TRG_USUARIOS_ID
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "CHAPINMARKET"."TRG_USUARIOS_ID" 
BEFORE INSERT ON usuarios
FOR EACH ROW
BEGIN
    IF :NEW.id IS NULL THEN
        SELECT seq_usuarios.NEXTVAL INTO :NEW.id FROM DUAL;
    END IF;
END;

/
ALTER TRIGGER "CHAPINMARKET"."TRG_USUARIOS_ID" ENABLE;
--------------------------------------------------------
--  DDL for Procedure PROCESAR_PAGO_CARRITO
--------------------------------------------------------
set define off;

  CREATE OR REPLACE EDITIONABLE PROCEDURE "CHAPINMARKET"."PROCESAR_PAGO_CARRITO" (
    p_usuario_id          IN NUMBER DEFAULT NULL,
    p_carrito_id          IN NUMBER,
    p_direccion_id        IN NUMBER DEFAULT NULL,
    p_titular             IN VARCHAR2,
    p_numero_tarjeta      IN VARCHAR2,
    p_vencimiento         IN VARCHAR2,
    p_pedido_id           OUT NUMBER,

    -- Campos para compra invitada
    p_direccion_envio     IN VARCHAR2 DEFAULT NULL,
    p_nombre_contacto     IN VARCHAR2 DEFAULT NULL,
    p_correo_contacto     IN VARCHAR2 DEFAULT NULL,
    p_telefono_contacto   IN VARCHAR2 DEFAULT NULL,
    p_session_id          IN VARCHAR2 DEFAULT NULL,
    p_envio               IN NUMBER DEFAULT 25
)
AS
    v_total              NUMBER(10,2) := 0;
    v_direccion_envio    VARCHAR2(1000);
    v_nombre_contacto    VARCHAR2(150);
    v_correo_contacto    VARCHAR2(150);
    v_telefono_contacto  VARCHAR2(30);
    v_count              NUMBER := 0;
BEGIN
    --------------------------------------------------------
    -- Validar carrito segun flujo
    --------------------------------------------------------

    IF p_usuario_id IS NOT NULL THEN
        SELECT COUNT(*)
        INTO v_count
        FROM CARRITOS
        WHERE ID = p_carrito_id
          AND USUARIO_ID = p_usuario_id;
    ELSE
        SELECT COUNT(*)
        INTO v_count
        FROM CARRITOS
        WHERE ID = p_carrito_id
          AND USUARIO_ID IS NULL
          AND SESSION_ID = p_session_id;
    END IF;

    IF v_count = 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Carrito no valido para este cliente.');
    END IF;

    --------------------------------------------------------
    -- Validar que existan items seleccionados
    --------------------------------------------------------

    SELECT COUNT(*)
    INTO v_count
    FROM CARRITO_ITEMS
    WHERE CARRITO_ID = p_carrito_id
      AND SELECCIONADO = 1;

    IF v_count = 0 THEN
        RAISE_APPLICATION_ERROR(-20002, 'No hay productos seleccionados para pagar.');
    END IF;

    --------------------------------------------------------
    -- Validar stock solo de items seleccionados
    --------------------------------------------------------

    FOR item IN (
        SELECT ci.PRODUCTO_ID, ci.CANTIDAD, p.STOCK, p.NOMBRE
        FROM CARRITO_ITEMS ci
        JOIN PRODUCTOS p ON p.ID = ci.PRODUCTO_ID
        WHERE ci.CARRITO_ID = p_carrito_id
          AND ci.SELECCIONADO = 1
    ) LOOP
        IF item.STOCK < item.CANTIDAD THEN
            RAISE_APPLICATION_ERROR(
                -20003,
                'Stock insuficiente para el producto: ' || item.NOMBRE
            );
        END IF;
    END LOOP;

    --------------------------------------------------------
    -- Calcular total solo de items seleccionados
    --------------------------------------------------------

    SELECT NVL(SUM(ci.CANTIDAD * p.PRECIO), 0) + NVL(p_envio, 0)
    INTO v_total
    FROM CARRITO_ITEMS ci
    JOIN PRODUCTOS p ON p.ID = ci.PRODUCTO_ID
    WHERE ci.CARRITO_ID = p_carrito_id
      AND ci.SELECCIONADO = 1;

    --------------------------------------------------------
    -- Resolver direccion y contacto
    --------------------------------------------------------

    IF p_usuario_id IS NOT NULL THEN
        IF p_direccion_id IS NULL THEN
            RAISE_APPLICATION_ERROR(-20004, 'Debe seleccionar una direccion de envio.');
        END IF;

        SELECT
            LINEA1 ||
            CASE WHEN LINEA2 IS NOT NULL THEN ', ' || LINEA2 ELSE '' END ||
            ', ' || CIUDAD ||
            ', ' || DEPARTAMENTO ||
            CASE WHEN CODIGO_POSTAL IS NOT NULL THEN ', CP ' || CODIGO_POSTAL ELSE '' END
        INTO v_direccion_envio
        FROM DIRECCIONES
        WHERE ID = p_direccion_id
          AND USUARIO_ID = p_usuario_id;

        SELECT NOMBRE, CORREO, TELEFONO
        INTO v_nombre_contacto, v_correo_contacto, v_telefono_contacto
        FROM USUARIOS
        WHERE ID = p_usuario_id;
    ELSE
        IF p_direccion_envio IS NULL OR p_nombre_contacto IS NULL OR p_correo_contacto IS NULL THEN
            RAISE_APPLICATION_ERROR(-20005, 'Faltan datos de contacto para compra invitada.');
        END IF;

        v_direccion_envio := p_direccion_envio;
        v_nombre_contacto := p_nombre_contacto;
        v_correo_contacto := p_correo_contacto;
        v_telefono_contacto := p_telefono_contacto;
    END IF;

    --------------------------------------------------------
    -- Crear pedido
    --------------------------------------------------------

    INSERT INTO PEDIDOS (
        USUARIO_ID,
        FECHA,
        TOTAL,
        ESTADO,
        DIRECCION_ENVIO,
        NOMBRE_CONTACTO,
        CORREO_CONTACTO,
        TELEFONO_CONTACTO,
        SESSION_ID
    )
    VALUES (
        p_usuario_id,
        SYSDATE,
        v_total,
        'pendiente',
        v_direccion_envio,
        v_nombre_contacto,
        v_correo_contacto,
        v_telefono_contacto,
        p_session_id
    )
    RETURNING ID INTO p_pedido_id;

    --------------------------------------------------------
    -- Crear items del pedido solo seleccionados
    --------------------------------------------------------

    INSERT INTO PEDIDO_ITEMS (
        PEDIDO_ID,
        PRODUCTO_ID,
        CANTIDAD,
        PRECIO_UNITARIO
    )
    SELECT
        p_pedido_id,
        ci.PRODUCTO_ID,
        ci.CANTIDAD,
        p.PRECIO
    FROM CARRITO_ITEMS ci
    JOIN PRODUCTOS p ON p.ID = ci.PRODUCTO_ID
    WHERE ci.CARRITO_ID = p_carrito_id
      AND ci.SELECCIONADO = 1;

    --------------------------------------------------------
    -- Descontar stock solo seleccionados
    --------------------------------------------------------

    FOR item IN (
        SELECT PRODUCTO_ID, CANTIDAD
        FROM CARRITO_ITEMS
        WHERE CARRITO_ID = p_carrito_id
          AND SELECCIONADO = 1
    ) LOOP
        UPDATE PRODUCTOS
        SET STOCK = STOCK - item.CANTIDAD
        WHERE ID = item.PRODUCTO_ID;
    END LOOP;

    --------------------------------------------------------
    -- Limpiar solo seleccionados del carrito.
    -- Los no seleccionados quedan para la misma sesion.
    --------------------------------------------------------

    DELETE FROM CARRITO_ITEMS
    WHERE CARRITO_ID = p_carrito_id
      AND SELECCIONADO = 1;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20006, 'No se encontraron datos necesarios para procesar el pago.');
    WHEN OTHERS THEN
        RAISE;
END;

/
--------------------------------------------------------
--  Constraints for Table CALIFICACIONES
--------------------------------------------------------

  ALTER TABLE "CHAPINMARKET"."CALIFICACIONES" MODIFY ("PRODUCTO_ID" NOT NULL ENABLE);
  ALTER TABLE "CHAPINMARKET"."CALIFICACIONES" MODIFY ("USUARIO_ID" NOT NULL ENABLE);
  ALTER TABLE "CHAPINMARKET"."CALIFICACIONES" MODIFY ("CALIFICACION" NOT NULL ENABLE);
  ALTER TABLE "CHAPINMARKET"."CALIFICACIONES" MODIFY ("FECHA" NOT NULL ENABLE);
  ALTER TABLE "CHAPINMARKET"."CALIFICACIONES" ADD CHECK (calificacion BETWEEN 1 AND 5) ENABLE;
  ALTER TABLE "CHAPINMARKET"."CALIFICACIONES" ADD CONSTRAINT "PK_CALIFICACIONES" PRIMARY KEY ("PRODUCTO_ID", "USUARIO_ID")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS"  ENABLE;
--------------------------------------------------------
--  Constraints for Table CARRITO_ITEMS
--------------------------------------------------------

  ALTER TABLE "CHAPINMARKET"."CARRITO_ITEMS" MODIFY ("SELECCIONADO" NOT NULL ENABLE);
  ALTER TABLE "CHAPINMARKET"."CARRITO_ITEMS" MODIFY ("CARRITO_ID" NOT NULL ENABLE);
  ALTER TABLE "CHAPINMARKET"."CARRITO_ITEMS" MODIFY ("PRODUCTO_ID" NOT NULL ENABLE);
  ALTER TABLE "CHAPINMARKET"."CARRITO_ITEMS" MODIFY ("CANTIDAD" NOT NULL ENABLE);
  ALTER TABLE "CHAPINMARKET"."CARRITO_ITEMS" ADD PRIMARY KEY ("ID")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS"  ENABLE;
--------------------------------------------------------
--  Constraints for Table CARRITOS
--------------------------------------------------------

  ALTER TABLE "CHAPINMARKET"."CARRITOS" ADD PRIMARY KEY ("ID")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS"  ENABLE;
--------------------------------------------------------
--  Constraints for Table CATEGORIAS
--------------------------------------------------------

  ALTER TABLE "CHAPINMARKET"."CATEGORIAS" MODIFY ("NOMBRE" NOT NULL ENABLE);
  ALTER TABLE "CHAPINMARKET"."CATEGORIAS" ADD PRIMARY KEY ("ID")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS"  ENABLE;
--------------------------------------------------------
--  Constraints for Table DIRECCIONES
--------------------------------------------------------

  ALTER TABLE "CHAPINMARKET"."DIRECCIONES" MODIFY ("USUARIO_ID" NOT NULL ENABLE);
  ALTER TABLE "CHAPINMARKET"."DIRECCIONES" MODIFY ("LINEA1" NOT NULL ENABLE);
  ALTER TABLE "CHAPINMARKET"."DIRECCIONES" ADD PRIMARY KEY ("ID")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS"  ENABLE;
--------------------------------------------------------
--  Constraints for Table FAVORITOS
--------------------------------------------------------

  ALTER TABLE "CHAPINMARKET"."FAVORITOS" MODIFY ("ID" NOT NULL ENABLE);
  ALTER TABLE "CHAPINMARKET"."FAVORITOS" MODIFY ("USUARIO_ID" NOT NULL ENABLE);
  ALTER TABLE "CHAPINMARKET"."FAVORITOS" MODIFY ("PRODUCTO_ID" NOT NULL ENABLE);
  ALTER TABLE "CHAPINMARKET"."FAVORITOS" MODIFY ("FECHA" NOT NULL ENABLE);
  ALTER TABLE "CHAPINMARKET"."FAVORITOS" ADD CONSTRAINT "PK_FAVORITOS" PRIMARY KEY ("ID")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS"  ENABLE;
  ALTER TABLE "CHAPINMARKET"."FAVORITOS" ADD CONSTRAINT "UQ_FAV_USU_PROD" UNIQUE ("USUARIO_ID", "PRODUCTO_ID")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS"  ENABLE;
--------------------------------------------------------
--  Constraints for Table PEDIDO_ITEMS
--------------------------------------------------------

  ALTER TABLE "CHAPINMARKET"."PEDIDO_ITEMS" MODIFY ("PEDIDO_ID" NOT NULL ENABLE);
  ALTER TABLE "CHAPINMARKET"."PEDIDO_ITEMS" MODIFY ("PRODUCTO_ID" NOT NULL ENABLE);
  ALTER TABLE "CHAPINMARKET"."PEDIDO_ITEMS" MODIFY ("CANTIDAD" NOT NULL ENABLE);
  ALTER TABLE "CHAPINMARKET"."PEDIDO_ITEMS" MODIFY ("PRECIO_UNITARIO" NOT NULL ENABLE);
  ALTER TABLE "CHAPINMARKET"."PEDIDO_ITEMS" ADD PRIMARY KEY ("ID")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS"  ENABLE;
--------------------------------------------------------
--  Constraints for Table PEDIDOS
--------------------------------------------------------

  ALTER TABLE "CHAPINMARKET"."PEDIDOS" MODIFY ("TOTAL" NOT NULL ENABLE);
  ALTER TABLE "CHAPINMARKET"."PEDIDOS" ADD CHECK (estado IN ('pendiente','enviado','entregado','cancelado')) ENABLE;
  ALTER TABLE "CHAPINMARKET"."PEDIDOS" ADD PRIMARY KEY ("ID")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS"  ENABLE;
--------------------------------------------------------
--  Constraints for Table PRODUCTO_CATEGORIAS
--------------------------------------------------------

  ALTER TABLE "CHAPINMARKET"."PRODUCTO_CATEGORIAS" MODIFY ("PRODUCTO_ID" NOT NULL ENABLE);
  ALTER TABLE "CHAPINMARKET"."PRODUCTO_CATEGORIAS" MODIFY ("CATEGORIA_ID" NOT NULL ENABLE);
  ALTER TABLE "CHAPINMARKET"."PRODUCTO_CATEGORIAS" ADD PRIMARY KEY ("PRODUCTO_ID", "CATEGORIA_ID")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS"  ENABLE;
--------------------------------------------------------
--  Constraints for Table PRODUCTOS
--------------------------------------------------------

  ALTER TABLE "CHAPINMARKET"."PRODUCTOS" MODIFY ("NOMBRE" NOT NULL ENABLE);
  ALTER TABLE "CHAPINMARKET"."PRODUCTOS" MODIFY ("PRECIO" NOT NULL ENABLE);
  ALTER TABLE "CHAPINMARKET"."PRODUCTOS" MODIFY ("STOCK" NOT NULL ENABLE);
  ALTER TABLE "CHAPINMARKET"."PRODUCTOS" ADD PRIMARY KEY ("ID")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS"  ENABLE;
--------------------------------------------------------
--  Constraints for Table PRODUCTO_TEMPORADAS
--------------------------------------------------------

  ALTER TABLE "CHAPINMARKET"."PRODUCTO_TEMPORADAS" MODIFY ("PRODUCTO_ID" NOT NULL ENABLE);
  ALTER TABLE "CHAPINMARKET"."PRODUCTO_TEMPORADAS" MODIFY ("TEMPORADA_ID" NOT NULL ENABLE);
  ALTER TABLE "CHAPINMARKET"."PRODUCTO_TEMPORADAS" ADD PRIMARY KEY ("PRODUCTO_ID", "TEMPORADA_ID")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS"  ENABLE;
--------------------------------------------------------
--  Constraints for Table RESENAS
--------------------------------------------------------

  ALTER TABLE "CHAPINMARKET"."RESENAS" MODIFY ("PRODUCTO_ID" NOT NULL ENABLE);
  ALTER TABLE "CHAPINMARKET"."RESENAS" MODIFY ("USUARIO_ID" NOT NULL ENABLE);
  ALTER TABLE "CHAPINMARKET"."RESENAS" MODIFY ("COMENTARIO" NOT NULL ENABLE);
  ALTER TABLE "CHAPINMARKET"."RESENAS" MODIFY ("FECHA" NOT NULL ENABLE);
  ALTER TABLE "CHAPINMARKET"."RESENAS" ADD PRIMARY KEY ("ID")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS"  ENABLE;
--------------------------------------------------------
--  Constraints for Table TARJETAS
--------------------------------------------------------

  ALTER TABLE "CHAPINMARKET"."TARJETAS" MODIFY ("USUARIO_ID" NOT NULL ENABLE);
  ALTER TABLE "CHAPINMARKET"."TARJETAS" MODIFY ("TITULAR" NOT NULL ENABLE);
  ALTER TABLE "CHAPINMARKET"."TARJETAS" MODIFY ("NUMERO_ENMASCARADO" NOT NULL ENABLE);
  ALTER TABLE "CHAPINMARKET"."TARJETAS" ADD PRIMARY KEY ("ID")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS"  ENABLE;
--------------------------------------------------------
--  Constraints for Table TEMPORADAS
--------------------------------------------------------

  ALTER TABLE "CHAPINMARKET"."TEMPORADAS" MODIFY ("NOMBRE" NOT NULL ENABLE);
  ALTER TABLE "CHAPINMARKET"."TEMPORADAS" MODIFY ("FECHA_INICIO" NOT NULL ENABLE);
  ALTER TABLE "CHAPINMARKET"."TEMPORADAS" MODIFY ("FECHA_FIN" NOT NULL ENABLE);
  ALTER TABLE "CHAPINMARKET"."TEMPORADAS" ADD PRIMARY KEY ("ID")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS"  ENABLE;
--------------------------------------------------------
--  Constraints for Table TRANSACCIONES
--------------------------------------------------------

  ALTER TABLE "CHAPINMARKET"."TRANSACCIONES" MODIFY ("PEDIDO_ID" NOT NULL ENABLE);
  ALTER TABLE "CHAPINMARKET"."TRANSACCIONES" MODIFY ("TARJETA_ID" NOT NULL ENABLE);
  ALTER TABLE "CHAPINMARKET"."TRANSACCIONES" MODIFY ("MONTO" NOT NULL ENABLE);
  ALTER TABLE "CHAPINMARKET"."TRANSACCIONES" MODIFY ("ESTADO" NOT NULL ENABLE);
  ALTER TABLE "CHAPINMARKET"."TRANSACCIONES" MODIFY ("FECHA_TRANSACCION" NOT NULL ENABLE);
  ALTER TABLE "CHAPINMARKET"."TRANSACCIONES" ADD PRIMARY KEY ("ID")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS"  ENABLE;
--------------------------------------------------------
--  Constraints for Table USUARIOS
--------------------------------------------------------

  ALTER TABLE "CHAPINMARKET"."USUARIOS" MODIFY ("NOMBRE" NOT NULL ENABLE);
  ALTER TABLE "CHAPINMARKET"."USUARIOS" MODIFY ("CORREO" NOT NULL ENABLE);
  ALTER TABLE "CHAPINMARKET"."USUARIOS" MODIFY ("CONTRASENA" NOT NULL ENABLE);
  ALTER TABLE "CHAPINMARKET"."USUARIOS" ADD CHECK (es_admin IN (0,1)) ENABLE;
  ALTER TABLE "CHAPINMARKET"."USUARIOS" ADD PRIMARY KEY ("ID")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS"  ENABLE;
  ALTER TABLE "CHAPINMARKET"."USUARIOS" ADD UNIQUE ("CORREO")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS"  ENABLE;
--------------------------------------------------------
--  Ref Constraints for Table CALIFICACIONES
--------------------------------------------------------

  ALTER TABLE "CHAPINMARKET"."CALIFICACIONES" ADD CONSTRAINT "FK_CALIF_PRODUCTO" FOREIGN KEY ("PRODUCTO_ID")
	  REFERENCES "CHAPINMARKET"."PRODUCTOS" ("ID") ENABLE;
  ALTER TABLE "CHAPINMARKET"."CALIFICACIONES" ADD CONSTRAINT "FK_CALIF_USUARIO" FOREIGN KEY ("USUARIO_ID")
	  REFERENCES "CHAPINMARKET"."USUARIOS" ("ID") ENABLE;
--------------------------------------------------------
--  Ref Constraints for Table CARRITO_ITEMS
--------------------------------------------------------

  ALTER TABLE "CHAPINMARKET"."CARRITO_ITEMS" ADD CONSTRAINT "FK_CI_CARRITO" FOREIGN KEY ("CARRITO_ID")
	  REFERENCES "CHAPINMARKET"."CARRITOS" ("ID") ON DELETE CASCADE ENABLE;
  ALTER TABLE "CHAPINMARKET"."CARRITO_ITEMS" ADD CONSTRAINT "FK_CI_PROD" FOREIGN KEY ("PRODUCTO_ID")
	  REFERENCES "CHAPINMARKET"."PRODUCTOS" ("ID") ON DELETE CASCADE ENABLE;
--------------------------------------------------------
--  Ref Constraints for Table CATEGORIAS
--------------------------------------------------------

  ALTER TABLE "CHAPINMARKET"."CATEGORIAS" ADD CONSTRAINT "FK_CAT_PADRE" FOREIGN KEY ("PADRE_ID")
	  REFERENCES "CHAPINMARKET"."CATEGORIAS" ("ID") ON DELETE CASCADE ENABLE;
--------------------------------------------------------
--  Ref Constraints for Table DIRECCIONES
--------------------------------------------------------

  ALTER TABLE "CHAPINMARKET"."DIRECCIONES" ADD CONSTRAINT "FK_DIRECCIONES_USUARIO" FOREIGN KEY ("USUARIO_ID")
	  REFERENCES "CHAPINMARKET"."USUARIOS" ("ID") ENABLE;
--------------------------------------------------------
--  Ref Constraints for Table FAVORITOS
--------------------------------------------------------

  ALTER TABLE "CHAPINMARKET"."FAVORITOS" ADD CONSTRAINT "FK_FAV_USUARIO" FOREIGN KEY ("USUARIO_ID")
	  REFERENCES "CHAPINMARKET"."USUARIOS" ("ID") ENABLE;
  ALTER TABLE "CHAPINMARKET"."FAVORITOS" ADD CONSTRAINT "FK_FAV_PRODUCTO" FOREIGN KEY ("PRODUCTO_ID")
	  REFERENCES "CHAPINMARKET"."PRODUCTOS" ("ID") ENABLE;
--------------------------------------------------------
--  Ref Constraints for Table PEDIDO_ITEMS
--------------------------------------------------------

  ALTER TABLE "CHAPINMARKET"."PEDIDO_ITEMS" ADD CONSTRAINT "FK_PI_PEDIDO" FOREIGN KEY ("PEDIDO_ID")
	  REFERENCES "CHAPINMARKET"."PEDIDOS" ("ID") ON DELETE CASCADE ENABLE;
  ALTER TABLE "CHAPINMARKET"."PEDIDO_ITEMS" ADD CONSTRAINT "FK_PI_PRODUCTO" FOREIGN KEY ("PRODUCTO_ID")
	  REFERENCES "CHAPINMARKET"."PRODUCTOS" ("ID") ON DELETE CASCADE ENABLE;
--------------------------------------------------------
--  Ref Constraints for Table PEDIDOS
--------------------------------------------------------

  ALTER TABLE "CHAPINMARKET"."PEDIDOS" ADD CONSTRAINT "FK_PED_USUARIO" FOREIGN KEY ("USUARIO_ID")
	  REFERENCES "CHAPINMARKET"."USUARIOS" ("ID") ON DELETE CASCADE ENABLE;
--------------------------------------------------------
--  Ref Constraints for Table PRODUCTO_CATEGORIAS
--------------------------------------------------------

  ALTER TABLE "CHAPINMARKET"."PRODUCTO_CATEGORIAS" ADD CONSTRAINT "FK_PC_PROD" FOREIGN KEY ("PRODUCTO_ID")
	  REFERENCES "CHAPINMARKET"."PRODUCTOS" ("ID") ON DELETE CASCADE ENABLE;
  ALTER TABLE "CHAPINMARKET"."PRODUCTO_CATEGORIAS" ADD CONSTRAINT "FK_PC_CAT" FOREIGN KEY ("CATEGORIA_ID")
	  REFERENCES "CHAPINMARKET"."CATEGORIAS" ("ID") ON DELETE CASCADE ENABLE;
--------------------------------------------------------
--  Ref Constraints for Table PRODUCTO_TEMPORADAS
--------------------------------------------------------

  ALTER TABLE "CHAPINMARKET"."PRODUCTO_TEMPORADAS" ADD CONSTRAINT "FK_PT_PROD" FOREIGN KEY ("PRODUCTO_ID")
	  REFERENCES "CHAPINMARKET"."PRODUCTOS" ("ID") ON DELETE CASCADE ENABLE;
  ALTER TABLE "CHAPINMARKET"."PRODUCTO_TEMPORADAS" ADD CONSTRAINT "FK_PT_TEMP" FOREIGN KEY ("TEMPORADA_ID")
	  REFERENCES "CHAPINMARKET"."TEMPORADAS" ("ID") ON DELETE CASCADE ENABLE;
--------------------------------------------------------
--  Ref Constraints for Table RESENAS
--------------------------------------------------------

  ALTER TABLE "CHAPINMARKET"."RESENAS" ADD CONSTRAINT "FK_RESENA_PRODUCTO" FOREIGN KEY ("PRODUCTO_ID")
	  REFERENCES "CHAPINMARKET"."PRODUCTOS" ("ID") ENABLE;
  ALTER TABLE "CHAPINMARKET"."RESENAS" ADD CONSTRAINT "FK_RESENA_USUARIO" FOREIGN KEY ("USUARIO_ID")
	  REFERENCES "CHAPINMARKET"."USUARIOS" ("ID") ENABLE;
--------------------------------------------------------
--  Ref Constraints for Table TARJETAS
--------------------------------------------------------

  ALTER TABLE "CHAPINMARKET"."TARJETAS" ADD CONSTRAINT "FK_TARJETAS_USUARIO" FOREIGN KEY ("USUARIO_ID")
	  REFERENCES "CHAPINMARKET"."USUARIOS" ("ID") ENABLE;
--------------------------------------------------------
--  Ref Constraints for Table TRANSACCIONES
--------------------------------------------------------

  ALTER TABLE "CHAPINMARKET"."TRANSACCIONES" ADD CONSTRAINT "FK_TRANS_PEDIDO" FOREIGN KEY ("PEDIDO_ID")
	  REFERENCES "CHAPINMARKET"."PEDIDOS" ("ID") ENABLE;
  ALTER TABLE "CHAPINMARKET"."TRANSACCIONES" ADD CONSTRAINT "FK_TRANS_TARJETA" FOREIGN KEY ("TARJETA_ID")
	  REFERENCES "CHAPINMARKET"."TARJETAS" ("ID") ENABLE;
