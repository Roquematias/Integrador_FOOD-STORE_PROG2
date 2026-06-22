CREATE DATABASE IF NOT EXISTS food_store;
USE food_store;

CREATE TABLE IF NOT EXISTS categoria (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    eliminado TINYINT(1) DEFAULT 0
);

CREATE TABLE IF NOT EXISTS producto (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    precio DOUBLE NOT NULL,
    stock INT NOT NULL,
    categoria_id BIGINT,
    eliminado TINYINT(1) DEFAULT 0,
    CONSTRAINT fk_producto_categoria FOREIGN KEY (categoria_id) REFERENCES categoria(id)
);

CREATE TABLE IF NOT EXISTS usuario (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    celular VARCHAR(50),
    rol VARCHAR(30) NOT NULL,
    eliminado TINYINT(1) DEFAULT 0
);

CREATE TABLE IF NOT EXISTS factura (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nro_comprobante VARCHAR(50) NOT NULL,
    fecha_emision DATE NOT NULL,
    eliminado TINYINT(1) DEFAULT 0
);

CREATE TABLE IF NOT EXISTS pedido (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    usuario_id BIGINT,
    factura_id BIGINT UNIQUE,
    fecha DATE NOT NULL,
    total DOUBLE NOT NULL,
    estado VARCHAR(30) NOT NULL,
    eliminado TINYINT(1) DEFAULT 0,
    CONSTRAINT fk_pedido_usuario FOREIGN KEY (usuario_id) REFERENCES usuario(id),
    CONSTRAINT fk_pedido_factura FOREIGN KEY (factura_id) REFERENCES factura(id)
);

CREATE TABLE IF NOT EXISTS detalle_pedido (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    pedido_id BIGINT,
    producto_id BIGINT,
    cantidad INT NOT NULL,
    precio_unitario DOUBLE NOT NULL,
    CONSTRAINT fk_detalle_pedido FOREIGN KEY (pedido_id) REFERENCES pedido(id),
    CONSTRAINT fk_detalle_producto FOREIGN KEY (producto_id) REFERENCES producto(id)
);

INSERT INTO categoria (id, nombre, eliminado) VALUES (1, 'Hamburguesas', 0);
INSERT INTO producto (id, nombre, precio, stock, categoria_id, eliminado) VALUES (4, 'Hamburgesa Doble', 500.0, 5, 1, 0);
INSERT INTO usuario (id, nombre, apellido, email, celular, rol, eliminado) VALUES (4, 'Matías', 'Mercado', 'matias@email.com', '2634XXXXXX', 'CLIENTE', 0);