-- Migración inicial
-- Aquí puedes crear tus tablas, triggers, stored procedures, etc.

-- Ejemplo de tabla
CREATE TABLE IF NOT EXISTS ejemplo (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Ejemplo de función/stored procedure
CREATE OR REPLACE FUNCTION actualizar_timestamp()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Puedes borrar estos ejemplos y crear tus propias estructuras
