# SIC – Sistema de Información y Comunicación (Arista Colombia)

Aplicación web en Laravel para la gestión del personal: autenticación y seguridad,
administración del sistema, solicitudes del colaborador, vinculación y retiro.
Proyecto SENA.

## Estado actual

| Módulo | Estado |
|---|---|
| Inicio y cierre de sesión, bloqueo a los 3 intentos fallidos | Hecho (sin código 2FA) |
| Control de acceso por rol (middleware `rol`) | Hecho |
| Gestión de roles, usuarios y cargos | Hecho |
| Tipos de solicitud, parámetros | Pendiente |
| Perfil, solicitudes, aprobaciones, personal, novedades, notificaciones | Pendiente |

## Requisitos

- PHP 8.2 o superior con la extensión `pdo_mysql` (probado con PHP 8.5)
- Composer
- MySQL 8 (o MariaDB 10.4 o superior)
- Un cliente SQL, por ejemplo DBeaver
- Git

## Puesta en marcha

1. Clonar el repositorio y entrar a la carpeta:

   ```bash
   git clone https://github.com/jeineraviles0917-crypto/SIC_APP.git
   cd SIC_APP
   ```

2. Instalar dependencias y crear el archivo de entorno:

   ```bash
   composer install
   copy .env.example .env
   php artisan key:generate
   ```

3. Crear la base de datos y un usuario propio para la aplicación (como `root`):

   ```sql
   CREATE DATABASE bd_sic CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
   CREATE USER 'sic_app'@'localhost' IDENTIFIED BY 'una_clave_segura';
   GRANT ALL PRIVILEGES ON bd_sic.* TO 'sic_app'@'localhost';
   ```

4. Escribir esa clave en `DB_PASSWORD` del archivo `.env` (nunca se sube a Git).

5. Cargar la base de datos con un usuario administrador (`root`), **no** con `sic_app`,
   porque el dump crea procedimientos con `DEFINER=root@localhost`.
   Ejecutar **en este orden** sobre `bd_sic` (en DBeaver: elegir `bd_sic` en la barra
   superior y pulsar `Alt + X`):

   1. `database/sql/000_bd_sic_base.sql`: **borra y recrea** las tablas (16 tablas, 42 procedimientos)
   2. `database/sql/001_rol_colaborador.sql`: el rol "Empleado" pasa a "Colaborador"
   3. `database/sql/002_t_notificaciones.sql`: crea la tabla de notificaciones (17 tablas en total)

6. Asignar la contraseña de desarrollo a los usuarios de prueba:

   ```bash
   php artisan db:seed
   ```

7. Iniciar el servidor y abrir <http://127.0.0.1:8000>:

   ```bash
   php artisan serve
   ```

   Si `artisan serve` falla en Windows, usar `php -S 127.0.0.1:9000 -t public`.

## Usuarios de prueba

La contraseña de **todos** es `Sic2026*`. Es solo para desarrollo: el seeder
no se ejecuta en producción.

| Usuario | Rol | Estado |
|---|---|---|
| `cramirez` | Administrador | Activo |
| `mgomez` | Talento Humano | Activo |
| `jperez`, `lmartinez` | Jefe Inmediato | Activo |
| `sdiaz`, `vtorres` | Colaborador | Activo |
| `aruiz` | Colaborador | Inactivo |
| `dcastro` | Colaborador | Bloqueado |

## Permisos por rol

| Sección | Administrador | Talento Humano | Jefe Inmediato | Colaborador |
|---|---|---|---|---|
| Inicio | Sí | Sí | Sí | Sí |
| Roles y usuarios | Sí | No | No | No |
| Cargos | Sí | Sí | No | No |

Los permisos se declaran en `routes/*.php` con `->middleware('rol:Nombre,Otro')`.
El nombre debe coincidir exactamente con `t_roles.nombre_rol`.

## Arquitectura

```
Ruta → Controller → Service → Repository (interfaz) → Model → Base de datos
```

