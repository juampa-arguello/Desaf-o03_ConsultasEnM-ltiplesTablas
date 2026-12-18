# Desafío 3 - Consultas en múltiples tablas

**Desafío Latam** | Estudiante: Juan Pablo Argüello

## Descripción

Desarrollo del tercer desafío del módulo de SQL utilizando PostgreSQL. El objetivo es relacionar la información de usuarios, publicaciones y comentarios para realizar consultas sobre múltiples tablas.

La base de datos contiene 5 usuarios, 5 posts y 5 comentarios, con los datos de ejemplo y las relaciones solicitadas en la consigna.

## Modelo de datos

- **Usuarios:** id, email, nombre, apellido y rol.
- **Posts:** id, título, contenido, fecha de creación, fecha de actualización, destacado y usuario_id.
- **Comentarios:** id, contenido, fecha de creación, usuario_id y post_id.

Un usuario puede escribir varios posts y comentarios. Cada post puede tener varios comentarios. Se permite que un post no tenga autor asignado.

## Requerimientos

1. Crear la base de datos, las tres tablas e insertar los registros.
2. Cruzar usuarios y posts para mostrar nombre, email, título y contenido.
3. Mostrar los posts de los administradores.
4. Contar la cantidad de posts por usuario.
5. Obtener el email del usuario con más posts.
6. Obtener la fecha del último post de cada usuario.
7. Identificar el post con más comentarios.
8. Mostrar los posts, comentarios y emails de quienes comentaron.
9. Mostrar el contenido del último comentario de cada usuario.
10. Obtener los emails de los usuarios que no han escrito comentarios.

## Tecnologías y conceptos utilizados

- PostgreSQL
- SQL
- pgAdmin 4 y SQL Shell (psql)
- Claves primarias y foráneas.
- `INNER JOIN` y `LEFT JOIN`.
- `COUNT`, `MAX`, `GROUP BY` y `HAVING`.
- `WHERE`, `ORDER BY`, `LIMIT` y subconsultas.

## Archivo del proyecto

- [desafio_03.sql](./desafio_03.sql): script completo con la creación de la base, las tablas, los registros y las consultas de los 10 requerimientos.

## Cómo ejecutar el desafío

La base de datos se llama `desafio3_juan_arguello_483`.

### Desde pgAdmin 4

1. Conectarse al servidor PostgreSQL y abrir Query Tool en la base de mantenimiento `postgres`.
2. Abrir el archivo [desafio_03.sql](./desafio_03.sql) y ejecutar únicamente la instrucción `CREATE DATABASE`.
3. Actualizar las bases de datos y abrir Query Tool sobre la base recién creada.
4. Ejecutar desde la instrucción `CREATE TABLE usuarios` en adelante (sin ejecutar el comando `\c`, exclusivo de psql).
5. Ejecutar cada consulta por separado para verificar los resultados.

### Desde psql

Desde la terminal, con un usuario autorizado para crear bases de datos, ingresar en la misma carpeta que los archivos y ejecutar:

```bash
psql -U postgres -d postgres -v ON_ERROR_STOP=1 -f desafio_03.sql
```

El script crea la base de datos y se conecta a ella utilizando el comando `\c`. Ejecutarlo una sola vez sobre una instalación donde la base todavía no exista.

## Resultados principales

| Indicador | Resultado |
| --- | --- |
| Usuarios | 5 |
| Posts | 5 |
| Comentarios | 5 |
| Posts del administrador | 2 |
| Post con más comentarios | Introducción a SQL (3 comentarios) |
| Usuarios sin comentarios | María y Pedro |

Cuando hay un empate en la cantidad de posts o comentarios, se toma el menor identificador para obtener un resultado único. Los usuarios sin publicaciones o comentarios se conservan cuando se solicita información de cada usuario.

