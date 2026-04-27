CREATE TABLE libros (
    id_libro SERIAL PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    precio NUMERIC(10,2) NOT NULL,
    existencia INTEGER NOT NULL
);

CREATE TABLE autores_libros (
    id_autor INTEGER NOT NULL REFERENCES autores(id_autor) ON DELETE CASCADE,
    id_libro INTEGER NOT NULL REFERENCES libros(id_libro) ON DELETE CASCADE,
    PRIMARY KEY (id_autor, id_libro)
);

ALTER TABLE libros ADD COLUMN fecha_publicacion DATE;

ALTER TABLE libros ADD CONSTRAINT precio_positivo CHECK (precio > 0);

INSERT INTO autores (nombre, nacionalidad, nacimiento, fallecido) VALUES
    ('Gabriel Garcia Marquez', 'Colombiana', '1927-03-06', TRUE),
    ('Mario Vargas Llosa', 'Peruana', '1936-03-28', FALSE),
    ('Jorge Luis Borges', 'Argentina', '1899-08-24', TRUE),
    ('Isabel Allende', 'Chilena', '1942-08-02', FALSE),
    ('Julio Cortazar', 'Argentina', '1914-08-26', TRUE);

INSERT INTO libros (titulo, precio, existencia, fecha_publicacion) VALUES
    ('Cien anos de soledad', 250.00, 10, '1967-05-30'),
    ('La ciudad y los perros', 180.50, 5, '1963-10-01'),
    ('Ficciones', 200.00, 8, '1944-01-01'),
    ('La casa de los espiritus', 220.75, 12, '1982-01-01'),
    ('Rayuela', 300.00, 3, '1963-06-28');

INSERT INTO autores_libros (id_autor, id_libro) VALUES
    (1, 1),
    (2, 2),
    (3, 3),
    (4, 4),
    (5, 5),
    (2, 5);

UPDATE libros
SET precio = precio * 1.10
WHERE id_libro IN (SELECT id_libro FROM autores_libros WHERE id_autor = 2);

UPDATE libros SET existencia = 0 WHERE id_libro = 5;

DELETE FROM libros WHERE existencia = 0;

SELECT a.id_autor, a.nombre, a.nacionalidad, a.nacimiento, a.fallecido,
       l.id_libro, l.titulo, l.precio, l.existencia, l.fecha_publicacion
FROM autores a
JOIN autores_libros al ON a.id_autor = al.id_autor
JOIN libros l ON al.id_libro = l.id_libro;

SELECT DISTINCT l.id_libro, l.titulo, l.precio, l.existencia, l.fecha_publicacion
FROM libros l
JOIN autores_libros al ON l.id_libro = al.id_libro
JOIN autores a ON al.id_autor = a.id_autor
WHERE a.fallecido = TRUE;
