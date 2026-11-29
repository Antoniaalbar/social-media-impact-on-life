-- 1. TABLA: GENEROS
CREATE TABLE generos (
    gender_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    gender_name VARCHAR(50) NOT NULL UNIQUE
);

-- 2. TABLA: NIVELES ACADEMICOS
CREATE TABLE niveles_academicos (
    academic_level_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    academic_level_name VARCHAR(50) NOT NULL UNIQUE
);

-- 3. TABLA: PLATAFORMAS
CREATE TABLE plataformas (
    platform_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    platform_name VARCHAR(50) NOT NULL UNIQUE
);

-- 4. TABLA: DISPOSITIVOS
CREATE TABLE dispositivos (
    device_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    device_name VARCHAR(50) NOT NULL UNIQUE
);

-- 5 TABLA: FRECUENCIAS DE COMPARACION
CREATE TABLE frecuencias_comparacion (
    comparison_frequency_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    frequency_name VARCHAR(50) NOT NULL UNIQUE
);

-- 6. TABLA: IMPACTOS GENERALES
CREATE TABLE impactos_generales (
    impact_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    impact_name VARCHAR(50) NOT NULL UNIQUE
);

-- 7. TABLA: ESTUDIANTES
CREATE TABLE estudiantes (
    student_id VARCHAR(30) PRIMARY KEY,
    age INTEGER NOT NULL,

    gender_id INTEGER NOT NULL,
    academic_level_id INTEGER NOT NULL,
    platform_id INTEGER NOT NULL,
    device_id INTEGER NOT NULL,
    comparison_frequency_id INTEGER NOT NULL,
    impact_id INTEGER NOT NULL,

    daily_usage_hours NUMERIC NOT NULL,
    weekend_extra_hours NUMERIC NOT NULL,
    sleep_duration_hours NUMERIC NOT NULL,
    sleep_quality_score INTEGER NOT NULL,
    late_night_usage BOOLEAN NOT NULL,
    perceived_stress_score NUMERIC,
    mental_health_index INTEGER NOT NULL,
    academic_performance_gpa NUMERIC,

    CONSTRAINT fk_estudiante_genero
        FOREIGN KEY (gender_id) REFERENCES generos(gender_id),

    CONSTRAINT fk_estudiante_nivel
        FOREIGN KEY (academic_level_id)
        REFERENCES niveles_academicos(academic_level_id),

    CONSTRAINT fk_estudiante_plataforma
        FOREIGN KEY (platform_id) REFERENCES plataformas(platform_id),

    CONSTRAINT fk_estudiante_dispositivo
        FOREIGN KEY (device_id) REFERENCES dispositivos(device_id),

    CONSTRAINT fk_estudiante_comparacion
        FOREIGN KEY (comparison_frequency_id)
        REFERENCES frecuencias_comparacion(comparison_frequency_id),

    CONSTRAINT fk_estudiante_impacto
        FOREIGN KEY (impact_id) REFERENCES impactos_generales(impact_id)
);

-- 8 RESTRICCIONES DE VALIDACION

ALTER TABLE estudiantes
ADD CONSTRAINT chk_edad_positiva
CHECK (age > 0);

ALTER TABLE estudiantes
ADD CONSTRAINT chk_uso_diario
CHECK (daily_usage_hours BETWEEN 0 AND 24);

ALTER TABLE estudiantes
ADD CONSTRAINT chk_uso_fin_semana
CHECK (weekend_extra_hours BETWEEN 0 AND 24);

ALTER TABLE estudiantes
ADD CONSTRAINT chk_duracion_sueno
CHECK (sleep_duration_hours BETWEEN 0 AND 24);

ALTER TABLE estudiantes
ADD CONSTRAINT chk_calidad_sueno
CHECK (sleep_quality_score BETWEEN 1 AND 5);

ALTER TABLE estudiantes
ADD CONSTRAINT chk_estres
CHECK (
    perceived_stress_score IS NULL
    OR perceived_stress_score BETWEEN 0 AND 40
);

ALTER TABLE estudiantes
ADD CONSTRAINT chk_salud_mental
CHECK (mental_health_index BETWEEN 0 AND 100);

ALTER TABLE estudiantes
ADD CONSTRAINT chk_gpa
CHECK (
    academic_performance_gpa IS NULL
    OR academic_performance_gpa BETWEEN 0 AND 4
);
