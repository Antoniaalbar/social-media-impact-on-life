-- 1. CREAR TABLA DE AUDITORIA

CREATE TABLE IF NOT EXISTS auditoria_estudiantes (
    audit_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_id VARCHAR(30) NOT NULL,
    operacion VARCHAR(10) NOT NULL,
    fecha_operacion TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    usuario_bd VARCHAR(100) NOT NULL,
    datos_anteriores JSONB,
    datos_nuevos JSONB
);


-- 2. CREAR FUNCION DE AUDITORIA

CREATE OR REPLACE FUNCTION registrar_auditoria_estudiantes()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN

    INSERT INTO auditoria_estudiantes (
        student_id,
        operacion,
        fecha_operacion,
        usuario_bd,
        datos_anteriores,
        datos_nuevos
    )
    VALUES (
        NEW.student_id,
        TG_OP,
        CURRENT_TIMESTAMP,
        CURRENT_USER,
        CASE
            WHEN TG_OP = 'UPDATE' THEN TO_JSONB(OLD)
            ELSE NULL
        END,
        TO_JSONB(NEW)
    );

    RETURN NEW;

END;
$$;


-- 3. CREAR TRIGGER

DROP TRIGGER IF EXISTS trg_auditoria_estudiantes
ON estudiantes;

CREATE TRIGGER trg_auditoria_estudiantes
AFTER INSERT OR UPDATE
ON estudiantes
FOR EACH ROW
EXECUTE FUNCTION registrar_auditoria_estudiantes();
