# Bembos – Gestión de Sucursales (JSP + Servlets + DAO + Bootstrap)

## Requisitos
- JDK 17 o superior
- Apache Tomcat 10.1+ (usa `jakarta.*`)
- MySQL 8
- NetBeans / IntelliJ / Eclipse con soporte Maven

## Pasos para ejecutar
1. Ejecuta `sql/bd_bembos.sql` en MySQL (crea la BD `bd_bembos`, la tabla `sucursal` y 3 registros de prueba).
2. Revisa usuario y clave en `src/main/java/pe/bembos/config/Conexion.java`.
3. Abre el proyecto como proyecto Maven, configura Tomcat 10 y ejecútalo.
4. Ingresa a `http://localhost:8080/bembos-sucursales/`

## Estructura (MVC + DAO)
```
src/main/java/pe/bembos/
├── config/Conexion.java            → conexión JDBC
├── model/Sucursal.java             → entidad (JavaBean)
├── dao/SucursalDAO.java            → interfaz DAO
├── dao/impl/SucursalDAOImpl.java   → implementación JDBC (PreparedStatement)
├── util/ValidadorSucursal.java     → validaciones del lado del servidor
└── controller/SucursalServlet.java → controlador (/sucursales)

src/main/webapp/
├── index.jsp                       → redirige a /sucursales
├── css/estilos.css
└── WEB-INF/views/
    ├── includes/header.jsp, footer.jsp   → plantilla Bootstrap 5
    └── sucursal/listar.jsp, registrar.jsp
```

## Rutas del controlador
| Método | URL                          | Acción                          |
|--------|------------------------------|---------------------------------|
| GET    | `/sucursales`                | Listar sucursales               |
| GET    | `/sucursales?accion=nuevo`   | Mostrar formulario de registro  |
| POST   | `/sucursales`                | Validar y registrar             |

## Validaciones
Doble validación: en el navegador (Bootstrap 5 + HTML5) y en el servidor (`ValidadorSucursal`).

| Campo            | Regla                                                         |
|------------------|---------------------------------------------------------------|
| Nombre           | Requerido, máx. 100, no repetido en la BD                     |
| Región           | Requerido, debe ser una de las 25 regiones del Perú           |
| Provincia        | Requerido, máx. 50                                            |
| Distrito         | Requerido, máx. 50                                            |
| Dirección        | Requerido, máx. 150                                           |
| Fecha registro   | Requerido, tomado del sistema (`LocalDate.now()` en el Servlet) |
| Gerente          | Requerido, solo letras, mín. 3                                |
| DNI gerente      | Requerido, exactamente 8 dígitos                              |
| Estado           | `true` = Abierto, `false` = Cerrado                           |

## Si usas Tomcat 9 (javax)
Cambia `jakarta.servlet` por `javax.servlet` en el Servlet, usa `javax.servlet-api 4.0.1` y JSTL 1.2 en el `pom.xml`,
y en los JSP reemplaza `uri="jakarta.tags.core"` por `uri="http://java.sun.com/jsp/jstl/core"`
(y `jakarta.tags.functions` por `http://java.sun.com/jsp/jstl/functions`).
