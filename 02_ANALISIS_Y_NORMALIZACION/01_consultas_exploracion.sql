
--CANTIDAD TOTAL DE REGISTROS

SELECT COUNT(*) AS total_registros
FROM stg_social_media_original;


--REVISION DE IDENTIFICADORES DUPLICADOS

SELECT
    student_id,
    COUNT(*) AS cantidad
FROM stg_social_media_original
GROUP BY student_id
HAVING COUNT(*) > 1;


-- REVISION DE IDENTIFICADORES VACIOS

SELECT
    COUNT(*) AS identificadores_vacios
FROM stg_social_media_original
WHERE student_id IS NULL
   OR TRIM(student_id) = '';


--DETECCION DE FILAS COMPLETAMENTE DUPLICADAS

SELECT
    student_id,
    age,
    gender,
    academic_level,
    primary_platform,
    daily_usage_hours,
    weekend_extra_hours,
    device_type,
    sleep_duration_hours,
    sleep_quality_score,
    late_night_usage,
    social_comparison_frequency,
    perceived_stress_score,
    mental_health_index,
    academic_performance_gpa,
    overall_impact,
    COUNT(*) AS cantidad
FROM stg_social_media_original
GROUP BY
    student_id,
    age,
    gender,
    academic_level,
    primary_platform,
    daily_usage_hours,
    weekend_extra_hours,
    device_type,
    sleep_duration_hours,
    sleep_quality_score,
    late_night_usage,
    social_comparison_frequency,
    perceived_stress_score,
    mental_health_index,
    academic_performance_gpa,
    overall_impact
HAVING COUNT(*) > 1;


--IDENTIFICACION DE VALORES FALTANTES

SELECT
    COUNT(*) FILTER (
        WHERE student_id IS NULL OR TRIM(student_id) = ''
    ) AS student_id,

    COUNT(*) FILTER (
        WHERE age IS NULL OR TRIM(age) = ''
    ) AS age,

    COUNT(*) FILTER (
        WHERE gender IS NULL OR TRIM(gender) = ''
    ) AS gender,

    COUNT(*) FILTER (
        WHERE academic_level IS NULL OR TRIM(academic_level) = ''
    ) AS academic_level,

    COUNT(*) FILTER (
        WHERE primary_platform IS NULL OR TRIM(primary_platform) = ''
    ) AS primary_platform,

    COUNT(*) FILTER (
        WHERE daily_usage_hours IS NULL OR TRIM(daily_usage_hours) = ''
    ) AS daily_usage_hours,

    COUNT(*) FILTER (
        WHERE weekend_extra_hours IS NULL OR TRIM(weekend_extra_hours) = ''
    ) AS weekend_extra_hours,

    COUNT(*) FILTER (
        WHERE device_type IS NULL OR TRIM(device_type) = ''
    ) AS device_type,

    COUNT(*) FILTER (
        WHERE sleep_duration_hours IS NULL OR TRIM(sleep_duration_hours) = ''
    ) AS sleep_duration_hours,

    COUNT(*) FILTER (
        WHERE sleep_quality_score IS NULL OR TRIM(sleep_quality_score) = ''
    ) AS sleep_quality_score,

    COUNT(*) FILTER (
        WHERE late_night_usage IS NULL OR TRIM(late_night_usage) = ''
    ) AS late_night_usage,

    COUNT(*) FILTER (
        WHERE social_comparison_frequency IS NULL
           OR TRIM(social_comparison_frequency) = ''
    ) AS social_comparison_frequency,

    COUNT(*) FILTER (
        WHERE perceived_stress_score IS NULL
           OR TRIM(perceived_stress_score) = ''
    ) AS perceived_stress_score,

    COUNT(*) FILTER (
        WHERE mental_health_index IS NULL
           OR TRIM(mental_health_index) = ''
    ) AS mental_health_index,

    COUNT(*) FILTER (
        WHERE academic_performance_gpa IS NULL
           OR TRIM(academic_performance_gpa) = ''
    ) AS academic_performance_gpa,

    COUNT(*) FILTER (
        WHERE overall_impact IS NULL OR TRIM(overall_impact) = ''
    ) AS overall_impact

FROM stg_social_media_original;


--DISTRIBUCION DE VALORES CATEGORICOS

SELECT
    'gender' AS columna,
    gender AS valor,
    COUNT(*) AS cantidad
FROM stg_social_media_original
GROUP BY gender

UNION ALL

SELECT
    'academic_level',
    academic_level,
    COUNT(*)
FROM stg_social_media_original
GROUP BY academic_level

UNION ALL

SELECT
    'primary_platform',
    primary_platform,
    COUNT(*)
FROM stg_social_media_original
GROUP BY primary_platform

UNION ALL

SELECT
    'device_type',
    device_type,
    COUNT(*)
FROM stg_social_media_original
GROUP BY device_type

UNION ALL

SELECT
    'social_comparison_frequency',
    social_comparison_frequency,
    COUNT(*)
FROM stg_social_media_original
GROUP BY social_comparison_frequency

UNION ALL

SELECT
    'overall_impact',
    overall_impact,
    COUNT(*)
FROM stg_social_media_original
GROUP BY overall_impact

ORDER BY columna, valor;


--VALORES MINIMOS Y MAXIMOS DE ATRIBUTOS NUMERICOS

