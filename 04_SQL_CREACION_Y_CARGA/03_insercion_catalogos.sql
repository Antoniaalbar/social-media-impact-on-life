-- 1. GENEROS
INSERT INTO generos (gender_name)
VALUES
    ('Female'),
    ('Male'),
    ('Non-Binary'),
    ('Prefer not to say')
ON CONFLICT (gender_name) DO NOTHING;


-- 2. NIVELES ACADEMICOS
INSERT INTO niveles_academicos (academic_level_name)
VALUES
    ('High School'),
    ('Postgraduate'),
    ('Undergraduate')
ON CONFLICT (academic_level_name) DO NOTHING;


-- 3. PLATAFORMAS
INSERT INTO plataformas (platform_name)
VALUES
    ('Instagram'),
    ('LinkedIn'),
    ('Reddit'),
    ('Snapchat'),
    ('TikTok'),
    ('X (Twitter)'),
    ('YouTube')
ON CONFLICT (platform_name) DO NOTHING;


-- 4. DISPOSITIVOS
INSERT INTO dispositivos (device_name)
VALUES
    ('Laptop/PC'),
    ('Smartphone'),
    ('Tablet')
ON CONFLICT (device_name) DO NOTHING;


-- 5. FRECUENCIAS DE COMPARACION
INSERT INTO frecuencias_comparacion (frequency_name)
VALUES
    ('Always'),
    ('Frequently'),
    ('Never'),
    ('Rarely'),
    ('Sometimes')
ON CONFLICT (frequency_name) DO NOTHING;


-- 6. IMPACTOS GENERALES
INSERT INTO impactos_generales (impact_name)
VALUES
    ('Beneficial'),
    ('Negative'),
    ('Neutral')
ON CONFLICT (impact_name) DO NOTHING;

-- 7. CARGA DE LOS 4500 REGISTROS DE ESTUDIANTES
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
SELECT
    s.student_id,
    s.age::INTEGER,
    g.gender_id,
    n.academic_level_id,
    p.platform_id,
    d.device_id,
    f.comparison_frequency_id,
    i.impact_id,
    s.daily_usage_hours::NUMERIC,
    s.weekend_extra_hours::NUMERIC,
    s.sleep_duration_hours::NUMERIC,
    s.sleep_quality_score::INTEGER,
    CASE
        WHEN LOWER(TRIM(s.late_night_usage)) = 'true' THEN TRUE
        WHEN LOWER(TRIM(s.late_night_usage)) = 'false' THEN FALSE
    END,
    NULLIF(TRIM(s.perceived_stress_score), '')::NUMERIC,
    s.mental_health_index::INTEGER,
    NULLIF(TRIM(s.academic_performance_gpa), '')::NUMERIC

FROM stg_social_media_original s

INNER JOIN generos g
    ON TRIM(s.gender) = g.gender_name

INNER JOIN niveles_academicos n
    ON TRIM(s.academic_level) = n.academic_level_name

INNER JOIN plataformas p
    ON TRIM(s.primary_platform) = p.platform_name

INNER JOIN dispositivos d
    ON TRIM(s.device_type) = d.device_name

INNER JOIN frecuencias_comparacion f
    ON TRIM(s.social_comparison_frequency) = f.frequency_name

INNER JOIN impactos_generales i
    ON TRIM(s.overall_impact) = i.impact_name

ON CONFLICT (student_id) DO NOTHING;