- **Controller**: recibe la petición y devuelve una vista. Sin reglas de negocio.
- **Service**: reglas de negocio; lanza `DomainException` con mensajes para el usuario.
- **Repository**: único que consulta la base. Cada uno tiene su interfaz en `Repositories/Contracts`.
- **Model**: una clase por tabla (`t_*`), sin `created_at` ni `updated_at`.

Cada módulo tiene su propio archivo de rutas y su propio provider, para evitar
conflictos al unir ramas:

| Módulo | Rutas | Provider |
|---|---|---|
| Acceso (login, roles, usuarios) | `routes/auth.php` | `AccesoServiceProvider` |
| Administración | `routes/admin.php` | `AdministracionServiceProvider` |
| Personal | `routes/personal.php` | `PersonalServiceProvider` |
| Solicitudes | `routes/solicitudes.php` | `SolicitudesServiceProvider` |
| Perfil y novedades | `routes/perfil.php`, `routes/novedades.php` | (según el módulo) |

### Agregar una entidad nueva

1. Modelo en `app/Models`.
2. Interfaz y repositorio en `app/Repositories`.
3. Servicio en `app/Services`.
4. Binding en el provider de su módulo.
5. Controlador, rutas en `routes/<modulo>.php` y vistas en `resources/views`.

## Reglas del equipo

- Una rama por tarea (`feature/...`) y *pull request* a `main`. Nunca trabajar sobre `main`.
- Los cambios de base de datos van en un script numerado en `database/sql/` (`003_...`).
- No subir `.env` ni contraseñas. Antes de cada `git add`, revisar `git status`.
- No usar `git push --force`, `git reset` ni `git commit --amend` sobre commits ya subidos.
- Un commit por cambio, con un mensaje que diga qué cambió.

## Si algo falla

- Error 500: leer `storage/logs/laravel.log` y ejecutar `php artisan optimize:clear`.
- `Target [...] is not instantiable`: falta el binding en el provider del módulo.
- Todos los usuarios dicen "Usuario o contraseña incorrectos": falta `php artisan db:seed`.

## Módulos implementados

- **Acceso:** login con bloqueo al tercer intento fallido y control por rol.
- **Perfil:** consultar cargo, jefe y datos; actualizar correo personal y celular.
- **Solicitudes:** radicar con soportes (PDF, JPG, PNG, DOC, DOCX; máximo 5 archivos de 2 MB), seguimiento y descarga.
- **Autorizaciones:** el jefe inmediato aprueba o rechaza (el rechazo exige motivo).
- **Gestión (Talento Humano):** ver todas las solicitudes y responderlas.
- **Administración:** usuarios y roles (Administrador); cargos y tipos de solicitud (Administrador y Talento Humano).

## Usuarios de prueba

Se ingresa con el **correo corporativo**. Contraseña de desarrollo `Sic2026*` (solo para desarrollo, nunca en producción).

| Correo corporativo | Rol |
| --- | --- |
| carlos.ramirez@arista.com | Administrador |
| maria.gomez@arista.com | Talento Humano |
| juan.perez@arista.com, laura.martinez@arista.com | Jefe Inmediato |
| sofia.diaz@arista.com, valentina.torres@arista.com | Colaborador |

## Base de datos

Ejecutar en orden: `000_bd_sic_base.sql`, `001_rol_colaborador.sql`, `002_t_notificaciones.sql` y `003_salario_empleado.sql`.
Utilidad de desarrollo: `database/sql/utilidades/reiniciar_solicitudes.sql` deja el módulo de solicitudes en cero (no usar en producción).

## Reglas del flujo

- Cada tipo de solicitud pasa primero por el jefe inmediato solo si su trámite menciona al jefe; si no, la atiende Talento Humano.
- Talento Humano responde cuando el autorizador ya decidió.
- Certificado laboral: Talento Humano responde la solicitud y el colaborador abre el certificado desde el detalle y lo guarda como PDF desde el navegador (Imprimir / Guardar como PDF).