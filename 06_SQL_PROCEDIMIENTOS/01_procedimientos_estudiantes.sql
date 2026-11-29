-- FUNCION 1: CONSULTAR ESTUDIANTES POR PLATAFORMA

CREATE OR REPLACE FUNCTION consultar_estudiantes_plataforma(
    p_plataforma VARCHAR(50)
)
RETURNS TABLE (
    student_id VARCHAR(30),
    age INTEGER,
    platform_name VARCHAR(50),
    daily_usage_hours NUMERIC,
    sleep_duration_hours NUMERIC,
    mental_health_index INTEGER,
    academic_performance_gpa NUMERIC
)
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN QUERY
    SELECT
        e.student_id,
        e.age,
        p.platform_name,
        e.daily_usage_hours,
        e.sleep_duration_hours,
        e.mental_health_index,
        e.academic_performance_gpa
    FROM estudiantes e
    INNER JOIN plataformas p
        ON e.platform_id = p.platform_id
    WHERE LOWER(p.platform_name) = LOWER(p_plataforma);
END;
$$;


-- FUNCION 2: ESTADISTICAS POR PLATAFORMA

CREATE OR REPLACE FUNCTION estadisticas_por_plataforma()
RETURNS TABLE (
    plataforma VARCHAR(50),
    total_estudiantes BIGINT,
    promedio_uso_diario NUMERIC,
    promedio_horas_sueno NUMERIC
)
LANGUAGE sql
AS $$
    SELECT
        p.platform_name,
        COUNT(e.student_id),
        ROUND(AVG(e.daily_usage_hours), 2),
        ROUND(AVG(e.sleep_duration_hours), 2)
    FROM plataformas p
    LEFT JOIN estudiantes e
        ON p.platform_id = e.platform_id
    GROUP BY p.platform_id, p.platform_name
    ORDER BY COUNT(e.student_id) DESC;
$$;


-- REGISTRAR UN NUEVO ESTUDIANTE

CREATE OR REPLACE PROCEDURE sp_registrar_estudiante(
    p_student_id VARCHAR(30),
    p_age INTEGER,
    p_gender VARCHAR(50),
    p_academic_level VARCHAR(50),
    p_platform VARCHAR(50),
    p_device VARCHAR(50),
    p_comparison_frequency VARCHAR(50),
    p_impact VARCHAR(50),
    p_daily_usage NUMERIC,
    p_weekend_extra NUMERIC,
    p_sleep_duration NUMERIC,
    p_sleep_quality INTEGER,
    p_late_night BOOLEAN,
    p_stress NUMERIC,
    p_mental_health INTEGER,
    p_gpa NUMERIC
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_gender_id INTEGER;
    v_academic_level_id INTEGER;
    v_platform_id INTEGER;
    v_device_id INTEGER;
    v_comparison_frequency_id INTEGER;
    v_impact_id INTEGER;
BEGIN

    -- 1. Validar identificador
    IF p_student_id IS NULL OR TRIM(p_student_id) = '' THEN
        RAISE EXCEPTION 'El identificador del estudiante es obligatorio';
    END IF;

    -- 2. Validar edad
    IF p_age IS NULL OR p_age <= 0 THEN
        RAISE EXCEPTION 'La edad debe ser mayor que cero';
    END IF;

    -- 3. Validar horas de uso diario
    IF p_daily_usage IS NULL OR
       p_daily_usage NOT BETWEEN 0 AND 24 THEN
        RAISE EXCEPTION 'Las horas de uso diario deben estar entre 0 y 24';
    END IF;

    -- 4. Validar horas de uso de fin de semana
    IF p_weekend_extra IS NULL OR
       p_weekend_extra NOT BETWEEN 0 AND 24 THEN
        RAISE EXCEPTION 'Las horas adicionales deben estar entre 0 y 24';
    END IF;

    -- 5. Validar duración del sueño
    IF p_sleep_duration IS NULL OR
       p_sleep_duration NOT BETWEEN 0 AND 24 THEN
        RAISE EXCEPTION 'La duración del sueño debe estar entre 0 y 24';
    END IF;

    -- 6. Validar calidad del sueño
    IF p_sleep_quality IS NULL OR
       p_sleep_quality NOT BETWEEN 1 AND 5 THEN
        RAISE EXCEPTION 'La calidad del sueño debe estar entre 1 y 5';
    END IF;

    -- 7. Validar estres (permite NULL)
    IF p_stress IS NOT NULL AND
       p_stress NOT BETWEEN 0 AND 40 THEN
        RAISE EXCEPTION 'El estrés debe estar entre 0 y 40';
    END IF;

    -- 8 Validar indice de salud mental
    IF p_mental_health IS NULL OR
       p_mental_health NOT BETWEEN 0 AND 100 THEN
        RAISE EXCEPTION 'El índice de salud mental debe estar entre 0 y 100';
    END IF;

    -- 9. Validar GPA (permite NULL)
    IF p_gpa IS NOT NULL AND
       p_gpa NOT BETWEEN 0 AND 4 THEN
        RAISE EXCEPTION 'El GPA debe estar entre 0 y 4';
    END IF;

    -- 10. Buscar genero
    SELECT gender_id INTO v_gender_id
    FROM generos
    WHERE gender_name = p_gender;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'El género indicado no existe: %', p_gender;
    END IF;

    -- 11. Buscar nivel académico
    SELECT academic_level_id INTO v_academic_level_id
    FROM niveles_academicos
    WHERE academic_level_name = p_academic_level;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'El nivel académico no existe: %', p_academic_level;
    END IF;

    -- 12. Buscar plataforma
    SELECT platform_id INTO v_platform_id
    FROM plataformas
    WHERE platform_name = p_platform;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'La plataforma no existe: %', p_platform;
    END IF;

    -- 13 Buscar dispositivo
    SELECT device_id INTO v_device_id
    FROM dispositivos
    WHERE device_name = p_device;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'El dispositivo no existe: %', p_device;
    END IF;

    -- 14. Buscar frecuencia de comparación
    SELECT comparison_frequency_id
    INTO v_comparison_frequency_id
    FROM frecuencias_comparacion
    WHERE frequency_name = p_comparison_frequency;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'La frecuencia de comparación no existe: %',
            p_comparison_frequency;
    END IF;

    -- 15. Buscar impacto general
    SELECT impact_id INTO v_impact_id
    FROM impactos_generales
    WHERE impact_name = p_impact;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'El impacto indicado no existe: %', p_impact;
    END IF;

    -- 16. Insertar estudiante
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
        perceived_stress_score,
        mental_health_index,
        academic_performance_gpa
    )
    VALUES (
        TRIM(p_student_id),
        p_age,
        v_gender_id,
        v_academic_level_id,
        v_platform_id,
        v_device_id,
        v_comparison_frequency_id,
        v_impact_id,
        p_daily_usage,
        p_weekend_extra,
        p_sleep_duration,
        p_sleep_quality,
        p_late_night,
        p_stress,
        p_mental_health,
        p_gpa
    );

    RAISE NOTICE 'Estudiante % registrado correctamente', p_student_id;

END;
$$;

