# Proyecto E-Commerce - Módulo 5

## Descripción general de la base de datos

Esta base de datos la hice para simular una tienda online. Está pensada en PostgreSQL y tiene 6 tablas que se relacionan entre sí:

- **usuarios**: Guarda los datos de los usuarios (nombre, email) y tiene un campo `es_admin` para saber si el usuario es administrador o no.

- **categorias**: Tiene las categorías de los productos, como Electrónica, Ropa, Hogar, etc.

- **productos**: Acá van todos los productos con su nombre, descripción, precio y la categoría a la que pertenecen (se relaciona con `categorias` por llave foránea).

- **stock_productos**: Controla cuántas unidades hay disponibles de cada producto. Tiene una relación 1 a 1 con `productos`.

- **pedidos**: Registra las compras que hacen los usuarios. Cada pedido tiene fecha, total y se asocia a un usuario por llave foránea.

- **detalle_pedidos**: Es la tabla intermedia que dice qué productos lleva cada pedido, cuántas unidades y a qué precio se compraron. Se relaciona con `pedidos` y con `productos`.

Usé restricciones `CHECK` para que no se puedan meter precios negativos, cantidades menores a 0, etc. También puse `UNIQUE` en el email de los usuarios para que no se repitan.

adjunto imagen del modelo entidad relacion 

![Modelo entidad Relacion](imagenes/modelo%20entidad%20-%20relacion.jpg)

## Orden de ejecución de los scripts

Los scripts se tienen que ejecutar en este orden porque cada uno depende del anterior:

1. **schema.sql** → Primero este, porque crea todas las tablas y las relaciones. Sin esto no existe nada en la base de datos.

2. **seed.sql** → Segundo, porque inserta los datos de prueba (5 categorías, 10 productos, 6 usuarios, stock y 3 pedidos con sus detalles). Si no se crean las tablas antes, va a tirar error.

3. **queries.sql** → Tercero, acá están las consultas para probar que todo funcione bien (listar productos, buscar por nombre, filtrar por categoría, ver detalles de pedidos, calcular totales y ver stock bajo).

4. **transaction.sql** → Al final, porque simula una compra completa usando transacciones (`BEGIN` / `COMMIT`) para que si algo falla no queden datos a medias.

## Evidencia de ejecución de algunas consultas

![Evidencia 1 - Creacion de tablas](imagenes/evidencia%201.jpg)

![Evidencia 2 - Insercion de datos](imagenes/evidencia%202.jpg)

![Evidencia 3 - Mostrando tabla usuarios, evidenciando que si se insertaron los datos](imagenes/evidencia%203.jpg)

![Evidencia 4 - Mostrando tabla productos, evidenciando que si se insertaron datos](imagenes/evidencia%204.jpg)

![Evidencia 5 - Mostrando consulta, demostrando que en productos y stock tambien se crearon](imagenes/evidencia%205.jpg)

![Evidencia 6 - Evidencia de las queries pedidas en la evaluacion ](imagenes/evidencia%206.jpg)

![Evidencia 7 - Otra evidencia de la ejecucion de las queries](imagenes/evidencia%207.jpg)

![Evidencia 8 - Evidencia de la operacion transaccional](imagenes/evidencia%208.jpg)

![Evidencia 9 - Consulta para evidencia que si se realizo la operacion transaccional](imagenes/evidencia%209.jpg)



## Autor
Nicolas Aravena Cruces 
para evaluacion de portafolio modulo 5 - Ecommerce del curso Desarrollo de Aplicaciones FullStack Python de Talento Digital 


## Link Repositorio 

