
CREATE DATABASE IF NOT EXISTS biblioteca;


USE biblioteca;


DROP TABLE IF EXISTS prestamos;
DROP TABLE IF EXISTS libros;
DROP TABLE IF EXISTS socios;


CREATE TABLE socios (
    codigo_socio INT AUTO_INCREMENT PRIMARY KEY,
    dni VARCHAR(15) NOT NULL,
    nombre VARCHAR(50) NOT NULL,
    apellidos VARCHAR(50) NOT NULL,
    direccion VARCHAR(50),
    telefono VARCHAR(20)
);


CREATE TABLE libros (
    codigo_libro INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(50) NOT NULL,
    autor VARCHAR(50) NOT NULL,
    editorial VARCHAR(50),
    anio_escritura INT,
    anio_edicion INT,
    deteriorado BOOLEAN DEFAULT FALSE
);

CREATE TABLE prestamos (
    codigo_prestamo INT AUTO_INCREMENT PRIMARY KEY,
    codigo_socio INT NOT NULL,
    codigo_libro INT NOT NULL,
    fecha_prestamo DATE NOT NULL,
    fecha_tope_devolucion DATE NOT NULL,
    fecha_devolucion_real DATE,
    CONSTRAINT fk_socio
        FOREIGN KEY (codigo_socio)
        REFERENCES socios(codigo_socio),
    CONSTRAINT fk_libro
        FOREIGN KEY (codigo_libro)
        REFERENCES libros(codigo_libro)
);
INSERT INTO socios (dni, nombre, apellidos, direccion, telefono) VALUES
('40111222', 'Juan', 'Pérez', 'Av. San Martín 123', '1122334455'),
('38555444', 'María', 'Gómez', 'Belgrano 456', '1166778899'),
('42333666', 'Carlos', 'López', 'Mitre 789', '1199887766'),
('41222333', 'Lucía', 'Fernández', 'Rivadavia 321', '1144556677'),
('39888777', 'Martín', 'Rodríguez', 'Sarmiento 654', '1177889900');
INSERT INTO libros (titulo, autor, editorial, anio_escritura, anio_edicion, deteriorado) VALUES
('Don Quijote de la Mancha', 'Miguel de Cervantes', 'Planeta', 1605, 2020, FALSE),
('Cien años de soledad', 'Gabriel García Márquez', 'Sudamericana', 1967, 2018, FALSE),
('El Principito', 'Antoine de Saint-Exupéry', 'Emecé', 1943, 2015, TRUE),
('Harry Potter y la piedra filosofal', 'J. K. Rowling', 'Salamandra', 1997, 2020, FALSE),
('El señor de los anillos', 'J. R. R. Tolkien', 'Minotauro', 1954, 2018, TRUE);
INSERT INTO prestamos
(codigo_socio, codigo_libro, fecha_prestamo, fecha_tope_devolucion, fecha_devolucion_real)
VALUES
(1, 1, '2026-06-01', '2026-06-16', '2026-06-12'),
(2, 2, '2026-06-10', '2026-06-25', NULL),
(3, 3, '2026-06-15', '2026-06-30', '2026-06-25'),
(4, 4, '2026-07-01', '2026-07-16', '2026-07-10'),
(5, 5, '2026-07-05', '2026-07-20', NULL);
SELECT * FROM socios;
SELECT * FROM libros;
SELECT * FROM prestamos;

