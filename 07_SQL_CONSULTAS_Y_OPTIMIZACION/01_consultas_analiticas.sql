-- 1. USO DE REDES SOCIALES SEGUN GENERO

SELECT
    g.gender_name AS genero,
    COUNT(e.student_id) AS total_estudiantes,
    ROUND(AVG(e.daily_usage_hours), 2) AS promedio_horas_uso
FROM estudiantes e
INNER JOIN generos g
    ON e.gender_id = g.gender_id
GROUP BY g.gender_name
ORDER BY promedio_horas_uso DESC;


-- 2. USO DE REDES SOCIALES SEGUN NIVEL ACADEMICO

SELECT
    n.academic_level_name AS nivel_academico,
    COUNT(e.student_id) AS total_estudiantes,
    ROUND(AVG(e.daily_usage_hours), 2) AS promedio_uso_diario,
    ROUND(AVG(e.sleep_duration_hours), 2) AS promedio_horas_sueno
FROM estudiantes e
INNER JOIN niveles_academicos n
    ON e.academic_level_id = n.academic_level_id
GROUP BY n.academic_level_name
ORDER BY promedio_uso_diario DESC;


-- 3. RELACION ENTRE USO DE REDES Y CALIDAD DEL SUENO

SELECT
    CASE
        WHEN daily_usage_hours < 3 THEN 'Menos de 3 horas'
        WHEN daily_usage_hours < 6 THEN 'Entre 3 y menos de 6 horas'
        WHEN daily_usage_hours < 9 THEN 'Entre 6 y menos de 9 horas'
        ELSE '9 horas o mas'
    END AS categoria_uso,
    COUNT(*) AS total_estudiantes,
    ROUND(AVG(sleep_duration_hours), 2) AS promedio_horas_sueno,
    ROUND(AVG(sleep_quality_score), 2) AS promedio_calidad_sueno
FROM estudiantes
GROUP BY categoria_uso
ORDER BY MIN(daily_usage_hours);


-- 4. DISTRIBUCION DEL IMPACTO GENERAL

SELECT
    i.impact_name AS impacto,
    COUNT(e.student_id) AS total_estudiantes,
    ROUND(
        COUNT(e.student_id) * 100.0 /
        NULLIF((SELECT COUNT(*) FROM estudiantes), 0),
        2
    ) AS porcentaje
FROM estudiantes e
INNER JOIN impactos_generales i
    ON e.impact_id = i.impact_id
GROUP BY i.impact_name
ORDER BY total_estudiantes DESC;


-- 5. PROMEDIO DE ESTRES SEGUN PLATAFORMA

SELECT
    p.platform_name AS plataforma,
    COUNT(e.perceived_stress_score) AS registros_con_datos,
    ROUND(AVG(e.perceived_stress_score), 2) AS promedio_estres
FROM estudiantes e
INNER JOIN plataformas p
    ON e.platform_id = p.platform_id
GROUP BY p.platform_name
ORDER BY promedio_estres DESC;


-- OPTIMIZACION: CREACION DE INDICES

CREATE INDEX IF NOT EXISTS idx_estudiantes_genero
ON estudiantes(gender_id);

CREATE INDEX IF NOT EXISTS idx_estudiantes_nivel
ON estudiantes(academic_level_id);

CREATE INDEX IF NOT EXISTS idx_estudiantes_plataforma
ON estudiantes(platform_id);

CREATE INDEX IF NOT EXISTS idx_estudiantes_dispositivo
ON estudiantes(device_id);

CREATE INDEX IF NOT EXISTS idx_estudiantes_comparacion
ON estudiantes(comparison_frequency_id);

CREATE INDEX IF NOT EXISTS idx_estudiantes_impacto
ON estudiantes(impact_id);

CREATE INDEX IF NOT EXISTS idx_estudiantes_uso_diario
ON estudiantes(daily_usage_hours);


-- 8. CONSULTA COMPLEJA 
-- Utiliza IN y subconsulta sin utilizar JOIN.

