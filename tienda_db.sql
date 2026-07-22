-- Estructura de la Base de Datos para Tienda Virtual Básica

CREATE TABLE Usuarios (
    id_usuario INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(100) UNIQUE NOT NULL,
    contrasena_hash VARCHAR(255) NOT NULL,
    fecha_registro DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Productos (
    id_producto INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(150) NOT NULL,
    descripcion TEXT,
    precio DECIMAL(10, 2) NOT NULL,
    stock INT NOT NULL,
    estado VARCHAR(20) DEFAULT 'Activo'
);

-- Inserción de datos iniciales del catálogo (Los mismos del Prototipo)
INSERT INTO Productos (nombre, precio, stock) VALUES 
('Camiseta Negra', 15.00, 10),
('Zapatos Deportivos', 45.50, 5),
('Gorra Básica', 10.00, 20),
('Pantalón Jean', 30.00, 8);
