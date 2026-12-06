-- UTILIDAD DE DESARROLLO: deja el modulo de solicitudes en cero (proximo radicado: #1).
-- BORRA todas las solicitudes, anexos, autorizaciones, respuestas y notificaciones ligadas a ellas.
-- NO usar en produccion.
USE bd_sic;

DROP TRIGGER IF EXISTS trg_respuesta_bd;
DROP TRIGGER IF EXISTS trg_autorizaciones_bd;
DROP TRIGGER IF EXISTS trg_anexos_bd;

DELETE FROM t_notificaciones WHERE id_solicitud IS NOT NULL;
DELETE FROM t_respuesta_solicitud;
DELETE FROM t_anexos_solicitud;
DELETE FROM t_autorizaciones;
DELETE FROM t_solicitudes;

ALTER TABLE t_respuesta_solicitud AUTO_INCREMENT = 1;
ALTER TABLE t_anexos_solicitud AUTO_INCREMENT = 1;
ALTER TABLE t_autorizaciones AUTO_INCREMENT = 1;
ALTER TABLE t_solicitudes AUTO_INCREMENT = 1;

DELIMITER $$
CREATE TRIGGER trg_respuesta_bd BEFORE DELETE ON t_respuesta_solicitud FOR EACH ROW
BEGIN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Las respuestas a solicitudes no se pueden eliminar';
END$$

CREATE TRIGGER trg_autorizaciones_bd BEFORE DELETE ON t_autorizaciones FOR EACH ROW
BEGIN
    IF OLD.decision IN ('Aprobada', 'Rechazada') THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se pueden eliminar autorizaciones con decision registrada';
    END IF;
END$$

CREATE TRIGGER trg_anexos_bd BEFORE DELETE ON t_anexos_solicitud FOR EACH ROW
BEGIN
    DECLARE v_estado VARCHAR(30);
    IF OLD.id_solicitud IS NOT NULL THEN
        SELECT estado_solicitud INTO v_estado FROM t_solicitudes WHERE id_solicitud = OLD.id_solicitud;
        IF v_estado IN ('Aprobada', 'Rechazada', 'Cancelada') THEN
            SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se pueden eliminar anexos de una solicitud ya resuelta';
        END IF;
    END IF;
END$$
DELIMITER ;