SELECT
    MIN(age::NUMERIC) AS edad_minima,
    MAX(age::NUMERIC) AS edad_maxima,

    MIN(daily_usage_hours::NUMERIC) AS uso_diario_minimo,
    MAX(daily_usage_hours::NUMERIC) AS uso_diario_maximo,

    MIN(weekend_extra_hours::NUMERIC) AS fin_semana_minimo,
    MAX(weekend_extra_hours::NUMERIC) AS fin_semana_maximo,

    MIN(sleep_duration_hours::NUMERIC) AS sueno_minimo,
    MAX(sleep_duration_hours::NUMERIC) AS sueno_maximo,

    MIN(sleep_quality_score::NUMERIC) AS calidad_sueno_minima,
    MAX(sleep_quality_score::NUMERIC) AS calidad_sueno_maxima,

    MIN(perceived_stress_score::NUMERIC) AS estres_minimo,
    MAX(perceived_stress_score::NUMERIC) AS estres_maximo,

    MIN(mental_health_index::NUMERIC) AS salud_mental_minima,
    MAX(mental_health_index::NUMERIC) AS salud_mental_maxima,

    MIN(academic_performance_gpa::NUMERIC) AS gpa_minimo,
    MAX(academic_performance_gpa::NUMERIC) AS gpa_maximo

FROM stg_social_media_original;


--DISTRIBUCION DE VALORES BOOLEANOS

SELECT
    late_night_usage AS valor,
    COUNT(*) AS cantidad
FROM stg_social_media_original
GROUP BY late_night_usage
ORDER BY late_night_usage;


--REVISION DE ESPACIOS SOBRANTES EN CATEGORIAS

SELECT
    'gender' AS columna,
    COUNT(*) AS valores_con_espacios
FROM stg_social_media_original
WHERE gender <> TRIM(gender)

UNION ALL

SELECT 'academic_level', COUNT(*)
FROM stg_social_media_original
WHERE academic_level <> TRIM(academic_level)

UNION ALL

SELECT 'primary_platform', COUNT(*)
FROM stg_social_media_original
WHERE primary_platform <> TRIM(primary_platform)

UNION ALL

SELECT 'device_type', COUNT(*)
FROM stg_social_media_original
WHERE device_type <> TRIM(device_type)

UNION ALL

SELECT 'social_comparison_frequency', COUNT(*)
FROM stg_social_media_original
WHERE social_comparison_frequency <> TRIM(social_comparison_frequency)

UNION ALL

SELECT 'overall_impact', COUNT(*)
FROM stg_social_media_original
WHERE overall_impact <> TRIM(overall_impact);


-- VERIFICACION DE VALORES ENTEROS

SELECT
    COUNT(*) FILTER (
        WHERE age::NUMERIC <> TRUNC(age::NUMERIC)
    ) AS edades_con_decimales,

    COUNT(*) FILTER (
        WHERE sleep_quality_score::NUMERIC
              <> TRUNC(sleep_quality_score::NUMERIC)
    ) AS calidad_sueno_con_decimales,

    COUNT(*) FILTER (
        WHERE mental_health_index::NUMERIC
              <> TRUNC(mental_health_index::NUMERIC)
    ) AS salud_mental_con_decimales

FROM stg_social_media_original;


--CANTIDAD DE REGISTROS Y CATEGORIAS DIFERENTES

SELECT
    COUNT(*) AS total_registros,
    COUNT(DISTINCT student_id) AS ids_distintos,
    COUNT(DISTINCT gender) AS generos,
    COUNT(DISTINCT primary_platform) AS plataformas,
    COUNT(DISTINCT academic_level) AS niveles_academicos
FROM stg_social_media_original;


--EDADES DIFERENTES POR PLATAFORMA

SELECT
    primary_platform,
    COUNT(*) AS cantidad_estudiantes,
    COUNT(DISTINCT age) AS edades_diferentes,
    MIN(age::INTEGER) AS edad_minima,
    MAX(age::INTEGER) AS edad_maxima
FROM stg_social_media_original
GROUP BY primary_platform
ORDER BY primary_platform;


--EDADES DIFERENTES POR NIVEL ACADEMICO

SELECT
    academic_level,
    COUNT(*) AS cantidad_estudiantes,
    COUNT(DISTINCT age) AS edades_diferentes,
    MIN(age::INTEGER) AS edad_minima,
    MAX(age::INTEGER) AS edad_maxima
FROM stg_social_media_original
GROUP BY academic_level
ORDER BY academic_level;


-- VERIFICACION DE IDENTIFICADORES Y ATRIBUTOS 

SELECT
    COUNT(*) AS total_registros,
    COUNT(DISTINCT student_id) AS identificadores,
    COUNT(DISTINCT (student_id, age)) AS id_edad,
    COUNT(DISTINCT (student_id, gender)) AS id_genero,
    COUNT(DISTINCT (student_id, primary_platform)) AS id_plataforma
FROM stg_social_media_original;


-- VERIFICAR SI UNA MISMA PLATAFORMA APARECE ASOCIADA A VARIOS DISPOSITIVOS

SELECT
    primary_platform,
    COUNT(*) AS cantidad_registros,
    COUNT(DISTINCT device_type) AS dispositivos_diferentes
FROM stg_social_media_original
GROUP BY primary_platform
ORDER BY primary_platform;

-- COMPROBAR SI EL DISPOSITIVO DETERMINA LA PLATAFORMA

SELECT
    device_type,
    COUNT(*) AS cantidad_registros,
    COUNT(DISTINCT primary_platform) AS plataformas_diferentes
FROM stg_social_media_original
GROUP BY device_type
ORDER BY device_type;

--VERIFICACION GENERAL DE IDENTIFICADORES

SELECT
    COUNT(*) AS total_registros,
    COUNT(DISTINCT student_id) AS ids_diferentes,
    MIN(student_id) AS primer_identificador,
    MAX(student_id) AS ultimo_identificador,
    COUNT(*) FILTER (
        WHERE student_id IS NULL OR TRIM(student_id) = ''
    ) AS ids_vacios
FROM stg_social_media_original;