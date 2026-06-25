DROP DATABASE IF EXISTS tienda;

CREATE DATABASE tienda;
USE tienda;

CREATE TABLE productos (
    codigo INT PRIMARY KEY,
    nombre VARCHAR(100),
    precio DECIMAL(10,2),
    fecha_alta DATE
);

INSERT INTO productos (codigo, nombre, precio, fecha_alta) VALUES
(1, 'Remera Deportiva', 35000.00, '2026-01-10'),
(2, 'Zapatillas Urbanas', 120000.00, '2026-01-15'),
(3, 'Jeans', 65000.00, '2026-02-01'),
(4, 'Campera de Cuero', 180000.00, '2026-01-20'),
(5, 'Silla de Madera', 85000.00, '2026-02-09'),
(6, 'Gorra Deportiva', 18000.00, '2026-05-15'),
(7, 'Mochila Escolar', 55000.00, '2026-04-12'),
(8, 'Smart TV 50 Pulgadas', 950000.00, '2026-01-01'),
(9, 'Perfume Importado', 125000.00, '2026-06-15'),
(10, 'Reloj Inteligente', 210000.00, '2026-05-21');

SELECT * FROM productos
WHERE nombre = 'Jeans';