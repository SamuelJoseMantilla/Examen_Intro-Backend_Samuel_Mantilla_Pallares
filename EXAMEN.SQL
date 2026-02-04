
-- TABLAS MAESTRAS

CREATE TABLE autor (
    id_autor INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL
);

CREATE TABLE categoria (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nombre_categoria VARCHAR(100) NOT NULL
);

CREATE TABLE editorial (
    id_editorial INT AUTO_INCREMENT PRIMARY KEY,
    nombre_editorial VARCHAR(150) NOT NULL
);

CREATE TABLE fecha_publicacion (
    id_fecha INT AUTO_INCREMENT PRIMARY KEY,
    fecha_publicacion DATE NOT NULL
);

-- LIBRO

CREATE TABLE libro (
    isbn VARCHAR(20) PRIMARY KEY,
    titulo VARCHAR(200) NOT NULL,
    id_autor INT NOT NULL,
    id_categoria INT NOT NULL,
    id_editorial INT NOT NULL,
    id_fecha INT NOT NULL,
    FOREIGN KEY (id_autor) REFERENCES autor(id_autor),
    FOREIGN KEY (id_categoria) REFERENCES categoria(id_categoria),
    FOREIGN KEY (id_editorial) REFERENCES editorial(id_editorial),
    FOREIGN KEY (id_fecha) REFERENCES fecha_publicacion(id_fecha)
);

-- INVENTARIO

CREATE TABLE stock (
    id_stock INT AUTO_INCREMENT PRIMARY KEY,
    cantidad INT NOT NULL
);

CREATE TABLE precio (
    id_precio INT AUTO_INCREMENT PRIMARY KEY,
    valor DECIMAL(10,2) NOT NULL
);

-- CLIENTES

CREATE TABLE cliente (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    correo VARCHAR(150) NOT NULL,
    direccion VARCHAR(200),
    telefono VARCHAR(20)
);


-- PAGOS

CREATE TABLE metodo_pago (
    id_pago INT AUTO_INCREMENT PRIMARY KEY,
    metodo_pago VARCHAR(100) NOT NULL
);

CREATE TABLE monto (
    id_monto INT AUTO_INCREMENT PRIMARY KEY,
    valor DECIMAL(10,2) NOT NULL
);

-- TRANSACCIONES

CREATE TABLE transaccion (
    id_transaccion INT AUTO_INCREMENT PRIMARY KEY,
    id_monto INT NOT NULL,
    id_pago INT NOT NULL,
    id_cliente INT NOT NULL,
    FOREIGN KEY (id_monto) REFERENCES monto(id_monto),
    FOREIGN KEY (id_pago) REFERENCES metodo_pago(id_pago),
    FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente)
);

-- PEDIDOS

CREATE TABLE pedido (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    isbn VARCHAR(20) NOT NULL,
    id_stock INT NOT NULL,
    id_precio INT NOT NULL,
    id_cliente INT NOT NULL,
    FOREIGN KEY (isbn) REFERENCES libro(isbn),
    FOREIGN KEY (id_stock) REFERENCES stock(id_stock),
    FOREIGN KEY (id_precio) REFERENCES precio(id_precio),
    FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente)
);