EXPLAIN (ANALYZE, BUFFERS)
SELECT
    e.student_id,
    e.age,
    e.daily_usage_hours,
    (
        SELECT p.platform_name
        FROM plataformas p
        WHERE p.platform_id = e.platform_id
    ) AS plataforma
FROM estudiantes e
WHERE e.platform_id IN (
    SELECT platform_id
    FROM plataformas
    WHERE platform_name IN ('Instagram', 'TikTok')
)
AND e.daily_usage_hours >= 6
ORDER BY e.daily_usage_hours DESC;


-- Utiliza JOIN y OR en lugar de IN.
EXPLAIN (ANALYZE, BUFFERS)
SELECT
    e.student_id,
    e.age,
    e.daily_usage_hours,
    p.platform_name AS plataforma
FROM estudiantes e
INNER JOIN plataformas p
    ON e.platform_id = p.platform_id
WHERE
    (p.platform_name = 'Instagram'
     OR p.platform_name = 'TikTok')
    AND e.daily_usage_hours >= 6
ORDER BY e.daily_usage_hours DESC;

SELECT COUNT(*) AS total_estudiantes
FROM estudiantes e
WHERE e.platform_id IN (
    SELECT platform_id
    FROM plataformas
    WHERE platform_name IN ('Instagram', 'TikTok')
)
AND e.daily_usage_hours >= 6;


-- 10. INDICE COMPUESTO PARA OPTIMIZAR CONSULTAS
CREATE INDEX IF NOT EXISTS idx_estudiantes_plataforma_uso
ON estudiantes(platform_id, daily_usage_hours);

-- 11. VERIFICACION DEL USO DE INDICES
SELECT
    indexrelname AS nombre_indice,
    idx_scan AS veces_utilizado,
    idx_tup_read AS registros_leidos,
    idx_tup_fetch AS registros_obtenidos
FROM pg_stat_user_indexes
WHERE relname = 'estudiantes'
ORDER BY indexrelname;

-- ELIMINACION DEL INDICE COMPUESTO NO UTILIZADO

DROP INDEX IF EXISTS idx_estudiantes_plataforma_uso;

-- VERIFICACION GENERAL DE REGISTROS

SELECT 'estudiantes' AS tabla, COUNT(*) AS total
FROM estudiantes

UNION ALL

SELECT 'generos', COUNT(*)
FROM generos

UNION ALL

SELECT 'niveles_academicos', COUNT(*)
FROM niveles_academicos

UNION ALL

SELECT 'plataformas', COUNT(*)
FROM plataformas

UNION ALL

SELECT 'dispositivos', COUNT(*)
FROM dispositivos

UNION ALL

SELECT 'frecuencias_comparacion', COUNT(*)
FROM frecuencias_comparacion

UNION ALL

SELECT 'impactos_generales', COUNT(*)
FROM impactos_generales

UNION ALL

SELECT 'auditoria_estudiantes', COUNT(*)
FROM auditoria_estudiantes

UNION ALL

SELECT 'stg_social_media_original', COUNT(*)
FROM stg_social_media_original;


-- VERIFICACION DE CLAVES Y RESTRICCIONES
SELECT
    conname AS nombre_restriccion,
    contype AS tipo_restriccion
FROM pg_constraint
WHERE conrelid = 'estudiantes'::regclass
ORDER BY contype, conname;

-- VERIFICACION DEL TRIGGER DE AUDITORIA
SELECT
    tgname AS nombre_trigger,
    tgenabled AS estado,
    pg_get_triggerdef(oid) AS definicion
FROM pg_trigger
WHERE tgrelid = 'estudiantes'::regclass
  AND NOT tgisinternal;


--VERIFICACION DE FUNCIONES Y PROCEDIMIENTOS
SELECT
    routine_name AS nombre,
    routine_type AS tipo
FROM information_schema.routines
WHERE routine_schema = 'public'
ORDER BY routine_type, routine_name;