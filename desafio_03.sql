-- DESAFÍO 3 - CONSULTAS EN MÚLTIPLES TABLAS
-- Autor: Juan Pablo Argüello
-- Motor: PostgreSQL

-- 1. Setup: creación de la base de datos, tablas y registros.
-- En psql, ejecutar conectado inicialmente a la base postgres.
-- En pgAdmin, ejecutar primero solo CREATE DATABASE y, después,
-- abrir Query Tool en la nueva base y ejecutar desde CREATE TABLE.
-- El comando \c es exclusivo de psql: no ejecutarlo en Query Tool.

CREATE DATABASE desafio3_juan_arguello_483;

\c desafio3_juan_arguello_483

-- Creación de la tabla usuarios
CREATE TABLE usuarios (
    id SERIAL PRIMARY KEY, email VARCHAR(100) NOT NULL UNIQUE, nombre VARCHAR(100) NOT NULL, apellido VARCHAR(100) NOT NULL, rol VARCHAR(50) NOT NULL );

-- Creación de la tabla posts
CREATE TABLE posts (
    id BIGSERIAL PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    contenido TEXT NOT NULL,
    fecha_creacion TIMESTAMP NOT NULL,
    fecha_actualizacion TIMESTAMP NOT NULL,
    destacado BOOLEAN NOT NULL DEFAULT FALSE,
    usuario_id BIGINT REFERENCES usuarios(id)
);

-- Creación de la tabla comentarios
CREATE TABLE comentarios (
    id BIGSERIAL PRIMARY KEY,
    contenido TEXT NOT NULL,
    fecha_creacion TIMESTAMP NOT NULL,
    usuario_id BIGINT NOT NULL REFERENCES usuarios(id),
    post_id BIGINT NOT NULL REFERENCES posts(id)
);

-- Ingreso de 5 usuarios (el primero es administrador)
INSERT INTO usuarios (email, nombre, apellido, rol)
VALUES
    ('juan@example.com', 'Juan', 'Argüello', 'administrador'),
    ('ana@example.com', 'Ana', 'Gómez', 'usuario'),
    ('lucas@example.com', 'Lucas', 'Pérez', 'usuario'),
    ('maria@example.com', 'María', 'López', 'usuario'),
    ('pedro@example.com', 'Pedro', 'García', 'usuario');

-- Ingreso de 5 posts (los primeros dos son del administrador; los posts 3 y 4 pertenecen a Ana, y el quinto no tiene autor)
INSERT INTO posts (titulo, contenido, fecha_creacion, fecha_actualizacion, destacado, usuario_id)
VALUES
    ('Introducción a SQL', 'Conceptos básicos de bases de datos.', '2026-12-01 09:00:00', '2026-12-01 10:00:00', TRUE, 1),
    ('Consultas agrupadas', 'Uso de GROUP BY y funciones de agregación.', '2026-12-02 10:00:00', '2026-12-02 11:00:00', TRUE, 1),
    ('Relaciones entre tablas', 'Claves primarias y foráneas.', '2026-12-03 11:00:00', '2026-12-03 11:30:00', FALSE, 2),
    ('Consultas con JOIN', 'Cómo combinar tablas en PostgreSQL.', '2026-12-04 12:00:00', '2026-12-04 13:00:00', FALSE, 2),
    ('Novedades del blog', 'Próximas publicaciones de tecnología.', '2026-12-05 14:00:00', '2026-12-05 14:30:00', FALSE, NULL);

-- Ingreso de 5 comentarios
INSERT INTO comentarios (contenido, fecha_creacion, usuario_id, post_id)
VALUES
    ('Bienvenidos al blog.', '2026-12-01 12:00:00', 1, 1),
    ('Muy buena introducción.', '2026-12-01 13:00:00', 2, 1),
    ('Excelente explicación.', '2026-12-01 14:00:00', 3, 1),
    ('Gracias por participar.', '2026-12-02 12:00:00', 1, 2),
    ('Me sirvió el ejemplo de GROUP BY.', '2026-12-02 13:00:00', 2, 2);


-- 2. Cruzar usuarios y posts: nombre, email, título y contenido.
SELECT u.nombre, u.email, p.titulo, p.contenido
FROM usuarios u
INNER JOIN posts p ON u.id = p.usuario_id
ORDER BY p.id;


-- 3. Mostrar el id, título y contenido de los posts de los administradores.
SELECT p.id, p.titulo, p.contenido
FROM posts p
INNER JOIN usuarios u ON p.usuario_id = u.id
WHERE u.rol = 'administrador'
ORDER BY p.id;


-- 4. Contar los posts de cada usuario, incluyendo a quienes no tienen posts.
SELECT u.id, u.email, COUNT(p.id) AS cantidad_posts
FROM usuarios u
LEFT JOIN posts p ON u.id = p.usuario_id
GROUP BY u.id, u.email
ORDER BY u.id;


-- 5. Mostrar un solo email del usuario que ha creado más posts. En caso de empate, se elige al usuario con menor id.
SELECT u.email
FROM usuarios u
INNER JOIN posts p ON u.id = p.usuario_id
GROUP BY u.id, u.email
ORDER BY COUNT(p.id) DESC, u.id ASC
LIMIT 1;


-- 6. Mostrar la fecha del último post de cada usuario.
SELECT u.id, u.email, MAX(p.fecha_creacion) AS ultimo_post
FROM usuarios u
LEFT JOIN posts p ON u.id = p.usuario_id
GROUP BY u.id, u.email
ORDER BY u.id;


-- 7. Mostrar el título y contenido del post con más comentarios. En caso de empate, se elige el post con menor id.
SELECT p.titulo, p.contenido
FROM posts p
LEFT JOIN comentarios c ON p.id = c.post_id
GROUP BY p.id, p.titulo, p.contenido
ORDER BY COUNT(c.id) DESC, p.id ASC
LIMIT 1;


-- 8. Mostrar los posts, sus comentarios y el email de cada comentarista.LEFT JOIN conserva también los posts que no tienen comentarios.
SELECT p.titulo, p.contenido,
       c.contenido AS contenido_comentario,
       u.email AS email_comentarista
FROM posts p
LEFT JOIN comentarios c ON p.id = c.post_id
LEFT JOIN usuarios u ON c.usuario_id = u.id
ORDER BY p.id, c.id;


-- 9. Mostrar el contenido del último comentario de cada usuario. En caso de igualdad de fechas, se toma el comentario con mayor id.
SELECT u.id, u.email, c.contenido AS ultimo_comentario
FROM usuarios u
LEFT JOIN comentarios c ON c.id = (
    SELECT c2.id
    FROM comentarios c2
    WHERE c2.usuario_id = u.id
    ORDER BY c2.fecha_creacion DESC, c2.id DESC
    LIMIT 1
)
ORDER BY u.id;


-- 10. Mostrar los emails de los usuarios sin comentarios.
SELECT u.email FROM usuarios u LEFT JOIN comentarios c ON u.id = c.usuario_id GROUP BY u.id, u.email HAVING COUNT(c.id) = 0 ORDER BY u.id;
