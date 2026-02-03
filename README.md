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

Los scripts del proyecto deben ejecutarse en el siguiente orden, ya que cada uno depende del resultado del anterior. Respetar esta secuencia es fundamental para asegurar la correcta creación, carga y validación de la base de datos del sistema e-commerce.

1. **schema.sql**

Este script debe ejecutarse en primer lugar, ya que se encarga de crear toda la estructura de la base de datos. Incluye la creación de las tablas, la definición de claves primarias y el establecimiento de las relaciones entre las distintas entidades mediante claves foráneas.
Sin este script, la base de datos no contiene ninguna estructura y no es posible insertar ni consultar datos.

2. **seed.sql**

Este script se ejecuta en segundo lugar y tiene como objetivo insertar datos de prueba en la base de datos. Contiene registros de ejemplo como categorías, productos, usuarios, stock inicial y pedidos con sus respectivos detalles.
Este script depende directamente de schema.sql, ya que las tablas deben existir previamente para que la inserción de datos sea exitosa.

3. **queries.sql**

El tercer script contiene un conjunto de consultas diseñadas para verificar el correcto funcionamiento del modelo de datos. A través de estas consultas se pueden listar productos, consultar stock disponible, filtrar productos por categoría, visualizar pedidos con sus productos asociados, calcular totales y detectar productos con bajo stock.
Este script permite validar que las relaciones entre las tablas estén correctamente implementadas.

4. **transaction.sql**

Este script debe ejecutarse al final, ya que simula una operación real del sistema: el registro de una compra completa. Incluye la creación de un pedido, el registro de los productos comprados, la actualización del stock y el cálculo del total del pedido.
La operación se ejecuta de manera transaccional utilizando BEGIN y COMMIT, lo que garantiza la consistencia de los datos y evita que queden registros incompletos en caso de error.

## Evidencia de ejecución de algunas consultas

### Evidencia 1 - Creacion de tablas
![Evidencia 1 - Creacion de tablas](imagenes/evidencia%201.jpg)

### Evidencia 2 - Insercion de datos
![Evidencia 2 - Insercion de datos](imagenes/evidencia%202.jpg)

### Evidencia 3 - Mostrando tabla usuarios, evidenciando que si se insertaron los datos
![Evidencia 3 - Mostrando tabla usuarios, evidenciando que si se insertaron los datos](imagenes/evidencia%203.jpg)

### Evidencia 4 - Mostrando tabla productos, evidenciando que si se insertaron datos
![Evidencia 4 - Mostrando tabla productos, evidenciando que si se insertaron datos](imagenes/evidencia%204.jpg)

### Evidencia 5 - Mostrando consulta, demostrando que en productos y stock tambien se crearon
![Evidencia 5 - Mostrando consulta, demostrando que en productos y stock tambien se crearon](imagenes/evidencia%205.jpg)

### Evidencia 6 - Evidencia de las queries pedidas en la evaluacion
![Evidencia 6 - Evidencia de las queries pedidas en la evaluacion](imagenes/evidencia%206.jpg)

### Evidencia 7 - Otra evidencia de la ejecucion de las queries
![Evidencia 7 - Otra evidencia de la ejecucion de las queries](imagenes/evidencia%207.jpg)

### Evidencia 8 - Evidencia de la operacion transaccional
![Evidencia 8 - Evidencia de la operacion transaccional](imagenes/evidencia%208.jpg)

### Evidencia 9 - Consulta para evidenciar que si se realizo la operacion transaccional
![Evidencia 9 - Consulta para evidencia que si se realizo la operacion transaccional](imagenes/evidencia%209.jpg)



## Autor

**Nicolas Aravena Cruces**

Evaluacion de portafolio modulo 5 - Ecommerce del curso Desarrollo de Aplicaciones FullStack Python de Talento Digital


## Link Repositorio

[https://github.com/NicoAravena95/Modulo_5_Ecommerce_Bdd](https://github.com/NicoAravena95/Modulo_5_Ecommerce_Bdd)