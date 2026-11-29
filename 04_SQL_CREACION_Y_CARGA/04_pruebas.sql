
-- PRUEBA 1: RESTRICCION DE CLAVE FORANEA

BEGIN;

INSERT INTO estudiantes (
    student_id,
    age,
    gender_id,
    academic_level_id,
    platform_id,
    device_id,
    comparison_frequency_id,
    impact_id,
    daily_usage_hours,
    weekend_extra_hours,
    sleep_duration_hours,
    sleep_quality_score,
    late_night_usage,
    mental_health_index
)
VALUES (
    'TEST_FK_001',
    20,
    999999,
    1,
    1,
    1,
    1,
    1,
    3.5,
    1.0,
    8.0,
    4,
    TRUE,
    75
);

ROLLBACK;


-- PRUEBA 2: RESTRICCION DE CLAVE PRIMARIA

BEGIN;

INSERT INTO estudiantes (
    student_id,
    age,
    gender_id,
    academic_level_id,
    platform_id,
    device_id,
    comparison_frequency_id,
    impact_id,
    daily_usage_hours,
    weekend_extra_hours,
    sleep_duration_hours,
    sleep_quality_score,
    late_night_usage,
    mental_health_index
)
SELECT
    student_id,
    age,
    gender_id,
    academic_level_id,
    platform_id,
    device_id,
    comparison_frequency_id,
    impact_id,
    daily_usage_hours,
    weekend_extra_hours,
    sleep_duration_hours,
    sleep_quality_score,
    late_night_usage,
    mental_health_index
FROM estudiantes
LIMIT 1;


-- PRUEBA 3: DUPLICADOS EN TABLAS CATALOGO

SELECT 'generos' AS tabla,
       COUNT(*) - COUNT(DISTINCT gender_name) AS duplicados
FROM generos

UNION ALL

SELECT 'niveles_academicos',
       COUNT(*) - COUNT(DISTINCT academic_level_name)
FROM niveles_academicos

UNION ALL

SELECT 'plataformas',
       COUNT(*) - COUNT(DISTINCT platform_name)
FROM plataformas

UNION ALL

SELECT 'dispositivos',
       COUNT(*) - COUNT(DISTINCT device_name)
FROM dispositivos

UNION ALL

SELECT 'frecuencias_comparacion',
       COUNT(*) - COUNT(DISTINCT frequency_name)
FROM frecuencias_comparacion

UNION ALL

SELECT 'impactos_generales',
       COUNT(*) - COUNT(DISTINCT impact_name)
FROM impactos_generales;



