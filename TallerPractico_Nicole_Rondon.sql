CREATE TRIGGER trg_proyectos_actualizados
ON proyectos
AFTER UPDATE
AS
BEGIN
    INSERT INTO copia_actualizados_proyectos (
        proyecto_id,
        nombre,
        descripcion,
        fecha_inicial,
        fecha_final,
        presupuesto,
        horas,
        Activo
    )
    SELECT
        d.proyecto_id,
        d.nombre,
        d.descripcion,
        d.fecha_inicial,
        d.fecha_final,
        d.presupuesto,
        d.horas,
        d.Activo
    FROM deleted d;
END;