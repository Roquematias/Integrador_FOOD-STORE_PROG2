# TPI - Sistema de Pedidos (Food Store)
**Carrera:** Tecnicatura Universitaria en Programación  
**Institución:** UTN FRM (Facultad Regional Mendoza)  
**Alumno:** Matías Mercado

---

##Enlace al Video Demostrativo
https://drive.google.com/drive/folders/1q7fE5Ublax79e9D3JnKXvZhfOn2RDxaM?usp=sharing

---

## Requisitos de Ejecución

### 1. Base de Datos (MySQL)
1. Abrir **phpMyAdmin** o su gestor MySQL local.
2. Crear una base de datos llamada `food_store` o ejecutar directamente el script completo que se encuentra en la raíz del proyecto bajo el nombre de `schema.sql`. El archivo incluye las tablas estructuradas con sus respectivas restricciones de claves foráneas y datos de prueba iniciales.

### 2. Configuración de Conexión en Java
La configuración de la persistencia JDBC se encuentra centralizada en el paquete:
`src/main/java/config/conexion_db.java`

*Asegúrese de verificar que el usuario (`root`) y la contraseña coincidan con su entorno local de MySQL.*

### 3. Compilación y Ejecución
El proyecto está gestionado con **Maven**.
1. Importar el proyecto en su IDE de preferencia (IntelliJ IDEA recomendado).
2. Dejar que Maven descargue las dependencias necesarias (`mysql-connector-j`).
3. Ejecutar la clase `Main.java` ubicada en `src/main/java/Main.java`.

---

## Estructura de Arquitectura y Patrones Aplicados
* **`entities`**: Clases de dominio del sistema con herencia de una clase base.
* **`enums`**: Estados de pedidos, roles de usuario y formas de pago tipadas.
* **`dao`**: Patrón Data Access Object para el aislamiento completo de la lógica de persistencia.
* **`exception`**: Gestión de excepciones personalizadas para el control robusto de errores de negocio.
* **Transacciones de Negocio:** Implementación de bloques transaccionales (`commit` y `rollback`) para resguardar la consistencia física del stock y la generación de facturas en relaciones estrictas **1 a 1**.