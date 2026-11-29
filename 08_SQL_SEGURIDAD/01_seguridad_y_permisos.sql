-- 1. Crear un rol de consulta sin acceso de inicio de sesión
CREATE ROLE rol_consulta_proyecto NOLOGIN;

-- 2. Permitir conexión a la base de datos
GRANT CONNECT ON DATABASE proyecto_impacto_redes
TO rol_consulta_proyecto;

-- 3. Permitir acceso al esquema público
GRANT USAGE ON SCHEMA public
TO rol_consulta_proyecto;

-- 4. Permitir consultar las tablas existentes
GRANT SELECT ON ALL TABLES IN SCHEMA public
TO rol_consulta_proyecto;

-- 5 Permitir consultar tablas que se creen posteriormente
ALTER DEFAULT PRIVILEGES IN SCHEMA public
GRANT SELECT ON TABLES TO rol_consulta_proyecto;

-- 6 Verificar que el rol exista
SELECT
    rolname,
    rolsuper,
    rolcreaterole,
    rolcanlogin
FROM pg_roles
WHERE rolname = 'rol_consulta_proyecto';

-- 7. Verificar permisos del rol sobre las tablas
SELECT
    table_name,
    has_table_privilege(
        'rol_consulta_proyecto',
        quote_ident(table_name),
        'SELECT'
    ) AS puede_consultar,
    has_table_privilege(
        'rol_consulta_proyecto',
        quote_ident(table_name),
        'INSERT'
    ) AS puede_insertar,
    has_table_privilege(
        'rol_consulta_proyecto',
        quote_ident(table_name),
        'UPDATE'
    ) AS puede_actualizar,
    has_table_privilege(
        'rol_consulta_proyecto',
        quote_ident(table_name),
        'DELETE'
    ) AS puede_eliminar
FROM information_schema.tables
WHERE table_schema = 'public'
  AND table_type = 'BASE TABLE'
ORDER BY table_name;