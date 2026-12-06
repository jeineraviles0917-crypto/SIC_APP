-- MySQL dump 10.13  Distrib 8.0.19, for Win64 (x86_64)
--
-- Host: localhost    Database: bd_sic
-- ------------------------------------------------------
-- Server version	5.5.5-10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `t_anexos_solicitud`
--

DROP TABLE IF EXISTS `t_anexos_solicitud`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_anexos_solicitud` (
  `id_documento_solicitud` int(11) NOT NULL AUTO_INCREMENT,
  `id_solicitud` int(11) DEFAULT NULL,
  `tipo_documento` varchar(30) DEFAULT NULL,
  `nombre_archivo` varchar(255) DEFAULT NULL,
  `ruta_archivo` varchar(500) DEFAULT NULL,
  `fecha_carga` datetime DEFAULT current_timestamp(),
  `estado_documento` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`id_documento_solicitud`),
  KEY `fk_anexos_solicitud` (`id_solicitud`),
  CONSTRAINT `fk_anexos_solicitud` FOREIGN KEY (`id_solicitud`) REFERENCES `t_solicitudes` (`id_solicitud`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_anexos_solicitud`
--

LOCK TABLES `t_anexos_solicitud` WRITE;
/*!40000 ALTER TABLE `t_anexos_solicitud` DISABLE KEYS */;
INSERT INTO `t_anexos_solicitud` VALUES (1,3,'Soporte','soporte_permiso_vtorres.pdf','/archivos/solicitudes/3/soporte_permiso_vtorres.pdf','2026-10-01 08:35:00','Validado'),(2,4,'Certificado médico','incapacidad_vtorres.pdf','/archivos/solicitudes/4/incapacidad_vtorres.pdf','2026-10-05 07:50:00','Pendiente'),(3,6,'Soporte','citacion_notaria_dcastro.pdf','/archivos/solicitudes/6/citacion_notaria_dcastro.pdf','2026-10-10 11:05:00','Rechazado'),(4,7,'Carta de renuncia','renuncia_sdiaz.pdf','/archivos/solicitudes/7/renuncia_sdiaz.pdf','2026-10-12 16:05:00','Validado');
/*!40000 ALTER TABLE `t_anexos_solicitud` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_anexos_bi
BEFORE INSERT ON t_anexos_solicitud
FOR EACH ROW
BEGIN
    DECLARE v_estado VARCHAR(30);

    IF NEW.id_solicitud IS NOT NULL THEN
        SELECT estado_solicitud INTO v_estado
        FROM t_solicitudes WHERE id_solicitud = NEW.id_solicitud;
        IF v_estado IN ('Aprobada', 'Rechazada', 'Cancelada') THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'No se pueden adjuntar anexos a una solicitud ya resuelta';
        END IF;
    END IF;

    IF NEW.fecha_carga IS NULL THEN
        SET NEW.fecha_carga = NOW();
    END IF;
    IF NEW.estado_documento IS NULL THEN
        SET NEW.estado_documento = 'Cargado';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_anexos_bu
BEFORE UPDATE ON t_anexos_solicitud
FOR EACH ROW
BEGIN
    IF NOT (NEW.id_solicitud <=> OLD.id_solicitud) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'No se puede mover un anexo a otra solicitud';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_anexos_bd
BEFORE DELETE ON t_anexos_solicitud
FOR EACH ROW
BEGIN
    DECLARE v_estado VARCHAR(30);

    IF OLD.id_solicitud IS NOT NULL THEN
        SELECT estado_solicitud INTO v_estado
        FROM t_solicitudes WHERE id_solicitud = OLD.id_solicitud;
        IF v_estado IN ('Aprobada', 'Rechazada', 'Cancelada') THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'No se pueden eliminar anexos de una solicitud ya resuelta';
        END IF;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `t_aspirante`
--

DROP TABLE IF EXISTS `t_aspirante`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_aspirante` (
  `id_aspirante` int(11) NOT NULL AUTO_INCREMENT,
  `numero_documento` varchar(30) NOT NULL,
  `tipo_documento` varchar(30) DEFAULT NULL,
  `nombre_aspirante` varchar(100) DEFAULT NULL,
  `apellido_aspirante` varchar(100) DEFAULT NULL,
  `fecha_nacimiento` datetime DEFAULT NULL,
  `correo_electronico` varchar(150) DEFAULT NULL,
  `numero_celular` varchar(20) DEFAULT NULL,
  `estado_aspirante` varchar(20) DEFAULT NULL,
  `fecha_registro` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id_aspirante`),
  UNIQUE KEY `uk_aspirante_documento` (`numero_documento`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_aspirante`
--

LOCK TABLES `t_aspirante` WRITE;
/*!40000 ALTER TABLE `t_aspirante` DISABLE KEYS */;
INSERT INTO `t_aspirante` VALUES (1,'1090909090','CC','Camila','Herrera','1997-01-14 00:00:00','camila.herrera@correo.com','3201110001','Seleccionado','2025-04-20 10:00:00'),(2,'1091919191','CC','Felipe','Rojas','1994-06-30 00:00:00','felipe.rojas@correo.com','3201110002','En proceso','2025-04-22 11:00:00'),(3,'1092929292','CC','Natalia','Vargas','1996-10-12 00:00:00','natalia.vargas@correo.com','3201110003','Descartado','2025-04-25 12:00:00'),(4,'1093939393','CE','Mateo','Silva','1992-05-08 00:00:00','mateo.silva@correo.com','3201110004','En proceso','2026-08-01 09:00:00'),(5,'1094949494','CC','Isabela','Mejía','2000-12-25 00:00:00','isabela.mejia@correo.com','3201110005','Registrado','2026-09-10 15:00:00');
/*!40000 ALTER TABLE `t_aspirante` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_aspirante_bi
BEFORE INSERT ON t_aspirante
FOR EACH ROW
BEGIN
    SET NEW.nombre_aspirante   = TRIM(NEW.nombre_aspirante);
    SET NEW.apellido_aspirante = TRIM(NEW.apellido_aspirante);

    IF NEW.correo_electronico IS NOT NULL THEN
        SET NEW.correo_electronico = LOWER(TRIM(NEW.correo_electronico));
        IF NEW.correo_electronico NOT LIKE '%_@_%._%' THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'El correo electronico no tiene un formato valido';
        END IF;
    END IF;

    IF NEW.fecha_nacimiento IS NOT NULL AND NEW.fecha_nacimiento > NOW() THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La fecha de nacimiento no puede estar en el futuro';
    END IF;

    IF NEW.estado_aspirante IS NULL THEN
        SET NEW.estado_aspirante = 'Activo';
    END IF;
    IF NEW.fecha_registro IS NULL THEN
        SET NEW.fecha_registro = NOW();
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_aspirante_bu
BEFORE UPDATE ON t_aspirante
FOR EACH ROW
BEGIN
    SET NEW.nombre_aspirante   = TRIM(NEW.nombre_aspirante);
    SET NEW.apellido_aspirante = TRIM(NEW.apellido_aspirante);

    IF NEW.correo_electronico IS NOT NULL THEN
        SET NEW.correo_electronico = LOWER(TRIM(NEW.correo_electronico));
        IF NEW.correo_electronico NOT LIKE '%_@_%._%' THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'El correo electronico no tiene un formato valido';
        END IF;
    END IF;

    IF NEW.fecha_nacimiento IS NOT NULL AND NEW.fecha_nacimiento > NOW() THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La fecha de nacimiento no puede estar en el futuro';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `t_autorizaciones`
--

DROP TABLE IF EXISTS `t_autorizaciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_autorizaciones` (
  `id_autorizaciones` int(11) NOT NULL AUTO_INCREMENT,
  `id_solicitud` int(11) DEFAULT NULL,
  `id_autorizador` int(11) DEFAULT NULL,
  `id_usuario_responsable` int(11) DEFAULT NULL,
  `ronda` int(11) DEFAULT NULL,
  `nivel` int(11) DEFAULT NULL,
  `decision` varchar(30) DEFAULT NULL,
  `observacion` varchar(500) DEFAULT NULL,
  `fecha_asignacion` datetime DEFAULT current_timestamp(),
  `fecha_limite` datetime DEFAULT NULL,
  `fecha_decision` datetime DEFAULT NULL,
  PRIMARY KEY (`id_autorizaciones`),
  KEY `fk_autorizaciones_solicitud` (`id_solicitud`),
  KEY `fk_autorizaciones_autorizador` (`id_autorizador`),
  KEY `fk_autorizaciones_usuario` (`id_usuario_responsable`),
  CONSTRAINT `fk_autorizaciones_autorizador` FOREIGN KEY (`id_autorizador`) REFERENCES `t_empleado` (`id_empleado`),
  CONSTRAINT `fk_autorizaciones_solicitud` FOREIGN KEY (`id_solicitud`) REFERENCES `t_solicitudes` (`id_solicitud`),
  CONSTRAINT `fk_autorizaciones_usuario` FOREIGN KEY (`id_usuario_responsable`) REFERENCES `t_usuarios` (`id_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_autorizaciones`
--

LOCK TABLES `t_autorizaciones` WRITE;
/*!40000 ALTER TABLE `t_autorizaciones` DISABLE KEYS */;
INSERT INTO `t_autorizaciones` VALUES (1,1,3,3,1,1,'Aprobada','Sin inconvenientes','2026-09-20 09:05:00','2026-09-23 09:05:00','2026-09-21 09:00:00'),(2,1,2,2,1,2,'Aprobada','Confirmado por TH','2026-09-21 09:05:00','2026-09-24 09:05:00','2026-09-22 10:00:00'),(3,3,3,3,1,1,'Aprobada',NULL,'2026-10-01 08:35:00','2026-10-03 08:35:00','2026-10-01 15:00:00'),(4,5,4,4,1,1,'Pendiente',NULL,'2026-10-08 14:05:00','2026-10-11 14:05:00',NULL),(5,6,4,4,1,1,'Rechazada','Soporte no válido','2026-10-10 11:05:00','2026-10-13 11:05:00','2026-10-11 09:00:00'),(6,7,3,3,1,1,'Aprobada','Se acepta la renuncia','2026-10-12 16:10:00','2026-10-15 16:10:00','2026-10-13 10:00:00'),(7,7,2,2,1,2,'Pendiente',NULL,'2026-10-13 10:05:00','2026-10-16 10:05:00',NULL),(8,8,1,1,1,1,'Pendiente',NULL,'2026-10-14 09:35:00','2026-10-17 09:35:00',NULL);
/*!40000 ALTER TABLE `t_autorizaciones` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_autorizaciones_bi
BEFORE INSERT ON t_autorizaciones
FOR EACH ROW
BEGIN
    DECLARE v_estado_sol  VARCHAR(30);
    DECLARE v_solicitante INT;
    DECLARE v_estado_aut  VARCHAR(30);
    DECLARE v_usuario_aut INT;
    DECLARE v_dup         INT DEFAULT 0;

    IF NEW.id_solicitud IS NULL OR NEW.id_autorizador IS NULL THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La autorizacion requiere solicitud y autorizador';
    END IF;

    SELECT estado_solicitud, id_empleado INTO v_estado_sol, v_solicitante
    FROM t_solicitudes WHERE id_solicitud = NEW.id_solicitud;

    IF v_estado_sol IN ('Aprobada', 'Rechazada', 'Cancelada') THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La solicitud ya fue resuelta; no admite nuevas autorizaciones';
    END IF;

    IF NEW.id_autorizador = v_solicitante THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El autorizador no puede ser el mismo solicitante';
    END IF;

    SELECT estado_laboral, id_usuario INTO v_estado_aut, v_usuario_aut
    FROM t_empleado WHERE id_empleado = NEW.id_autorizador;
    IF COALESCE(v_estado_aut, 'Activo') <> 'Activo' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El autorizador no esta activo';
    END IF;

    -- Valores por defecto
    IF NEW.id_usuario_responsable IS NULL THEN
        SET NEW.id_usuario_responsable = v_usuario_aut;
    END IF;
    IF NEW.ronda IS NULL THEN SET NEW.ronda = 1; END IF;
    IF NEW.nivel IS NULL THEN SET NEW.nivel = 1; END IF;
    IF NEW.decision IS NULL THEN SET NEW.decision = 'Pendiente'; END IF;
    IF NEW.fecha_asignacion IS NULL THEN SET NEW.fecha_asignacion = NOW(); END IF;

    IF NEW.decision IN ('Aprobada', 'Rechazada') AND NEW.fecha_decision IS NULL THEN
        SET NEW.fecha_decision = NOW();
    END IF;

    IF NEW.fecha_limite IS NOT NULL AND NEW.fecha_limite < NEW.fecha_asignacion THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La fecha limite no puede ser anterior a la fecha de asignacion';
    END IF;

    -- No repetir autorizador en la misma ronda y nivel
    SELECT COUNT(*) INTO v_dup
    FROM t_autorizaciones
    WHERE id_solicitud = NEW.id_solicitud
      AND ronda = NEW.ronda
      AND nivel = NEW.nivel
      AND id_autorizador = NEW.id_autorizador;
    IF v_dup > 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Ya existe esa autorizacion para la solicitud, ronda y nivel';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_autorizaciones_ai
AFTER INSERT ON t_autorizaciones
FOR EACH ROW
BEGIN
    -- La solicitud queda asignada al autorizador y pasa a "En autorizacion"
    UPDATE t_solicitudes
    SET id_autorizador   = NEW.id_autorizador,
        estado_solicitud = CASE WHEN estado_solicitud = 'Pendiente'
                                THEN 'En autorizacion' ELSE estado_solicitud END
    WHERE id_solicitud = NEW.id_solicitud
      AND COALESCE(estado_solicitud, 'Pendiente') NOT IN ('Aprobada', 'Rechazada', 'Cancelada');
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_autorizaciones_bu
BEFORE UPDATE ON t_autorizaciones
FOR EACH ROW
BEGIN
    IF NOT (NEW.id_solicitud <=> OLD.id_solicitud) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'No se puede cambiar la solicitud de una autorizacion';
    END IF;

    -- Una decision tomada no se modifica
    IF OLD.decision IN ('Aprobada', 'Rechazada') THEN
        IF NOT (NEW.decision <=> OLD.decision)
           OR NOT (NEW.id_autorizador <=> OLD.id_autorizador) THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'La decision ya fue registrada y no se puede modificar';
        END IF;
    END IF;

    -- Al decidir: rechazar exige observacion y se estampa la fecha
    IF NEW.decision IN ('Aprobada', 'Rechazada')
       AND COALESCE(OLD.decision, '') NOT IN ('Aprobada', 'Rechazada') THEN
        IF NEW.decision = 'Rechazada'
           AND (NEW.observacion IS NULL OR TRIM(NEW.observacion) = '') THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'Para rechazar debe indicar una observacion';
        END IF;
        IF NEW.fecha_decision IS NULL THEN
            SET NEW.fecha_decision = NOW();
        END IF;
    END IF;

    IF NEW.fecha_limite IS NOT NULL AND NEW.fecha_asignacion IS NOT NULL
       AND NEW.fecha_limite < NEW.fecha_asignacion THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La fecha limite no puede ser anterior a la fecha de asignacion';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_autorizaciones_au
AFTER UPDATE ON t_autorizaciones
FOR EACH ROW
BEGIN
    DECLARE v_pendientes INT DEFAULT 0;

    -- Una sola decision "Rechazada" rechaza la solicitud
    IF NEW.decision = 'Rechazada' AND COALESCE(OLD.decision, '') <> 'Rechazada' THEN
        UPDATE t_solicitudes
        SET estado_solicitud = 'Rechazada'
        WHERE id_solicitud = NEW.id_solicitud
          AND COALESCE(estado_solicitud, 'Pendiente') NOT IN ('Aprobada', 'Rechazada', 'Cancelada');
    END IF;

    -- Se aprueba cuando no queda ninguna autorizacion pendiente
    IF NEW.decision = 'Aprobada' AND COALESCE(OLD.decision, '') <> 'Aprobada' THEN
        SELECT COUNT(*) INTO v_pendientes
        FROM t_autorizaciones
        WHERE id_solicitud = NEW.id_solicitud
          AND (decision IS NULL OR decision = 'Pendiente');

        IF v_pendientes = 0 THEN
            UPDATE t_solicitudes
            SET estado_solicitud = 'Aprobada'
            WHERE id_solicitud = NEW.id_solicitud
              AND COALESCE(estado_solicitud, 'Pendiente') NOT IN ('Aprobada', 'Rechazada', 'Cancelada');
        END IF;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_autorizaciones_bd
BEFORE DELETE ON t_autorizaciones
FOR EACH ROW
BEGIN
    IF OLD.decision IN ('Aprobada', 'Rechazada') THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'No se pueden eliminar autorizaciones con decision registrada';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `t_cargo`
--

DROP TABLE IF EXISTS `t_cargo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_cargo` (
  `id_cargo` int(11) NOT NULL AUTO_INCREMENT,
  `nombre_cargo` varchar(100) NOT NULL,
  `descripcion_cargo` varchar(500) DEFAULT NULL,
  `estado_cargo` varchar(20) DEFAULT 'Activo',
  PRIMARY KEY (`id_cargo`),
  UNIQUE KEY `uk_cargo_nombre` (`nombre_cargo`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_cargo`
--

LOCK TABLES `t_cargo` WRITE;
/*!40000 ALTER TABLE `t_cargo` DISABLE KEYS */;
INSERT INTO `t_cargo` VALUES (1,'Gerente General','Dirección general de la empresa','Activo'),(2,'Analista de Talento Humano','Gestión de personal y nómina','Activo'),(3,'Jefe de Área','Coordina un equipo de trabajo','Activo'),(4,'Desarrollador de Software','Desarrollo y mantenimiento de sistemas','Activo'),(5,'Auxiliar Administrativo','Apoyo en tareas administrativas','Activo');
/*!40000 ALTER TABLE `t_cargo` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_cargo_bi
BEFORE INSERT ON t_cargo
FOR EACH ROW
BEGIN
    SET NEW.nombre_cargo = TRIM(NEW.nombre_cargo);
    IF NEW.estado_cargo IS NULL THEN
        SET NEW.estado_cargo = 'Activo';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_cargo_bu
BEFORE UPDATE ON t_cargo
FOR EACH ROW
BEGIN
    DECLARE v_activos INT DEFAULT 0;

    SET NEW.nombre_cargo = TRIM(NEW.nombre_cargo);

    -- No inactivar un cargo con empleados activos
    IF NEW.estado_cargo = 'Inactivo' AND COALESCE(OLD.estado_cargo, '') <> 'Inactivo' THEN
        SELECT COUNT(*) INTO v_activos
        FROM t_empleado
        WHERE id_cargo = NEW.id_cargo AND estado_laboral = 'Activo';

        IF v_activos > 0 THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'No se puede inactivar el cargo: tiene empleados activos';
        END IF;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `t_documentos_empleado`
--

DROP TABLE IF EXISTS `t_documentos_empleado`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_documentos_empleado` (
  `id_documento_empleado` int(11) NOT NULL AUTO_INCREMENT,
  `id_empleado` int(11) DEFAULT NULL,
  `id_usuario_cargado` int(11) DEFAULT NULL,
  `tipo_documento` varchar(30) DEFAULT NULL,
  `nombre_archivo` varchar(255) DEFAULT NULL,
  `ruta_archivo` varchar(500) DEFAULT NULL,
  `fecha_carga` datetime DEFAULT current_timestamp(),
  `fecha_vencimiento` datetime DEFAULT NULL,
  `estado_documento` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`id_documento_empleado`),
  KEY `fk_docemp_empleado` (`id_empleado`),
  KEY `fk_docemp_usuario` (`id_usuario_cargado`),
  CONSTRAINT `fk_docemp_empleado` FOREIGN KEY (`id_empleado`) REFERENCES `t_empleado` (`id_empleado`),
  CONSTRAINT `fk_docemp_usuario` FOREIGN KEY (`id_usuario_cargado`) REFERENCES `t_usuarios` (`id_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_documentos_empleado`
--

LOCK TABLES `t_documentos_empleado` WRITE;
/*!40000 ALTER TABLE `t_documentos_empleado` DISABLE KEYS */;
INSERT INTO `t_documentos_empleado` VALUES (1,5,2,'Cédula','cedula_sofia_diaz.pdf','/archivos/empleados/5/cedula_sofia_diaz.pdf','2023-02-06 09:00:00',NULL,'Validado'),(2,5,2,'Contrato','contrato_sofia_diaz.pdf','/archivos/empleados/5/contrato_sofia_diaz.pdf','2023-02-06 09:10:00','2026-02-06 00:00:00','Validado'),(3,7,2,'Cédula','cedula_valentina_torres.pdf','/archivos/empleados/7/cedula_valentina_torres.pdf','2025-06-02 09:00:00',NULL,'Validado'),(4,7,2,'Examen médico','examen_valentina_torres.pdf','/archivos/empleados/7/examen_valentina_torres.pdf','2025-06-02 09:20:00','2026-06-02 00:00:00','Validado'),(5,8,2,'Cédula','cedula_daniel_castro.pdf','/archivos/empleados/8/cedula_daniel_castro.pdf','2025-09-15 09:00:00',NULL,'Pendiente'),(6,8,2,'Hoja de vida','hv_daniel_castro.pdf','/archivos/empleados/8/hv_daniel_castro.pdf','2025-09-15 09:30:00',NULL,'Rechazado');
/*!40000 ALTER TABLE `t_documentos_empleado` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_docemp_bi
BEFORE INSERT ON t_documentos_empleado
FOR EACH ROW
BEGIN
    IF NEW.fecha_carga IS NULL THEN
        SET NEW.fecha_carga = NOW();
    END IF;

    IF NEW.fecha_vencimiento IS NOT NULL
       AND DATE(NEW.fecha_vencimiento) < DATE(NEW.fecha_carga) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La fecha de vencimiento no puede ser anterior a la fecha de carga';
    END IF;

    IF NEW.estado_documento IS NULL OR NEW.estado_documento IN ('Vigente', 'Vencido') THEN
        IF NEW.fecha_vencimiento IS NOT NULL
           AND DATE(NEW.fecha_vencimiento) < CURDATE() THEN
            SET NEW.estado_documento = 'Vencido';
        ELSE
            SET NEW.estado_documento = 'Vigente';
        END IF;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_docemp_bu
BEFORE UPDATE ON t_documentos_empleado
FOR EACH ROW
BEGIN
    IF NEW.fecha_vencimiento IS NOT NULL AND NEW.fecha_carga IS NOT NULL
       AND DATE(NEW.fecha_vencimiento) < DATE(NEW.fecha_carga) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La fecha de vencimiento no puede ser anterior a la fecha de carga';
    END IF;

    -- Recalcular solo si el estado es automatico (no tocar Anulado, Rechazado, etc.)
    IF NEW.estado_documento IS NULL OR NEW.estado_documento IN ('Vigente', 'Vencido') THEN
        IF NEW.fecha_vencimiento IS NOT NULL
           AND DATE(NEW.fecha_vencimiento) < CURDATE() THEN
            SET NEW.estado_documento = 'Vencido';
        ELSE
            SET NEW.estado_documento = 'Vigente';
        END IF;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `t_empleado`
--

DROP TABLE IF EXISTS `t_empleado`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_empleado` (
  `id_empleado` int(11) NOT NULL AUTO_INCREMENT,
  `id_usuario` int(11) NOT NULL,
  `id_cargo` int(11) DEFAULT NULL,
  `numero_documento` varchar(30) NOT NULL,
  `tipo_documento` varchar(30) DEFAULT NULL,
  `nombre_empleado` varchar(100) DEFAULT NULL,
  `apellido_empleado` varchar(100) DEFAULT NULL,
  `fecha_nacimiento` datetime DEFAULT NULL,
  `correo_personal` varchar(150) DEFAULT NULL,
  `numero_celular` varchar(20) DEFAULT NULL,
  `fecha_ingreso` datetime DEFAULT NULL,
  `fecha_retiro` datetime DEFAULT NULL,
  `estado_laboral` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`id_empleado`),
  UNIQUE KEY `uk_empleado_usuario` (`id_usuario`),
  UNIQUE KEY `uk_empleado_documento` (`numero_documento`),
  KEY `fk_empleado_cargo` (`id_cargo`),
  CONSTRAINT `fk_empleado_cargo` FOREIGN KEY (`id_cargo`) REFERENCES `t_cargo` (`id_cargo`),
  CONSTRAINT `fk_empleado_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `t_usuarios` (`id_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_empleado`
--

LOCK TABLES `t_empleado` WRITE;
/*!40000 ALTER TABLE `t_empleado` DISABLE KEYS */;
INSERT INTO `t_empleado` VALUES (1,1,1,'1010101010','CC','Carlos','Ramírez','1978-04-15 00:00:00','carlos.r@gmail.com','3101110001','2020-01-15 00:00:00',NULL,'Activo'),(2,2,2,'1020202020','CC','María','Gómez','1989-08-22 00:00:00','maria.g@gmail.com','3101110002','2021-03-01 00:00:00',NULL,'Activo'),(3,3,3,'1030303030','CC','Juan','Pérez','1985-11-30 00:00:00','juan.p@gmail.com','3101110003','2021-05-10 00:00:00',NULL,'Activo'),(4,4,3,'1040404040','CC','Laura','Martínez','1990-02-05 00:00:00','laura.m@gmail.com','3101110004','2022-01-17 00:00:00',NULL,'Activo'),(5,5,4,'1050505050','CC','Sofía','Díaz','1995-07-19 00:00:00','sofia.d@gmail.com','3101110005','2023-02-06 00:00:00',NULL,'Activo'),(6,6,4,'1060606060','CC','Andrés','Ruiz','1993-12-01 00:00:00','andres.r@gmail.com','3101110006','2022-08-01 00:00:00','2025-05-31 00:00:00','Retirado'),(7,7,4,'1070707070','CC','Valentina','Torres','1998-03-27 00:00:00','valentina.t@gmail.com','3101110007','2025-06-02 00:00:00',NULL,'Activo'),(8,8,5,'1080808080','CC','Daniel','Castro','1999-09-09 00:00:00','daniel.c@gmail.com','3101110008','2025-09-15 00:00:00',NULL,'Activo');
/*!40000 ALTER TABLE `t_empleado` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_empleado_bi
BEFORE INSERT ON t_empleado
FOR EACH ROW
BEGIN
    DECLARE v_estado_cargo VARCHAR(20);

    SET NEW.nombre_empleado   = TRIM(NEW.nombre_empleado);
    SET NEW.apellido_empleado = TRIM(NEW.apellido_empleado);
    IF NEW.correo_personal IS NOT NULL THEN
        SET NEW.correo_personal = LOWER(TRIM(NEW.correo_personal));
    END IF;

    IF NEW.estado_laboral IS NULL THEN
        SET NEW.estado_laboral = 'Activo';
    END IF;

    IF NEW.fecha_retiro IS NOT NULL AND NEW.fecha_ingreso IS NOT NULL
       AND NEW.fecha_retiro < NEW.fecha_ingreso THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La fecha de retiro no puede ser anterior a la fecha de ingreso';
    END IF;

    IF NEW.fecha_nacimiento IS NOT NULL AND NEW.fecha_ingreso IS NOT NULL
       AND NEW.fecha_nacimiento >= NEW.fecha_ingreso THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La fecha de nacimiento debe ser anterior a la fecha de ingreso';
    END IF;

    IF NEW.id_cargo IS NOT NULL THEN
        SELECT estado_cargo INTO v_estado_cargo FROM t_cargo WHERE id_cargo = NEW.id_cargo;
        IF COALESCE(v_estado_cargo, 'Activo') <> 'Activo' THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'El cargo asignado esta inactivo';
        END IF;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_empleado_bu
BEFORE UPDATE ON t_empleado
FOR EACH ROW
BEGIN
    DECLARE v_estado_cargo VARCHAR(20);

    SET NEW.nombre_empleado   = TRIM(NEW.nombre_empleado);
    SET NEW.apellido_empleado = TRIM(NEW.apellido_empleado);
    IF NEW.correo_personal IS NOT NULL THEN
        SET NEW.correo_personal = LOWER(TRIM(NEW.correo_personal));
    END IF;

    -- Al pasar a Retirado se asegura la fecha de retiro
    IF NEW.estado_laboral = 'Retirado' AND NEW.fecha_retiro IS NULL THEN
        SET NEW.fecha_retiro = NOW();
    END IF;

    IF NEW.fecha_retiro IS NOT NULL AND NEW.fecha_ingreso IS NOT NULL
       AND NEW.fecha_retiro < NEW.fecha_ingreso THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La fecha de retiro no puede ser anterior a la fecha de ingreso';
    END IF;

    IF NEW.id_cargo IS NOT NULL AND NOT (NEW.id_cargo <=> OLD.id_cargo) THEN
        SELECT estado_cargo INTO v_estado_cargo FROM t_cargo WHERE id_cargo = NEW.id_cargo;
        IF COALESCE(v_estado_cargo, 'Activo') <> 'Activo' THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'El cargo asignado esta inactivo';
        END IF;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_empleado_au
AFTER UPDATE ON t_empleado
FOR EACH ROW
BEGIN
    IF NEW.estado_laboral = 'Retirado' AND COALESCE(OLD.estado_laboral, '') <> 'Retirado' THEN
        -- Inactivar el usuario del empleado retirado
        UPDATE t_usuarios
        SET estado_cuenta = 'Inactivo'
        WHERE id_usuario = NEW.id_usuario;

        -- Cerrar sus relaciones jefe/subordinado vigentes
        UPDATE t_empleado_jefe
        SET estado_relacion = 'Inactivo',
            fecha_fin       = COALESCE(fecha_fin, NOW())
        WHERE (id_empleado = NEW.id_empleado OR id_jefe = NEW.id_empleado)
          AND estado_relacion = 'Activo';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `t_empleado_jefe`
--

DROP TABLE IF EXISTS `t_empleado_jefe`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_empleado_jefe` (
  `id_empleado_jefe` int(11) NOT NULL AUTO_INCREMENT,
  `id_empleado` int(11) DEFAULT NULL,
  `id_jefe` int(11) DEFAULT NULL,
  `fecha_inicio` datetime DEFAULT NULL,
  `fecha_fin` datetime DEFAULT NULL,
  `estado_relacion` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`id_empleado_jefe`),
  KEY `fk_empjefe_empleado` (`id_empleado`),
  KEY `fk_empjefe_jefe` (`id_jefe`),
  CONSTRAINT `fk_empjefe_empleado` FOREIGN KEY (`id_empleado`) REFERENCES `t_empleado` (`id_empleado`),
  CONSTRAINT `fk_empjefe_jefe` FOREIGN KEY (`id_jefe`) REFERENCES `t_empleado` (`id_empleado`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_empleado_jefe`
--

LOCK TABLES `t_empleado_jefe` WRITE;
/*!40000 ALTER TABLE `t_empleado_jefe` DISABLE KEYS */;
INSERT INTO `t_empleado_jefe` VALUES (1,3,1,'2021-05-10 00:00:00',NULL,'Vigente'),(2,4,1,'2022-01-17 00:00:00',NULL,'Vigente'),(3,5,3,'2023-02-06 00:00:00',NULL,'Vigente'),(4,6,3,'2022-08-01 00:00:00','2025-05-31 00:00:00','Finalizada'),(5,7,3,'2025-06-02 00:00:00',NULL,'Vigente'),(6,8,4,'2025-09-15 00:00:00',NULL,'Vigente');
/*!40000 ALTER TABLE `t_empleado_jefe` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_empleado_jefe_bi
BEFORE INSERT ON t_empleado_jefe
FOR EACH ROW
BEGIN
    DECLARE v_estado_jefe VARCHAR(30);
    DECLARE v_otros INT DEFAULT 0;

    IF NEW.id_empleado IS NOT NULL AND NEW.id_jefe IS NOT NULL
       AND NEW.id_empleado = NEW.id_jefe THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Un empleado no puede ser su propio jefe';
    END IF;

    IF NEW.estado_relacion IS NULL THEN
        SET NEW.estado_relacion = 'Activo';
    END IF;
    IF NEW.fecha_inicio IS NULL THEN
        SET NEW.fecha_inicio = NOW();
    END IF;

    IF NEW.fecha_fin IS NOT NULL AND NEW.fecha_fin < NEW.fecha_inicio THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La fecha fin no puede ser anterior a la fecha de inicio';
    END IF;

    IF NEW.estado_relacion = 'Activo' AND NEW.id_empleado IS NOT NULL
       AND NEW.id_jefe IS NOT NULL THEN
        SELECT estado_laboral INTO v_estado_jefe
        FROM t_empleado WHERE id_empleado = NEW.id_jefe;
        IF COALESCE(v_estado_jefe, 'Activo') <> 'Activo' THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'El jefe no esta activo';
        END IF;

        -- Solo un jefe activo por empleado
        SELECT COUNT(*) INTO v_otros
        FROM t_empleado_jefe
        WHERE id_empleado = NEW.id_empleado AND estado_relacion = 'Activo';
        IF v_otros > 0 THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'El empleado ya tiene un jefe activo; cierre la relacion anterior';
        END IF;

        -- Evitar relacion circular directa (A jefe de B y B jefe de A)
        SELECT COUNT(*) INTO v_otros
        FROM t_empleado_jefe
        WHERE id_empleado = NEW.id_jefe AND id_jefe = NEW.id_empleado
          AND estado_relacion = 'Activo';
        IF v_otros > 0 THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'Relacion circular: el jefe ya es subordinado de este empleado';
        END IF;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_empleado_jefe_bu
BEFORE UPDATE ON t_empleado_jefe
FOR EACH ROW
BEGIN
    DECLARE v_estado_jefe VARCHAR(30);
    DECLARE v_otros INT DEFAULT 0;

    IF NEW.id_empleado IS NOT NULL AND NEW.id_jefe IS NOT NULL
       AND NEW.id_empleado = NEW.id_jefe THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Un empleado no puede ser su propio jefe';
    END IF;

    -- Al inactivar la relacion se cierra con fecha fin
    IF NEW.estado_relacion = 'Inactivo' AND NEW.fecha_fin IS NULL THEN
        SET NEW.fecha_fin = NOW();
    END IF;

    IF NEW.fecha_fin IS NOT NULL AND NEW.fecha_inicio IS NOT NULL
       AND NEW.fecha_fin < NEW.fecha_inicio THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La fecha fin no puede ser anterior a la fecha de inicio';
    END IF;

    -- Validaciones solo si la relacion queda activa y algo relevante cambio
    IF NEW.estado_relacion = 'Activo' AND NEW.id_empleado IS NOT NULL
       AND NEW.id_jefe IS NOT NULL
       AND (COALESCE(OLD.estado_relacion, '') <> 'Activo'
            OR NOT (NEW.id_empleado <=> OLD.id_empleado)
            OR NOT (NEW.id_jefe <=> OLD.id_jefe)) THEN

        SELECT estado_laboral INTO v_estado_jefe
        FROM t_empleado WHERE id_empleado = NEW.id_jefe;
        IF COALESCE(v_estado_jefe, 'Activo') <> 'Activo' THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'El jefe no esta activo';
        END IF;

        SELECT COUNT(*) INTO v_otros
        FROM t_empleado_jefe
        WHERE id_empleado = NEW.id_empleado AND estado_relacion = 'Activo'
          AND id_empleado_jefe <> NEW.id_empleado_jefe;
        IF v_otros > 0 THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'El empleado ya tiene un jefe activo; cierre la relacion anterior';
        END IF;

        SELECT COUNT(*) INTO v_otros
        FROM t_empleado_jefe
        WHERE id_empleado = NEW.id_jefe AND id_jefe = NEW.id_empleado
          AND estado_relacion = 'Activo';
        IF v_otros > 0 THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'Relacion circular: el jefe ya es subordinado de este empleado';
        END IF;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `t_ingreso`
--

DROP TABLE IF EXISTS `t_ingreso`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_ingreso` (
  `id_ingreso` int(11) NOT NULL AUTO_INCREMENT,
  `id_empleado` int(11) NOT NULL,
  `id_vacante` int(11) NOT NULL,
  `id_responsable_th` int(11) DEFAULT NULL,
  `id_jefe_inmediato` int(11) DEFAULT NULL,
  `gestionar_ingreso` varchar(30) DEFAULT NULL,
  `validacion_documental` varchar(30) DEFAULT NULL,
  `vinculacion` varchar(30) DEFAULT NULL,
  `controlar_cumplimientos_requisitos` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`id_ingreso`),
  UNIQUE KEY `uk_ingreso_empleado` (`id_empleado`),
  UNIQUE KEY `uk_ingreso_vacante` (`id_vacante`),
  KEY `fk_ingreso_responsable` (`id_responsable_th`),
  KEY `fk_ingreso_jefe` (`id_jefe_inmediato`),
  CONSTRAINT `fk_ingreso_empleado` FOREIGN KEY (`id_empleado`) REFERENCES `t_empleado` (`id_empleado`),
  CONSTRAINT `fk_ingreso_jefe` FOREIGN KEY (`id_jefe_inmediato`) REFERENCES `t_empleado` (`id_empleado`),
  CONSTRAINT `fk_ingreso_responsable` FOREIGN KEY (`id_responsable_th`) REFERENCES `t_empleado` (`id_empleado`),
  CONSTRAINT `fk_ingreso_vacante` FOREIGN KEY (`id_vacante`) REFERENCES `t_vacantes` (`id_vacante`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_ingreso`
--

LOCK TABLES `t_ingreso` WRITE;
/*!40000 ALTER TABLE `t_ingreso` DISABLE KEYS */;
INSERT INTO `t_ingreso` VALUES (1,7,1,2,3,'Completado','Completada','Vinculado','Cumple'),(2,8,2,2,4,'En proceso','Pendiente','Pendiente','No cumple');
/*!40000 ALTER TABLE `t_ingreso` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_ingreso_bi
BEFORE INSERT ON t_ingreso
FOR EACH ROW
BEGIN
    DECLARE v_estado VARCHAR(30);

    SELECT estado_vacante INTO v_estado FROM t_vacantes WHERE id_vacante = NEW.id_vacante;
    IF COALESCE(v_estado, 'Abierta') <> 'Abierta' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La vacante no esta abierta; no se puede registrar el ingreso';
    END IF;

    IF NEW.id_responsable_th IS NOT NULL THEN
        SELECT estado_laboral INTO v_estado FROM t_empleado WHERE id_empleado = NEW.id_responsable_th;
        IF COALESCE(v_estado, 'Activo') <> 'Activo' THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'El responsable de Talento Humano no esta activo';
        END IF;
    END IF;

    IF NEW.id_jefe_inmediato IS NOT NULL THEN
        SELECT estado_laboral INTO v_estado FROM t_empleado WHERE id_empleado = NEW.id_jefe_inmediato;
        IF COALESCE(v_estado, 'Activo') <> 'Activo' THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'El jefe inmediato no esta activo';
        END IF;
    END IF;

    -- Etapas del proceso inician en Pendiente
    IF NEW.gestionar_ingreso IS NULL THEN SET NEW.gestionar_ingreso = 'Pendiente'; END IF;
    IF NEW.validacion_documental IS NULL THEN SET NEW.validacion_documental = 'Pendiente'; END IF;
    IF NEW.vinculacion IS NULL THEN SET NEW.vinculacion = 'Pendiente'; END IF;
    IF NEW.controlar_cumplimientos_requisitos IS NULL THEN
        SET NEW.controlar_cumplimientos_requisitos = 'Pendiente';
    END IF;

    IF NEW.vinculacion = 'Completado' AND NEW.validacion_documental <> 'Completado' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'No se puede completar la vinculacion sin validacion documental completada';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_ingreso_ai
AFTER INSERT ON t_ingreso
FOR EACH ROW
BEGIN
    -- La vacante queda cubierta (trg_vacantes_au descarta las demas postulaciones)
    UPDATE t_vacantes
    SET estado_vacante = 'Cubierta'
    WHERE id_vacante = NEW.id_vacante
      AND estado_vacante = 'Abierta';
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_ingreso_bu
BEFORE UPDATE ON t_ingreso
FOR EACH ROW
BEGIN
    IF NEW.id_empleado <> OLD.id_empleado OR NEW.id_vacante <> OLD.id_vacante THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'No se puede cambiar el empleado ni la vacante de un ingreso';
    END IF;

    IF NEW.vinculacion = 'Completado'
       AND COALESCE(NEW.validacion_documental, '') <> 'Completado' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'No se puede completar la vinculacion sin validacion documental completada';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_ingreso_au
AFTER UPDATE ON t_ingreso
FOR EACH ROW
BEGIN
    -- Vinculacion completada: el empleado queda activo y con fecha de ingreso
    IF NEW.vinculacion = 'Completado' AND COALESCE(OLD.vinculacion, '') <> 'Completado' THEN
        UPDATE t_empleado
        SET estado_laboral = 'Activo',
            fecha_ingreso  = COALESCE(fecha_ingreso, NOW())
        WHERE id_empleado = NEW.id_empleado;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `t_postulacion`
--

DROP TABLE IF EXISTS `t_postulacion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_postulacion` (
  `id_postulacion` int(11) NOT NULL AUTO_INCREMENT,
  `id_vacante` int(11) NOT NULL,
  `id_aspirante` int(11) NOT NULL,
  `fecha_postulacion` datetime DEFAULT current_timestamp(),
  `estado_postulacion` varchar(30) DEFAULT NULL,
  `observacion` varchar(500) DEFAULT NULL,
  PRIMARY KEY (`id_postulacion`),
  UNIQUE KEY `uk_postulacion_vacante_aspirante` (`id_vacante`,`id_aspirante`),
  KEY `fk_postulacion_aspirante` (`id_aspirante`),
  CONSTRAINT `fk_postulacion_aspirante` FOREIGN KEY (`id_aspirante`) REFERENCES `t_aspirante` (`id_aspirante`),
  CONSTRAINT `fk_postulacion_vacante` FOREIGN KEY (`id_vacante`) REFERENCES `t_vacantes` (`id_vacante`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_postulacion`
--

LOCK TABLES `t_postulacion` WRITE;
/*!40000 ALTER TABLE `t_postulacion` DISABLE KEYS */;
INSERT INTO `t_postulacion` VALUES (1,1,1,'2025-04-21 08:00:00','Seleccionado','Cumple todos los requisitos'),(2,1,3,'2025-04-26 08:00:00','Descartado','No cumple experiencia mínima'),(3,2,2,'2025-04-23 08:00:00','Seleccionado','Buen perfil administrativo'),(4,3,4,'2026-08-02 08:00:00','En revisión',NULL),(5,4,4,'2026-08-03 08:00:00','En revisión','Postulado también a vacante de desarrollo'),(6,4,5,'2026-09-11 08:00:00','Recibida',NULL);
/*!40000 ALTER TABLE `t_postulacion` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_postulacion_bi
BEFORE INSERT ON t_postulacion
FOR EACH ROW
BEGIN
    DECLARE v_estado_vac VARCHAR(30);
    DECLARE v_estado_asp VARCHAR(20);

    SELECT estado_vacante INTO v_estado_vac
    FROM t_vacantes WHERE id_vacante = NEW.id_vacante;
    IF COALESCE(v_estado_vac, 'Abierta') <> 'Abierta' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La vacante no esta abierta para postulaciones';
    END IF;

    SELECT estado_aspirante INTO v_estado_asp
    FROM t_aspirante WHERE id_aspirante = NEW.id_aspirante;
    IF v_estado_asp = 'Inactivo' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El aspirante esta inactivo';
    END IF;

    IF NEW.estado_postulacion IS NULL THEN
        SET NEW.estado_postulacion = 'Postulado';
    END IF;
    IF NEW.fecha_postulacion IS NULL THEN
        SET NEW.fecha_postulacion = NOW();
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_postulacion_bu
BEFORE UPDATE ON t_postulacion
FOR EACH ROW
BEGIN
    DECLARE v_estado_vac VARCHAR(30);

    IF NEW.id_vacante <> OLD.id_vacante OR NEW.id_aspirante <> OLD.id_aspirante THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'No se puede cambiar la vacante ni el aspirante de una postulacion';
    END IF;

    -- Solo se selecciona a un aspirante mientras la vacante este abierta
    IF NEW.estado_postulacion = 'Seleccionado'
       AND COALESCE(OLD.estado_postulacion, '') <> 'Seleccionado' THEN
        SELECT estado_vacante INTO v_estado_vac
        FROM t_vacantes WHERE id_vacante = NEW.id_vacante;
        IF COALESCE(v_estado_vac, 'Abierta') <> 'Abierta' THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'La vacante ya no esta abierta; no se puede seleccionar aspirante';
        END IF;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `t_respuesta_solicitud`
--

DROP TABLE IF EXISTS `t_respuesta_solicitud`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_respuesta_solicitud` (
  `id_respuesta` int(11) NOT NULL AUTO_INCREMENT,
  `id_solicitud` int(11) NOT NULL,
  `id_usuario_responsable` int(11) DEFAULT NULL,
  `respuesta` varchar(1000) DEFAULT NULL,
  `observacion_responsable` varchar(1000) DEFAULT NULL,
  `fecha_respuesta` datetime DEFAULT NULL,
  PRIMARY KEY (`id_respuesta`),
  UNIQUE KEY `uk_respuesta_solicitud` (`id_solicitud`),
  KEY `fk_respuesta_usuario` (`id_usuario_responsable`),
  CONSTRAINT `fk_respuesta_solicitud` FOREIGN KEY (`id_solicitud`) REFERENCES `t_solicitudes` (`id_solicitud`),
  CONSTRAINT `fk_respuesta_usuario` FOREIGN KEY (`id_usuario_responsable`) REFERENCES `t_usuarios` (`id_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_respuesta_solicitud`
--

LOCK TABLES `t_respuesta_solicitud` WRITE;
/*!40000 ALTER TABLE `t_respuesta_solicitud` DISABLE KEYS */;
INSERT INTO `t_respuesta_solicitud` VALUES (1,1,3,'Aprobada','Disfrute sus vacaciones','2026-09-21 09:00:00'),(2,2,2,'Respondida','Certificado enviado al correo del empleado','2026-09-26 10:00:00'),(3,3,3,'Aprobada',NULL,'2026-10-01 15:00:00'),(4,6,4,'Rechazada','Soporte no corresponde a la fecha pedida','2026-10-11 09:00:00');
/*!40000 ALTER TABLE `t_respuesta_solicitud` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_respuesta_bi
BEFORE INSERT ON t_respuesta_solicitud
FOR EACH ROW
BEGIN
    DECLARE v_estado VARCHAR(30);

    SELECT estado_solicitud INTO v_estado
    FROM t_solicitudes WHERE id_solicitud = NEW.id_solicitud;
    IF v_estado = 'Cancelada' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'No se puede responder una solicitud cancelada';
    END IF;

    IF NEW.id_usuario_responsable IS NOT NULL THEN
        SELECT estado_cuenta INTO v_estado
        FROM t_usuarios WHERE id_usuario = NEW.id_usuario_responsable;
        IF COALESCE(v_estado, 'Activo') <> 'Activo' THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'El usuario responsable no esta activo';
        END IF;
    END IF;

    IF NEW.fecha_respuesta IS NULL THEN
        SET NEW.fecha_respuesta = NOW();
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_respuesta_bu
BEFORE UPDATE ON t_respuesta_solicitud
FOR EACH ROW
BEGIN
    IF NEW.id_solicitud <> OLD.id_solicitud THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'No se puede cambiar la solicitud de una respuesta';
    END IF;

    IF NEW.respuesta IS NOT NULL AND NEW.fecha_respuesta IS NULL THEN
        SET NEW.fecha_respuesta = NOW();
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_respuesta_bd
BEFORE DELETE ON t_respuesta_solicitud
FOR EACH ROW
BEGIN
    SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Las respuestas a solicitudes no se pueden eliminar';
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `t_roles`
--

DROP TABLE IF EXISTS `t_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_roles` (
  `id_rol` int(11) NOT NULL AUTO_INCREMENT,
  `nombre_rol` varchar(80) NOT NULL,
  `descripcion_rol` varchar(255) DEFAULT NULL,
  `estado_rol` varchar(20) DEFAULT 'Activo',
  PRIMARY KEY (`id_rol`),
  UNIQUE KEY `uk_roles_nombre` (`nombre_rol`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_roles`
--

LOCK TABLES `t_roles` WRITE;
/*!40000 ALTER TABLE `t_roles` DISABLE KEYS */;
INSERT INTO `t_roles` VALUES (1,'Administrador','Acceso total al sistema','Activo'),(2,'Talento Humano','Gestiona ingresos, retiros y solicitudes','Activo'),(3,'Jefe Inmediato','Autoriza solicitudes de su equipo','Activo'),(4,'Empleado','Radica solicitudes y consulta su expediente','Activo');
/*!40000 ALTER TABLE `t_roles` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_roles_bi
BEFORE INSERT ON t_roles
FOR EACH ROW
BEGIN
    SET NEW.nombre_rol = TRIM(NEW.nombre_rol);
    IF NEW.estado_rol IS NULL THEN
        SET NEW.estado_rol = 'Activo';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_roles_bu
BEFORE UPDATE ON t_roles
FOR EACH ROW
BEGIN
    DECLARE v_activos INT DEFAULT 0;

    SET NEW.nombre_rol = TRIM(NEW.nombre_rol);

    -- No inactivar un rol que todavia tiene usuarios activos
    IF NEW.estado_rol = 'Inactivo' AND COALESCE(OLD.estado_rol, '') <> 'Inactivo' THEN
        SELECT COUNT(*) INTO v_activos
        FROM t_usuarios
        WHERE id_rol = NEW.id_rol AND estado_cuenta = 'Activo';

        IF v_activos > 0 THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'No se puede inactivar el rol: tiene usuarios activos';
        END IF;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `t_solicitudes`
--

DROP TABLE IF EXISTS `t_solicitudes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_solicitudes` (
  `id_solicitud` int(11) NOT NULL AUTO_INCREMENT,
  `id_empleado` int(11) NOT NULL,
  `id_tipo_solicitud` int(11) NOT NULL,
  `descripcion_solicitud` varchar(1000) DEFAULT NULL,
  `fecha_solicitud` datetime NOT NULL DEFAULT current_timestamp(),
  `estado_solicitud` varchar(30) DEFAULT NULL,
  `id_autorizador` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_solicitud`),
  KEY `fk_solicitudes_empleado` (`id_empleado`),
  KEY `fk_solicitudes_tipo` (`id_tipo_solicitud`),
  KEY `fk_solicitudes_autorizador` (`id_autorizador`),
  CONSTRAINT `fk_solicitudes_autorizador` FOREIGN KEY (`id_autorizador`) REFERENCES `t_empleado` (`id_empleado`),
  CONSTRAINT `fk_solicitudes_empleado` FOREIGN KEY (`id_empleado`) REFERENCES `t_empleado` (`id_empleado`),
  CONSTRAINT `fk_solicitudes_tipo` FOREIGN KEY (`id_tipo_solicitud`) REFERENCES `t_tipo_solicitudes` (`id_tipo_solicitud`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_solicitudes`
--

LOCK TABLES `t_solicitudes` WRITE;
/*!40000 ALTER TABLE `t_solicitudes` DISABLE KEYS */;
INSERT INTO `t_solicitudes` VALUES (1,5,1,'Vacaciones del 1 al 15 de diciembre','2026-09-20 09:00:00','En autorizacion',2),(2,5,4,'Certificado laboral para trámite bancario','2026-09-25 10:00:00','Pendiente',2),(3,7,2,'Permiso para cita personal el viernes','2026-10-01 08:30:00','En autorizacion',3),(4,7,3,'Incapacidad de 3 días por gripa','2026-10-05 07:45:00','Pendiente',2),(5,8,1,'Vacaciones en enero','2026-10-08 14:00:00','En autorizacion',4),(6,8,2,'Permiso por diligencia notarial','2026-10-10 11:00:00','En autorizacion',4),(7,5,5,'Renuncia voluntaria por cambio de ciudad','2026-10-12 16:00:00','En autorizacion',2),(8,3,1,'Vacaciones de fin de año','2026-10-14 09:30:00','En autorizacion',1);
/*!40000 ALTER TABLE `t_solicitudes` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_solicitudes_bi
BEFORE INSERT ON t_solicitudes
FOR EACH ROW
BEGIN
    DECLARE v_estado VARCHAR(30);

    SELECT estado_laboral INTO v_estado FROM t_empleado WHERE id_empleado = NEW.id_empleado;
    IF COALESCE(v_estado, 'Activo') <> 'Activo' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Solo un empleado activo puede radicar solicitudes';
    END IF;

    SELECT estado_tipo_solicitud INTO v_estado
    FROM t_tipo_solicitudes WHERE id_tipo_solicitud = NEW.id_tipo_solicitud;
    IF COALESCE(v_estado, 'Activo') <> 'Activo' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El tipo de solicitud esta inactivo';
    END IF;

    IF NEW.id_autorizador IS NOT NULL THEN
        IF NEW.id_autorizador = NEW.id_empleado THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'El autorizador no puede ser el mismo solicitante';
        END IF;
        SELECT estado_laboral INTO v_estado FROM t_empleado WHERE id_empleado = NEW.id_autorizador;
        IF COALESCE(v_estado, 'Activo') <> 'Activo' THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'El autorizador no esta activo';
        END IF;
    END IF;

    -- Toda solicitud nace pendiente
    SET NEW.estado_solicitud = 'Pendiente';
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_solicitudes_bu
BEFORE UPDATE ON t_solicitudes
FOR EACH ROW
BEGIN
    DECLARE v_estado VARCHAR(30);

    IF NEW.id_empleado <> OLD.id_empleado THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'No se puede cambiar el empleado de una solicitud';
    END IF;

    -- Una solicitud resuelta no cambia de estado ni de tipo
    IF OLD.estado_solicitud IN ('Aprobada', 'Rechazada', 'Cancelada') THEN
        IF NOT (NEW.estado_solicitud <=> OLD.estado_solicitud) THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'La solicitud ya fue resuelta y no puede cambiar de estado';
        END IF;
        IF NEW.id_tipo_solicitud <> OLD.id_tipo_solicitud THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'La solicitud ya fue resuelta y no puede cambiar de tipo';
        END IF;
    END IF;

    IF NEW.id_autorizador IS NOT NULL AND NOT (NEW.id_autorizador <=> OLD.id_autorizador) THEN
        IF NEW.id_autorizador = NEW.id_empleado THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'El autorizador no puede ser el mismo solicitante';
        END IF;
        SELECT estado_laboral INTO v_estado FROM t_empleado WHERE id_empleado = NEW.id_autorizador;
        IF COALESCE(v_estado, 'Activo') <> 'Activo' THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'El autorizador no esta activo';
        END IF;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `t_soportes_aspirante`
--

DROP TABLE IF EXISTS `t_soportes_aspirante`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_soportes_aspirante` (
  `id_documento_aspirante` int(11) NOT NULL AUTO_INCREMENT,
  `id_aspirante` int(11) DEFAULT NULL,
  `tipo_documento` varchar(30) DEFAULT NULL,
  `nombre_archivo` varchar(255) DEFAULT NULL,
  `ruta_archivo` varchar(500) DEFAULT NULL,
  `fecha_carga` datetime DEFAULT current_timestamp(),
  `fecha_vencimiento` datetime DEFAULT NULL,
  `estado_documento` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`id_documento_aspirante`),
  KEY `fk_soporte_aspirante` (`id_aspirante`),
  CONSTRAINT `fk_soporte_aspirante` FOREIGN KEY (`id_aspirante`) REFERENCES `t_aspirante` (`id_aspirante`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_soportes_aspirante`
--

LOCK TABLES `t_soportes_aspirante` WRITE;
/*!40000 ALTER TABLE `t_soportes_aspirante` DISABLE KEYS */;
INSERT INTO `t_soportes_aspirante` VALUES (1,1,'Hoja de vida','hv_camila_herrera.pdf','/archivos/aspirantes/1/hv_camila_herrera.pdf','2025-04-20 10:05:00',NULL,'Validado'),(2,1,'Cédula','cedula_camila_herrera.pdf','/archivos/aspirantes/1/cedula_camila_herrera.pdf','2025-04-20 10:07:00',NULL,'Validado'),(3,2,'Hoja de vida','hv_felipe_rojas.pdf','/archivos/aspirantes/2/hv_felipe_rojas.pdf','2025-04-22 11:05:00',NULL,'Pendiente'),(4,3,'Hoja de vida','hv_natalia_vargas.pdf','/archivos/aspirantes/3/hv_natalia_vargas.pdf','2025-04-25 12:05:00',NULL,'Rechazado'),(5,4,'Hoja de vida','hv_mateo_silva.pdf','/archivos/aspirantes/4/hv_mateo_silva.pdf','2026-08-01 09:05:00',NULL,'Pendiente'),(6,5,'Certificado','cert_isabela_mejia.pdf','/archivos/aspirantes/5/cert_isabela_mejia.pdf','2026-09-10 15:05:00','2027-09-10 00:00:00','Pendiente');
/*!40000 ALTER TABLE `t_soportes_aspirante` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_soportes_bi
BEFORE INSERT ON t_soportes_aspirante
FOR EACH ROW
BEGIN
    IF NEW.fecha_carga IS NULL THEN
        SET NEW.fecha_carga = NOW();
    END IF;

    IF NEW.fecha_vencimiento IS NOT NULL
       AND DATE(NEW.fecha_vencimiento) < DATE(NEW.fecha_carga) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La fecha de vencimiento no puede ser anterior a la fecha de carga';
    END IF;

    IF NEW.estado_documento IS NULL OR NEW.estado_documento IN ('Vigente', 'Vencido') THEN
        IF NEW.fecha_vencimiento IS NOT NULL
           AND DATE(NEW.fecha_vencimiento) < CURDATE() THEN
            SET NEW.estado_documento = 'Vencido';
        ELSE
            SET NEW.estado_documento = 'Vigente';
        END IF;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_soportes_bu
BEFORE UPDATE ON t_soportes_aspirante
FOR EACH ROW
BEGIN
    IF NEW.fecha_vencimiento IS NOT NULL AND NEW.fecha_carga IS NOT NULL
       AND DATE(NEW.fecha_vencimiento) < DATE(NEW.fecha_carga) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La fecha de vencimiento no puede ser anterior a la fecha de carga';
    END IF;

    IF NEW.estado_documento IS NULL OR NEW.estado_documento IN ('Vigente', 'Vencido') THEN
        IF NEW.fecha_vencimiento IS NOT NULL
           AND DATE(NEW.fecha_vencimiento) < CURDATE() THEN
            SET NEW.estado_documento = 'Vencido';
        ELSE
            SET NEW.estado_documento = 'Vigente';
        END IF;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `t_tipo_solicitudes`
--

DROP TABLE IF EXISTS `t_tipo_solicitudes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_tipo_solicitudes` (
  `id_tipo_solicitud` int(11) NOT NULL AUTO_INCREMENT,
  `nombre_tipo_solicitud` varchar(100) NOT NULL,
  `descripcion_tipo_solicitud` varchar(500) DEFAULT NULL,
  `descripcion_tramite` varchar(500) DEFAULT NULL,
  `soporte_documento` varchar(255) DEFAULT NULL,
  `estado_tipo_solicitud` varchar(30) DEFAULT 'Activo',
  PRIMARY KEY (`id_tipo_solicitud`),
  UNIQUE KEY `uk_tipo_solicitud_nombre` (`nombre_tipo_solicitud`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_tipo_solicitudes`
--

LOCK TABLES `t_tipo_solicitudes` WRITE;
/*!40000 ALTER TABLE `t_tipo_solicitudes` DISABLE KEYS */;
INSERT INTO `t_tipo_solicitudes` VALUES (1,'Vacaciones','Solicitud de días de vacaciones','Autoriza el jefe inmediato y confirma Talento Humano',NULL,'Activo'),(2,'Permiso remunerado','Permiso por calamidad o diligencia','Autoriza el jefe inmediato','Soporte del permiso','Activo'),(3,'Incapacidad médica','Reporte de incapacidad médica','Revisión de Talento Humano','Certificado médico','Activo'),(4,'Certificado laboral','Solicitud de certificación laboral','Talento Humano genera el certificado',NULL,'Activo'),(5,'Solicitud de retiro','Renuncia voluntaria del empleado','Autorizan jefe inmediato y Talento Humano','Carta de renuncia','Activo');
/*!40000 ALTER TABLE `t_tipo_solicitudes` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_tipo_solicitudes_bi
BEFORE INSERT ON t_tipo_solicitudes
FOR EACH ROW
BEGIN
    SET NEW.nombre_tipo_solicitud = TRIM(NEW.nombre_tipo_solicitud);
    IF NEW.estado_tipo_solicitud IS NULL THEN
        SET NEW.estado_tipo_solicitud = 'Activo';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_tipo_solicitudes_bu
BEFORE UPDATE ON t_tipo_solicitudes
FOR EACH ROW
BEGIN
    SET NEW.nombre_tipo_solicitud = TRIM(NEW.nombre_tipo_solicitud);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `t_usuarios`
--

DROP TABLE IF EXISTS `t_usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_usuarios` (
  `id_usuario` int(11) NOT NULL AUTO_INCREMENT,
  `id_rol` int(11) DEFAULT NULL,
  `numero_documento` varchar(30) NOT NULL,
  `nombre_usuario` varchar(100) NOT NULL,
  `correo_electronico` varchar(150) DEFAULT NULL,
  `numero_celular` varchar(20) DEFAULT NULL,
  `contrasena_almacenada` varchar(255) DEFAULT NULL,
  `estado_cuenta` varchar(20) DEFAULT 'Activo',
  `intentos_fallidos` int(11) NOT NULL DEFAULT 0,
  `fecha_creacion` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_usuario`),
  UNIQUE KEY `uk_usuarios_documento` (`numero_documento`),
  UNIQUE KEY `uk_usuarios_nombre` (`nombre_usuario`),
  KEY `fk_usuarios_rol` (`id_rol`),
  CONSTRAINT `fk_usuarios_rol` FOREIGN KEY (`id_rol`) REFERENCES `t_roles` (`id_rol`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_usuarios`
--

LOCK TABLES `t_usuarios` WRITE;
/*!40000 ALTER TABLE `t_usuarios` DISABLE KEYS */;
INSERT INTO `t_usuarios` VALUES (1,1,'1010101010','cramirez','carlos.ramirez@arista.com','3001110001','$2a$10$hashDePruebaAdmin0000000000000000000000000000000000001','Activo',0,'2024-01-10 08:00:00'),(2,2,'1020202020','mgomez','maria.gomez@arista.com','3001110002','$2a$10$hashDePruebaTH000000000000000000000000000000000000002','Activo',0,'2024-01-12 08:30:00'),(3,3,'1030303030','jperez','juan.perez@arista.com','3001110003','$2a$10$hashDePruebaJefe00000000000000000000000000000000000003','Activo',0,'2024-02-01 09:00:00'),(4,3,'1040404040','lmartinez','laura.martinez@arista.com','3001110004','$2a$10$hashDePruebaJefe00000000000000000000000000000000000004','Activo',0,'2024-02-03 09:15:00'),(5,4,'1050505050','sdiaz','sofia.diaz@arista.com','3001110005','$2a$10$hashDePruebaEmp000000000000000000000000000000000000005','Activo',0,'2024-03-05 10:00:00'),(6,4,'1060606060','aruiz','andres.ruiz@arista.com','3001110006','$2a$10$hashDePruebaEmp000000000000000000000000000000000000006','Inactivo',0,'2024-03-06 10:30:00'),(7,4,'1070707070','vtorres','valentina.torres@arista.com','3001110007','$2a$10$hashDePruebaEmp000000000000000000000000000000000000007','Activo',0,'2025-06-02 11:00:00'),(8,4,'1080808080','dcastro','daniel.castro@arista.com','3001110008','$2a$10$hashDePruebaEmp000000000000000000000000000000000000008','Bloqueado',0,'2025-09-15 11:30:00');
/*!40000 ALTER TABLE `t_usuarios` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_usuarios_bi
BEFORE INSERT ON t_usuarios
FOR EACH ROW
BEGIN
    DECLARE v_estado_rol VARCHAR(20);

    SET NEW.nombre_usuario = TRIM(NEW.nombre_usuario);

    IF NEW.correo_electronico IS NOT NULL THEN
        SET NEW.correo_electronico = LOWER(TRIM(NEW.correo_electronico));
        IF NEW.correo_electronico NOT LIKE '%_@_%._%' THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'El correo electronico no tiene un formato valido';
        END IF;
    END IF;

    IF NEW.estado_cuenta IS NULL THEN
        SET NEW.estado_cuenta = 'Activo';
    END IF;
    SET NEW.intentos_fallidos = 0;

    IF NEW.id_rol IS NOT NULL THEN
        SELECT estado_rol INTO v_estado_rol FROM t_roles WHERE id_rol = NEW.id_rol;
        IF COALESCE(v_estado_rol, 'Activo') <> 'Activo' THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'El rol asignado esta inactivo';
        END IF;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_usuarios_bu
BEFORE UPDATE ON t_usuarios
FOR EACH ROW
BEGIN
    DECLARE v_estado_rol VARCHAR(20);

    SET NEW.nombre_usuario = TRIM(NEW.nombre_usuario);

    IF NEW.correo_electronico IS NOT NULL THEN
        SET NEW.correo_electronico = LOWER(TRIM(NEW.correo_electronico));
        IF NEW.correo_electronico NOT LIKE '%_@_%._%' THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'El correo electronico no tiene un formato valido';
        END IF;
    END IF;

    -- Si cambia el rol, el nuevo debe estar activo
    IF NEW.id_rol IS NOT NULL AND NOT (NEW.id_rol <=> OLD.id_rol) THEN
        SELECT estado_rol INTO v_estado_rol FROM t_roles WHERE id_rol = NEW.id_rol;
        IF COALESCE(v_estado_rol, 'Activo') <> 'Activo' THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'El rol asignado esta inactivo';
        END IF;
    END IF;

    -- Al reactivar una cuenta bloqueada se reinician los intentos
    IF OLD.estado_cuenta = 'Bloqueado' AND NEW.estado_cuenta = 'Activo' THEN
        SET NEW.intentos_fallidos = 0;
    END IF;

    -- Bloqueo automatico al llegar a 5 intentos fallidos
    IF NEW.intentos_fallidos >= 5 AND NEW.estado_cuenta = 'Activo' THEN
        SET NEW.estado_cuenta = 'Bloqueado';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `t_vacantes`
--

DROP TABLE IF EXISTS `t_vacantes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_vacantes` (
  `id_vacante` int(11) NOT NULL AUTO_INCREMENT,
  `codigo_vacante` varchar(30) NOT NULL,
  `id_cargo` int(11) DEFAULT NULL,
  `id_solicitante` int(11) DEFAULT NULL,
  `id_empleado_reemplazo` int(11) DEFAULT NULL,
  `area` varchar(100) DEFAULT NULL,
  `motivo_vacante` varchar(500) DEFAULT NULL,
  `estado_vacante` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`id_vacante`),
  UNIQUE KEY `uk_vacantes_codigo` (`codigo_vacante`),
  KEY `fk_vacantes_cargo` (`id_cargo`),
  KEY `fk_vacantes_solicitante` (`id_solicitante`),
  KEY `fk_vacantes_reemplazo` (`id_empleado_reemplazo`),
  CONSTRAINT `fk_vacantes_cargo` FOREIGN KEY (`id_cargo`) REFERENCES `t_cargo` (`id_cargo`),
  CONSTRAINT `fk_vacantes_reemplazo` FOREIGN KEY (`id_empleado_reemplazo`) REFERENCES `t_empleado` (`id_empleado`),
  CONSTRAINT `fk_vacantes_solicitante` FOREIGN KEY (`id_solicitante`) REFERENCES `t_empleado` (`id_empleado`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_vacantes`
--

LOCK TABLES `t_vacantes` WRITE;
/*!40000 ALTER TABLE `t_vacantes` DISABLE KEYS */;
INSERT INTO `t_vacantes` VALUES (1,'VAC-2025-001',4,3,6,'Tecnología','Reemplazo por retiro de Andrés Ruiz','Cubierta'),(2,'VAC-2025-002',5,4,NULL,'Administrativa','Cargo nuevo por crecimiento del equipo','Cubierta'),(3,'VAC-2026-001',2,1,NULL,'Talento Humano','Apoyo adicional en selección de personal','Abierta'),(4,'VAC-2026-002',4,3,NULL,'Tecnología','Ampliación del equipo de desarrollo','En proceso');
/*!40000 ALTER TABLE `t_vacantes` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_vacantes_bi
BEFORE INSERT ON t_vacantes
FOR EACH ROW
BEGIN
    DECLARE v_estado VARCHAR(30);

    SET NEW.codigo_vacante = UPPER(TRIM(NEW.codigo_vacante));

    IF NEW.estado_vacante IS NULL THEN
        SET NEW.estado_vacante = 'Abierta';
    END IF;

    IF NEW.id_cargo IS NOT NULL THEN
        SELECT estado_cargo INTO v_estado FROM t_cargo WHERE id_cargo = NEW.id_cargo;
        IF COALESCE(v_estado, 'Activo') <> 'Activo' THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'El cargo de la vacante esta inactivo';
        END IF;
    END IF;

    IF NEW.id_solicitante IS NOT NULL THEN
        SELECT estado_laboral INTO v_estado FROM t_empleado WHERE id_empleado = NEW.id_solicitante;
        IF COALESCE(v_estado, 'Activo') <> 'Activo' THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'El solicitante de la vacante no esta activo';
        END IF;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_vacantes_bu
BEFORE UPDATE ON t_vacantes
FOR EACH ROW
BEGIN
    DECLARE v_estado VARCHAR(30);

    -- El codigo es el identificador de negocio: no se cambia
    IF NEW.codigo_vacante <> OLD.codigo_vacante THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El codigo de la vacante no se puede modificar';
    END IF;

    -- Una vacante cubierta o cancelada no se reabre
    IF OLD.estado_vacante IN ('Cubierta', 'Cancelada')
       AND NEW.estado_vacante = 'Abierta' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'No se puede reabrir una vacante cubierta o cancelada';
    END IF;

    IF NEW.id_cargo IS NOT NULL AND NOT (NEW.id_cargo <=> OLD.id_cargo) THEN
        SELECT estado_cargo INTO v_estado FROM t_cargo WHERE id_cargo = NEW.id_cargo;
        IF COALESCE(v_estado, 'Activo') <> 'Activo' THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'El cargo de la vacante esta inactivo';
        END IF;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_vacantes_au
AFTER UPDATE ON t_vacantes
FOR EACH ROW
BEGIN
    -- Al cubrirse o cancelarse, se descartan las postulaciones que seguian abiertas
    IF NEW.estado_vacante IN ('Cubierta', 'Cancelada')
       AND COALESCE(OLD.estado_vacante, '') NOT IN ('Cubierta', 'Cancelada') THEN
        UPDATE t_postulacion
        SET estado_postulacion = 'Descartado',
            observacion        = COALESCE(observacion, 'Vacante cerrada')
        WHERE id_vacante = NEW.id_vacante
          AND estado_postulacion IN ('Postulado', 'En proceso');
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Temporary view structure for view `v_aspirantes_soportes`
--

DROP TABLE IF EXISTS `v_aspirantes_soportes`;
/*!50001 DROP VIEW IF EXISTS `v_aspirantes_soportes`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_aspirantes_soportes` AS SELECT 
 1 AS `id_aspirante`,
 1 AS `numero_documento`,
 1 AS `aspirante`,
 1 AS `correo_electronico`,
 1 AS `estado_aspirante`,
 1 AS `fecha_registro`,
 1 AS `total_soportes`,
 1 AS `soportes_vigentes`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_autorizaciones_pendientes`
--

DROP TABLE IF EXISTS `v_autorizaciones_pendientes`;
/*!50001 DROP VIEW IF EXISTS `v_autorizaciones_pendientes`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_autorizaciones_pendientes` AS SELECT 
 1 AS `id_autorizaciones`,
 1 AS `id_solicitud`,
 1 AS `nombre_tipo_solicitud`,
 1 AS `solicitante`,
 1 AS `autorizador`,
 1 AS `ronda`,
 1 AS `nivel`,
 1 AS `fecha_asignacion`,
 1 AS `fecha_limite`,
 1 AS `dias_restantes`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_documentos_empleado`
--

DROP TABLE IF EXISTS `v_documentos_empleado`;
/*!50001 DROP VIEW IF EXISTS `v_documentos_empleado`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_documentos_empleado` AS SELECT 
 1 AS `id_documento_empleado`,
 1 AS `id_empleado`,
 1 AS `empleado`,
 1 AS `tipo_documento`,
 1 AS `nombre_archivo`,
 1 AS `ruta_archivo`,
 1 AS `fecha_carga`,
 1 AS `fecha_vencimiento`,
 1 AS `dias_para_vencer`,
 1 AS `estado_documento`,
 1 AS `cargado_por`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_documentos_por_vencer`
--

DROP TABLE IF EXISTS `v_documentos_por_vencer`;
/*!50001 DROP VIEW IF EXISTS `v_documentos_por_vencer`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_documentos_por_vencer` AS SELECT 
 1 AS `id_documento_empleado`,
 1 AS `id_empleado`,
 1 AS `empleado`,
 1 AS `tipo_documento`,
 1 AS `nombre_archivo`,
 1 AS `ruta_archivo`,
 1 AS `fecha_carga`,
 1 AS `fecha_vencimiento`,
 1 AS `dias_para_vencer`,
 1 AS `estado_documento`,
 1 AS `cargado_por`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_empleados_detalle`
--

DROP TABLE IF EXISTS `v_empleados_detalle`;
/*!50001 DROP VIEW IF EXISTS `v_empleados_detalle`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_empleados_detalle` AS SELECT 
 1 AS `id_empleado`,
 1 AS `numero_documento`,
 1 AS `tipo_documento`,
 1 AS `nombre_completo`,
 1 AS `fecha_nacimiento`,
 1 AS `correo_personal`,
 1 AS `numero_celular`,
 1 AS `nombre_usuario`,
 1 AS `nombre_rol`,
 1 AS `nombre_cargo`,
 1 AS `jefe_actual`,
 1 AS `fecha_ingreso`,
 1 AS `fecha_retiro`,
 1 AS `estado_laboral`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_ingresos_detalle`
--

DROP TABLE IF EXISTS `v_ingresos_detalle`;
/*!50001 DROP VIEW IF EXISTS `v_ingresos_detalle`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_ingresos_detalle` AS SELECT 
 1 AS `id_ingreso`,
 1 AS `empleado`,
 1 AS `codigo_vacante`,
 1 AS `nombre_cargo`,
 1 AS `responsable_th`,
 1 AS `jefe_inmediato`,
 1 AS `gestionar_ingreso`,
 1 AS `validacion_documental`,
 1 AS `vinculacion`,
 1 AS `controlar_cumplimientos_requisitos`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_jerarquia_jefes`
--

DROP TABLE IF EXISTS `v_jerarquia_jefes`;
/*!50001 DROP VIEW IF EXISTS `v_jerarquia_jefes`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_jerarquia_jefes` AS SELECT 
 1 AS `id_empleado_jefe`,
 1 AS `id_empleado`,
 1 AS `empleado`,
 1 AS `id_jefe`,
 1 AS `jefe`,
 1 AS `fecha_inicio`,
 1 AS `fecha_fin`,
 1 AS `estado_relacion`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_postulaciones_detalle`
--

DROP TABLE IF EXISTS `v_postulaciones_detalle`;
/*!50001 DROP VIEW IF EXISTS `v_postulaciones_detalle`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_postulaciones_detalle` AS SELECT 
 1 AS `id_postulacion`,
 1 AS `codigo_vacante`,
 1 AS `nombre_cargo`,
 1 AS `id_aspirante`,
 1 AS `numero_documento`,
 1 AS `aspirante`,
 1 AS `correo_electronico`,
 1 AS `numero_celular`,
 1 AS `fecha_postulacion`,
 1 AS `estado_postulacion`,
 1 AS `observacion`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_resumen_solicitudes`
--

DROP TABLE IF EXISTS `v_resumen_solicitudes`;
/*!50001 DROP VIEW IF EXISTS `v_resumen_solicitudes`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_resumen_solicitudes` AS SELECT 
 1 AS `nombre_tipo_solicitud`,
 1 AS `estado_solicitud`,
 1 AS `total`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_solicitudes_detalle`
--

DROP TABLE IF EXISTS `v_solicitudes_detalle`;
/*!50001 DROP VIEW IF EXISTS `v_solicitudes_detalle`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_solicitudes_detalle` AS SELECT 
 1 AS `id_solicitud`,
 1 AS `solicitante`,
 1 AS `nombre_tipo_solicitud`,
 1 AS `descripcion_solicitud`,
 1 AS `fecha_solicitud`,
 1 AS `estado_solicitud`,
 1 AS `autorizador`,
 1 AS `respuesta`,
 1 AS `observacion_responsable`,
 1 AS `fecha_respuesta`,
 1 AS `respondido_por`,
 1 AS `total_anexos`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_usuarios_roles`
--

DROP TABLE IF EXISTS `v_usuarios_roles`;
/*!50001 DROP VIEW IF EXISTS `v_usuarios_roles`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_usuarios_roles` AS SELECT 
 1 AS `id_usuario`,
 1 AS `numero_documento`,
 1 AS `nombre_usuario`,
 1 AS `correo_electronico`,
 1 AS `numero_celular`,
 1 AS `id_rol`,
 1 AS `nombre_rol`,
 1 AS `estado_cuenta`,
 1 AS `intentos_fallidos`,
 1 AS `fecha_creacion`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_vacantes_detalle`
--

DROP TABLE IF EXISTS `v_vacantes_detalle`;
/*!50001 DROP VIEW IF EXISTS `v_vacantes_detalle`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_vacantes_detalle` AS SELECT 
 1 AS `id_vacante`,
 1 AS `codigo_vacante`,
 1 AS `nombre_cargo`,
 1 AS `area`,
 1 AS `motivo_vacante`,
 1 AS `solicitante`,
 1 AS `empleado_reemplazado`,
 1 AS `estado_vacante`,
 1 AS `total_postulaciones`*/;
SET character_set_client = @saved_cs_client;

--
-- Dumping routines for database 'bd_sic'
--
/*!50003 DROP PROCEDURE IF EXISTS `sp_anexo_solicitud_adjuntar` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_anexo_solicitud_adjuntar`(
  IN  p_id_solicitud   INT,
  IN  p_tipo_documento VARCHAR(30),
  IN  p_nombre_archivo VARCHAR(255),
  IN  p_ruta_archivo   VARCHAR(500),
  OUT p_id_anexo       INT
)
BEGIN
  IF NOT EXISTS (SELECT 1 FROM t_solicitudes WHERE id_solicitud = p_id_solicitud) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La solicitud no existe';
  END IF;
  INSERT INTO t_anexos_solicitud (id_solicitud, tipo_documento, nombre_archivo,
                                  ruta_archivo, fecha_carga, estado_documento)
  VALUES (p_id_solicitud, p_tipo_documento, p_nombre_archivo, p_ruta_archivo, NOW(), 'Vigente');
  SET p_id_anexo = LAST_INSERT_ID();
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_anexo_solicitud_consultar` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_anexo_solicitud_consultar`(
  IN p_id_solicitud INT
)
BEGIN
  SELECT id_documento_solicitud, tipo_documento, nombre_archivo, ruta_archivo,
         fecha_carga, estado_documento
    FROM t_anexos_solicitud
   WHERE id_solicitud = p_id_solicitud
   ORDER BY fecha_carga DESC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_aspirante_cambiar_estado` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_aspirante_cambiar_estado`(
  IN p_id_aspirante INT,
  IN p_estado       VARCHAR(20)   -- Registrado / En proceso / Descartado
)
BEGIN
  IF p_estado NOT IN ('Registrado','En proceso','Descartado') THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Estado de aspirante no válido';
  END IF;
  UPDATE t_aspirante SET estado_aspirante = p_estado WHERE id_aspirante = p_id_aspirante;
  IF ROW_COUNT() = 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El aspirante no existe o el estado no cambió';
  END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_aspirante_registrar` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_aspirante_registrar`(
  IN  p_numero_documento VARCHAR(30),
  IN  p_tipo_documento   VARCHAR(30),
  IN  p_nombre           VARCHAR(100),
  IN  p_apellido         VARCHAR(100),
  IN  p_fecha_nacimiento DATETIME,
  IN  p_correo           VARCHAR(150),
  IN  p_celular          VARCHAR(20),
  OUT p_id_aspirante     INT
)
BEGIN
  IF EXISTS (SELECT 1 FROM t_aspirante WHERE numero_documento = p_numero_documento) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Ya existe un aspirante con ese número de documento';
  END IF;
  INSERT INTO t_aspirante (numero_documento, tipo_documento, nombre_aspirante, apellido_aspirante,
                           fecha_nacimiento, correo_electronico, numero_celular,
                           estado_aspirante, fecha_registro)
  VALUES (p_numero_documento, p_tipo_documento, p_nombre, p_apellido,
          p_fecha_nacimiento, p_correo, p_celular, 'Registrado', NOW());
  SET p_id_aspirante = LAST_INSERT_ID();
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_autorizaciones_por_vencer` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_autorizaciones_por_vencer`(
  IN p_dias INT
)
BEGIN
  SELECT *
    FROM v_autorizaciones_pendientes
   WHERE fecha_limite IS NOT NULL
     AND fecha_limite <= DATE_ADD(NOW(), INTERVAL COALESCE(p_dias, 1) DAY)
   ORDER BY fecha_limite;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_autorizacion_crear` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_autorizacion_crear`(
  IN  p_id_solicitud           INT,
  IN  p_id_autorizador         INT,
  IN  p_id_usuario_responsable INT,
  IN  p_ronda                  INT,
  IN  p_nivel                  INT,
  IN  p_dias_limite            INT,
  OUT p_id_autorizacion        INT
)
BEGIN
  IF NOT EXISTS (SELECT 1 FROM t_solicitudes WHERE id_solicitud = p_id_solicitud
                  AND estado_solicitud = 'Pendiente') THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La solicitud no existe o no está pendiente';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM t_empleado WHERE id_empleado = p_id_autorizador) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El autorizador no existe';
  END IF;
  INSERT INTO t_autorizaciones (id_solicitud, id_autorizador, id_usuario_responsable,
                                ronda, nivel, decision, fecha_asignacion, fecha_limite)
  VALUES (p_id_solicitud, p_id_autorizador, p_id_usuario_responsable,
          p_ronda, p_nivel, 'Pendiente', NOW(),
          DATE_ADD(NOW(), INTERVAL COALESCE(p_dias_limite, 3) DAY));
  SET p_id_autorizacion = LAST_INSERT_ID();
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_autorizacion_registrar_decision` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_autorizacion_registrar_decision`(
  IN p_id_autorizacion INT,
  IN p_decision        VARCHAR(30),   -- Aprobada / Rechazada
  IN p_observacion     VARCHAR(500)
)
BEGIN
  DECLARE v_id_solicitud INT;
  DECLARE v_pendientes   INT;
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    RESIGNAL;
  END;
  IF p_decision NOT IN ('Aprobada','Rechazada') THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Decisión no válida (Aprobada / Rechazada)';
  END IF;
  SELECT id_solicitud INTO v_id_solicitud
    FROM t_autorizaciones
   WHERE id_autorizaciones = p_id_autorizacion
     AND (decision IS NULL OR decision = 'Pendiente');
  IF v_id_solicitud IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La autorización no existe o ya tiene decisión';
  END IF;
  START TRANSACTION;
    UPDATE t_autorizaciones
       SET decision = p_decision, observacion = p_observacion, fecha_decision = NOW()
     WHERE id_autorizaciones = p_id_autorizacion;
    IF p_decision = 'Rechazada' THEN
      UPDATE t_solicitudes SET estado_solicitud = 'Rechazada' WHERE id_solicitud = v_id_solicitud;
    ELSE
      SELECT COUNT(*) INTO v_pendientes
        FROM t_autorizaciones
       WHERE id_solicitud = v_id_solicitud
         AND (decision IS NULL OR decision = 'Pendiente');
      IF v_pendientes = 0 THEN
        UPDATE t_solicitudes SET estado_solicitud = 'Aprobada' WHERE id_solicitud = v_id_solicitud;
      END IF;
    END IF;
  COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_cargo_cambiar_estado` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_cargo_cambiar_estado`(
  IN p_id_cargo INT,
  IN p_estado   VARCHAR(20)   -- Activo / Inactivo
)
BEGIN
  IF p_estado NOT IN ('Activo','Inactivo') THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Estado de cargo no válido (Activo / Inactivo)';
  END IF;
  UPDATE t_cargo SET estado_cargo = p_estado WHERE id_cargo = p_id_cargo;
  IF ROW_COUNT() = 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El cargo no existe o el estado no cambió';
  END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_cargo_crear` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_cargo_crear`(
  IN  p_nombre_cargo      VARCHAR(100),
  IN  p_descripcion_cargo VARCHAR(500),
  OUT p_id_cargo          INT
)
BEGIN
  IF EXISTS (SELECT 1 FROM t_cargo WHERE nombre_cargo = p_nombre_cargo) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Ya existe un cargo con ese nombre';
  END IF;
  INSERT INTO t_cargo (nombre_cargo, descripcion_cargo, estado_cargo)
  VALUES (p_nombre_cargo, p_descripcion_cargo, 'Activo');
  SET p_id_cargo = LAST_INSERT_ID();
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_documentos_validar_vigencia` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_documentos_validar_vigencia`()
BEGIN
  UPDATE t_documentos_empleado
     SET estado_documento = 'Vencido'
   WHERE fecha_vencimiento IS NOT NULL
     AND fecha_vencimiento < NOW()
     AND (estado_documento IS NULL OR estado_documento <> 'Vencido');
  UPDATE t_soportes_aspirante
     SET estado_documento = 'Vencido'
   WHERE fecha_vencimiento IS NOT NULL
     AND fecha_vencimiento < NOW()
     AND (estado_documento IS NULL OR estado_documento <> 'Vencido');
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_documento_empleado_cargar` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_documento_empleado_cargar`(
  IN  p_id_empleado        INT,
  IN  p_id_usuario_cargado INT,
  IN  p_tipo_documento     VARCHAR(30),
  IN  p_nombre_archivo     VARCHAR(255),
  IN  p_ruta_archivo       VARCHAR(500),
  IN  p_fecha_vencimiento  DATETIME,
  OUT p_id_documento       INT
)
BEGIN
  IF NOT EXISTS (SELECT 1 FROM t_empleado WHERE id_empleado = p_id_empleado) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El empleado no existe';
  END IF;
  INSERT INTO t_documentos_empleado (id_empleado, id_usuario_cargado, tipo_documento,
                                     nombre_archivo, ruta_archivo, fecha_carga,
                                     fecha_vencimiento, estado_documento)
  VALUES (p_id_empleado, p_id_usuario_cargado, p_tipo_documento,
          p_nombre_archivo, p_ruta_archivo, NOW(), p_fecha_vencimiento,
          IF(p_fecha_vencimiento IS NOT NULL AND p_fecha_vencimiento < NOW(), 'Vencido', 'Vigente'));
  SET p_id_documento = LAST_INSERT_ID();
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_documento_empleado_consultar_expediente` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_documento_empleado_consultar_expediente`(
  IN p_id_empleado INT
)
BEGIN
  SELECT * FROM v_documentos_empleado
   WHERE id_empleado = p_id_empleado
   ORDER BY fecha_carga DESC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_empleado_actualizar_datos_personales` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_empleado_actualizar_datos_personales`(
  IN p_id_empleado      INT,
  IN p_correo_personal  VARCHAR(150),
  IN p_celular          VARCHAR(20)
)
BEGIN
  UPDATE t_empleado
     SET correo_personal = COALESCE(p_correo_personal, correo_personal),
         numero_celular  = COALESCE(p_celular, numero_celular)
   WHERE id_empleado = p_id_empleado;
  IF ROW_COUNT() = 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El empleado no existe o no hubo cambios';
  END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_empleado_consultar_perfil` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_empleado_consultar_perfil`(
  IN p_id_empleado INT
)
BEGIN
  SELECT * FROM v_empleados_detalle WHERE id_empleado = p_id_empleado;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_empleado_registrar` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_empleado_registrar`(
  IN  p_id_usuario       INT,
  IN  p_id_cargo         INT,
  IN  p_numero_documento VARCHAR(30),
  IN  p_tipo_documento   VARCHAR(30),
  IN  p_nombre           VARCHAR(100),
  IN  p_apellido         VARCHAR(100),
  IN  p_fecha_nacimiento DATETIME,
  IN  p_correo_personal  VARCHAR(150),
  IN  p_celular          VARCHAR(20),
  OUT p_id_empleado      INT
)
BEGIN
  IF NOT EXISTS (SELECT 1 FROM t_usuarios WHERE id_usuario = p_id_usuario) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El usuario no existe';
  END IF;
  IF EXISTS (SELECT 1 FROM t_empleado WHERE id_usuario = p_id_usuario) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El usuario ya está asociado a un empleado';
  END IF;
  IF EXISTS (SELECT 1 FROM t_empleado WHERE numero_documento = p_numero_documento) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Ya existe un empleado con ese número de documento';
  END IF;
  IF p_id_cargo IS NOT NULL AND NOT EXISTS (SELECT 1 FROM t_cargo WHERE id_cargo = p_id_cargo AND estado_cargo = 'Activo') THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El cargo no existe o está inactivo';
  END IF;
  INSERT INTO t_empleado (id_usuario, id_cargo, numero_documento, tipo_documento,
                          nombre_empleado, apellido_empleado, fecha_nacimiento,
                          correo_personal, numero_celular)
  VALUES (p_id_usuario, p_id_cargo, p_numero_documento, p_tipo_documento,
          p_nombre, p_apellido, p_fecha_nacimiento, p_correo_personal, p_celular);
  SET p_id_empleado = LAST_INSERT_ID();
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_empleado_registrar_retiro` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_empleado_registrar_retiro`(
  IN p_id_empleado  INT,
  IN p_fecha_retiro DATETIME
)
BEGIN
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    RESIGNAL;
  END;
  IF NOT EXISTS (SELECT 1 FROM t_empleado WHERE id_empleado = p_id_empleado) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El empleado no existe';
  END IF;
  IF EXISTS (SELECT 1 FROM t_empleado WHERE id_empleado = p_id_empleado AND estado_laboral = 'Retirado') THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El empleado ya está retirado';
  END IF;
  START TRANSACTION;
    UPDATE t_empleado
       SET fecha_retiro = COALESCE(p_fecha_retiro, NOW()),
           estado_laboral = 'Retirado'
     WHERE id_empleado = p_id_empleado;
    -- Se inactiva la cuenta del usuario
    UPDATE t_usuarios u
      JOIN t_empleado e ON e.id_usuario = u.id_usuario
       SET u.estado_cuenta = 'Inactivo'
     WHERE e.id_empleado = p_id_empleado;
    -- Se finalizan las relaciones de jefatura vigentes (como empleado o como jefe)
    UPDATE t_empleado_jefe
       SET fecha_fin = NOW(), estado_relacion = 'Inactiva'
     WHERE (id_empleado = p_id_empleado OR id_jefe = p_id_empleado)
       AND estado_relacion = 'Activa';
  COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ingreso_formalizar_vinculacion` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ingreso_formalizar_vinculacion`(
  IN p_id_ingreso     INT,
  IN p_fecha_ingreso  DATETIME
)
BEGIN
  DECLARE v_id_empleado INT;
  DECLARE v_id_vacante  INT;
  DECLARE v_validacion  VARCHAR(30);
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    RESIGNAL;
  END;
  SELECT id_empleado, id_vacante, validacion_documental
    INTO v_id_empleado, v_id_vacante, v_validacion
    FROM t_ingreso WHERE id_ingreso = p_id_ingreso;
  IF v_id_empleado IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El ingreso no existe';
  END IF;
  IF v_validacion <> 'Validada' THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La documentación aún no está validada';
  END IF;
  START TRANSACTION;
    UPDATE t_ingreso
       SET vinculacion = 'Formalizada', gestionar_ingreso = 'Finalizado'
     WHERE id_ingreso = p_id_ingreso;
    UPDATE t_empleado
       SET fecha_ingreso = COALESCE(p_fecha_ingreso, NOW()),
           estado_laboral = 'Activo'
     WHERE id_empleado = v_id_empleado;
    UPDATE t_vacantes SET estado_vacante = 'Cerrada' WHERE id_vacante = v_id_vacante;
  COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ingreso_iniciar` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ingreso_iniciar`(
  IN  p_id_empleado       INT,
  IN  p_id_vacante        INT,
  IN  p_id_responsable_th INT,
  IN  p_id_jefe_inmediato INT,
  OUT p_id_ingreso        INT
)
BEGIN
  IF EXISTS (SELECT 1 FROM t_ingreso WHERE id_empleado = p_id_empleado) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El empleado ya tiene un proceso de ingreso';
  END IF;
  IF EXISTS (SELECT 1 FROM t_ingreso WHERE id_vacante = p_id_vacante) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La vacante ya tiene un proceso de ingreso asociado';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM t_empleado WHERE id_empleado = p_id_empleado)
     OR NOT EXISTS (SELECT 1 FROM t_vacantes WHERE id_vacante = p_id_vacante) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El empleado o la vacante no existen';
  END IF;
  INSERT INTO t_ingreso (id_empleado, id_vacante, id_responsable_th, id_jefe_inmediato,
                         gestionar_ingreso, validacion_documental, vinculacion,
                         controlar_cumplimientos_requisitos)
  VALUES (p_id_empleado, p_id_vacante, p_id_responsable_th, p_id_jefe_inmediato,
          'Iniciado', 'Pendiente', 'Pendiente', 'Pendiente');
  SET p_id_ingreso = LAST_INSERT_ID();
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ingreso_validar_documentacion` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ingreso_validar_documentacion`(
  IN p_id_ingreso INT,
  IN p_resultado  VARCHAR(30)   -- Validada / Incompleta
)
BEGIN
  IF p_resultado NOT IN ('Validada','Incompleta') THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Resultado no válido (Validada / Incompleta)';
  END IF;
  UPDATE t_ingreso
     SET validacion_documental = p_resultado,
         controlar_cumplimientos_requisitos = IF(p_resultado = 'Validada', 'Cumplido', 'Pendiente')
   WHERE id_ingreso = p_id_ingreso;
  IF ROW_COUNT() = 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El ingreso no existe o no hubo cambios';
  END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_jefe_asignar` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_jefe_asignar`(
  IN  p_id_empleado INT,
  IN  p_id_jefe     INT,
  OUT p_id_relacion INT
)
BEGIN
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    RESIGNAL;
  END;
  IF p_id_empleado = p_id_jefe THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Un empleado no puede ser su propio jefe';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM t_empleado WHERE id_empleado = p_id_empleado)
     OR NOT EXISTS (SELECT 1 FROM t_empleado WHERE id_empleado = p_id_jefe) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El empleado o el jefe no existen';
  END IF;
  START TRANSACTION;
    UPDATE t_empleado_jefe
       SET fecha_fin = NOW(), estado_relacion = 'Inactiva'
     WHERE id_empleado = p_id_empleado AND estado_relacion = 'Activa';
    INSERT INTO t_empleado_jefe (id_empleado, id_jefe, fecha_inicio, estado_relacion)
    VALUES (p_id_empleado, p_id_jefe, NOW(), 'Activa');
    SET p_id_relacion = LAST_INSERT_ID();
  COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_jefe_finalizar_relacion` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_jefe_finalizar_relacion`(
  IN p_id_empleado_jefe INT
)
BEGIN
  UPDATE t_empleado_jefe
     SET fecha_fin = NOW(), estado_relacion = 'Inactiva'
   WHERE id_empleado_jefe = p_id_empleado_jefe AND estado_relacion = 'Activa';
  IF ROW_COUNT() = 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La relación no existe o ya estaba finalizada';
  END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_postulacion_actualizar_estado` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_postulacion_actualizar_estado`(
  IN p_id_postulacion INT,
  IN p_estado         VARCHAR(30),   -- Pendiente / En revisión / Aceptada / Rechazada
  IN p_observacion    VARCHAR(500)
)
BEGIN
  IF p_estado NOT IN ('Pendiente','En revisión','Aceptada','Rechazada') THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Estado de postulación no válido';
  END IF;
  UPDATE t_postulacion
     SET estado_postulacion = p_estado,
         observacion = COALESCE(p_observacion, observacion)
   WHERE id_postulacion = p_id_postulacion;
  IF ROW_COUNT() = 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La postulación no existe o no hubo cambios';
  END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_postulacion_registrar` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_postulacion_registrar`(
  IN  p_id_vacante     INT,
  IN  p_id_aspirante   INT,
  IN  p_observacion    VARCHAR(500),
  OUT p_id_postulacion INT
)
BEGIN
  IF NOT EXISTS (SELECT 1 FROM t_vacantes WHERE id_vacante = p_id_vacante
                  AND estado_vacante IN ('Abierta','En proceso')) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La vacante no existe o no está disponible';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM t_aspirante WHERE id_aspirante = p_id_aspirante) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El aspirante no existe';
  END IF;
  IF EXISTS (SELECT 1 FROM t_postulacion WHERE id_vacante = p_id_vacante AND id_aspirante = p_id_aspirante) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El aspirante ya se postuló a esta vacante';
  END IF;
  INSERT INTO t_postulacion (id_vacante, id_aspirante, fecha_postulacion, estado_postulacion, observacion)
  VALUES (p_id_vacante, p_id_aspirante, NOW(), 'Pendiente', p_observacion);
  SET p_id_postulacion = LAST_INSERT_ID();
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_rol_cambiar_estado` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_rol_cambiar_estado`(
  IN p_id_rol INT,
  IN p_estado VARCHAR(20)   -- Activo / Inactivo
)
BEGIN
  IF p_estado NOT IN ('Activo','Inactivo') THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Estado de rol no válido (Activo / Inactivo)';
  END IF;
  UPDATE t_roles SET estado_rol = p_estado WHERE id_rol = p_id_rol;
  IF ROW_COUNT() = 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El rol no existe';
  END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_rol_crear` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_rol_crear`(
  IN  p_nombre_rol      VARCHAR(80),
  IN  p_descripcion_rol VARCHAR(255),
  OUT p_id_rol          INT
)
BEGIN
  IF EXISTS (SELECT 1 FROM t_roles WHERE nombre_rol = p_nombre_rol) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Ya existe un rol con ese nombre';
  END IF;
  INSERT INTO t_roles (nombre_rol, descripcion_rol, estado_rol)
  VALUES (p_nombre_rol, p_descripcion_rol, 'Activo');
  SET p_id_rol = LAST_INSERT_ID();
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_solicitudes_por_empleado` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_solicitudes_por_empleado`(
  IN p_id_empleado INT
)
BEGIN
  SELECT s.id_solicitud, ts.nombre_tipo_solicitud, s.descripcion_solicitud,
         s.fecha_solicitud, s.estado_solicitud
    FROM t_solicitudes s
    JOIN t_tipo_solicitudes ts ON ts.id_tipo_solicitud = s.id_tipo_solicitud
   WHERE s.id_empleado = p_id_empleado
   ORDER BY s.fecha_solicitud DESC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_solicitud_consultar_estado` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_solicitud_consultar_estado`(
  IN p_id_solicitud INT
)
BEGIN
  SELECT * FROM v_solicitudes_detalle WHERE id_solicitud = p_id_solicitud;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_solicitud_corregir` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_solicitud_corregir`(
  IN p_id_solicitud INT,
  IN p_descripcion  VARCHAR(1000)
)
BEGIN
  IF NOT EXISTS (SELECT 1 FROM t_solicitudes WHERE id_solicitud = p_id_solicitud
                  AND estado_solicitud = 'Pendiente') THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La solicitud no existe o ya no está pendiente';
  END IF;
  UPDATE t_solicitudes SET descripcion_solicitud = p_descripcion WHERE id_solicitud = p_id_solicitud;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_solicitud_radicar` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_solicitud_radicar`(
  IN  p_id_empleado       INT,
  IN  p_id_tipo_solicitud INT,
  IN  p_descripcion       VARCHAR(1000),
  OUT p_id_solicitud      INT
)
BEGIN
  IF NOT EXISTS (SELECT 1 FROM t_empleado WHERE id_empleado = p_id_empleado
                  AND (estado_laboral IS NULL OR estado_laboral = 'Activo')) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El empleado no existe o no está activo';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM t_tipo_solicitudes WHERE id_tipo_solicitud = p_id_tipo_solicitud
                  AND estado_tipo_solicitud = 'Activo') THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El tipo de solicitud no existe o está inactivo';
  END IF;
  INSERT INTO t_solicitudes (id_empleado, id_tipo_solicitud, descripcion_solicitud,
                             fecha_solicitud, estado_solicitud)
  VALUES (p_id_empleado, p_id_tipo_solicitud, p_descripcion, NOW(), 'Pendiente');
  SET p_id_solicitud = LAST_INSERT_ID();
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_solicitud_responder` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_solicitud_responder`(
  IN  p_id_solicitud           INT,
  IN  p_id_usuario_responsable INT,
  IN  p_respuesta              VARCHAR(1000),
  IN  p_observacion            VARCHAR(1000),
  IN  p_nuevo_estado           VARCHAR(30),   -- Aprobada / Rechazada / Cerrada
  OUT p_id_respuesta           INT
)
BEGIN
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    RESIGNAL;
  END;
  IF p_nuevo_estado NOT IN ('Aprobada','Rechazada','Cerrada') THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Estado no válido (Aprobada / Rechazada / Cerrada)';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM t_solicitudes WHERE id_solicitud = p_id_solicitud) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La solicitud no existe';
  END IF;
  IF EXISTS (SELECT 1 FROM t_respuesta_solicitud WHERE id_solicitud = p_id_solicitud) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La solicitud ya tiene una respuesta';
  END IF;
  START TRANSACTION;
    INSERT INTO t_respuesta_solicitud (id_solicitud, id_usuario_responsable, respuesta,
                                       observacion_responsable, fecha_respuesta)
    VALUES (p_id_solicitud, p_id_usuario_responsable, p_respuesta, p_observacion, NOW());
    SET p_id_respuesta = LAST_INSERT_ID();
    UPDATE t_solicitudes SET estado_solicitud = p_nuevo_estado WHERE id_solicitud = p_id_solicitud;
  COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_soporte_aspirante_cargar` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_soporte_aspirante_cargar`(
  IN  p_id_aspirante      INT,
  IN  p_tipo_documento    VARCHAR(30),
  IN  p_nombre_archivo    VARCHAR(255),
  IN  p_ruta_archivo      VARCHAR(500),
  IN  p_fecha_vencimiento DATETIME,
  OUT p_id_soporte        INT
)
BEGIN
  IF NOT EXISTS (SELECT 1 FROM t_aspirante WHERE id_aspirante = p_id_aspirante) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El aspirante no existe';
  END IF;
  INSERT INTO t_soportes_aspirante (id_aspirante, tipo_documento, nombre_archivo, ruta_archivo,
                                    fecha_carga, fecha_vencimiento, estado_documento)
  VALUES (p_id_aspirante, p_tipo_documento, p_nombre_archivo, p_ruta_archivo, NOW(),
          p_fecha_vencimiento,
          IF(p_fecha_vencimiento IS NOT NULL AND p_fecha_vencimiento < NOW(), 'Vencido', 'Vigente'));
  SET p_id_soporte = LAST_INSERT_ID();
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_tipo_solicitud_cambiar_estado` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_tipo_solicitud_cambiar_estado`(
  IN p_id_tipo_solicitud INT,
  IN p_estado            VARCHAR(30)   -- Activo / Inactivo
)
BEGIN
  IF p_estado NOT IN ('Activo','Inactivo') THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Estado no válido (Activo / Inactivo)';
  END IF;
  UPDATE t_tipo_solicitudes SET estado_tipo_solicitud = p_estado
   WHERE id_tipo_solicitud = p_id_tipo_solicitud;
  IF ROW_COUNT() = 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El tipo de solicitud no existe o el estado no cambió';
  END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_tipo_solicitud_crear` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_tipo_solicitud_crear`(
  IN  p_nombre              VARCHAR(100),
  IN  p_descripcion         VARCHAR(500),
  IN  p_descripcion_tramite VARCHAR(500),
  IN  p_soporte_documento   VARCHAR(255),
  OUT p_id_tipo_solicitud   INT
)
BEGIN
  IF EXISTS (SELECT 1 FROM t_tipo_solicitudes WHERE nombre_tipo_solicitud = p_nombre) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Ya existe un tipo de solicitud con ese nombre';
  END IF;
  INSERT INTO t_tipo_solicitudes (nombre_tipo_solicitud, descripcion_tipo_solicitud,
                                  descripcion_tramite, soporte_documento, estado_tipo_solicitud)
  VALUES (p_nombre, p_descripcion, p_descripcion_tramite, p_soporte_documento, 'Activo');
  SET p_id_tipo_solicitud = LAST_INSERT_ID();
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_usuario_actualizar_contrasena` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_usuario_actualizar_contrasena`(
  IN p_id_usuario      INT,
  IN p_contrasena_hash VARCHAR(255)
)
BEGIN
  UPDATE t_usuarios
     SET contrasena_almacenada = p_contrasena_hash,
         intentos_fallidos = 0,
         estado_cuenta = IF(estado_cuenta = 'Bloqueado', 'Activo', estado_cuenta)
   WHERE id_usuario = p_id_usuario;
  IF ROW_COUNT() = 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El usuario no existe';
  END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_usuario_asignar_rol` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_usuario_asignar_rol`(
  IN p_id_usuario INT,
  IN p_id_rol     INT
)
BEGIN
  IF NOT EXISTS (SELECT 1 FROM t_roles WHERE id_rol = p_id_rol AND estado_rol = 'Activo') THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El rol no existe o está inactivo';
  END IF;
  UPDATE t_usuarios SET id_rol = p_id_rol WHERE id_usuario = p_id_usuario;
  IF ROW_COUNT() = 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El usuario no existe o ya tenía ese rol';
  END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_usuario_cambiar_estado` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_usuario_cambiar_estado`(
  IN p_id_usuario INT,
  IN p_estado     VARCHAR(20)   -- Activo / Bloqueado / Inactivo
)
BEGIN
  IF p_estado NOT IN ('Activo','Bloqueado','Inactivo') THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Estado de cuenta no válido (Activo / Bloqueado / Inactivo)';
  END IF;
  UPDATE t_usuarios
     SET estado_cuenta = p_estado,
         intentos_fallidos = IF(p_estado = 'Activo', 0, intentos_fallidos)
   WHERE id_usuario = p_id_usuario;
  IF ROW_COUNT() = 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El usuario no existe o el estado no cambió';
  END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_usuario_obtener_login` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_usuario_obtener_login`(
  IN p_nombre_usuario VARCHAR(100)
)
BEGIN
  SELECT u.id_usuario, u.nombre_usuario, u.contrasena_almacenada,
         u.estado_cuenta, u.intentos_fallidos, r.nombre_rol
    FROM t_usuarios u
    LEFT JOIN t_roles r ON r.id_rol = u.id_rol
   WHERE u.nombre_usuario = p_nombre_usuario;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_usuario_registrar` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_usuario_registrar`(
  IN  p_id_rol           INT,
  IN  p_numero_documento VARCHAR(30),
  IN  p_nombre_usuario   VARCHAR(100),
  IN  p_correo           VARCHAR(150),
  IN  p_celular          VARCHAR(20),
  IN  p_contrasena_hash  VARCHAR(255),
  OUT p_id_usuario       INT
)
BEGIN
  IF EXISTS (SELECT 1 FROM t_usuarios WHERE numero_documento = p_numero_documento) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Ya existe un usuario con ese número de documento';
  END IF;
  IF EXISTS (SELECT 1 FROM t_usuarios WHERE nombre_usuario = p_nombre_usuario) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El nombre de usuario ya está en uso';
  END IF;
  IF p_id_rol IS NOT NULL AND NOT EXISTS (SELECT 1 FROM t_roles WHERE id_rol = p_id_rol AND estado_rol = 'Activo') THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El rol no existe o está inactivo';
  END IF;
  INSERT INTO t_usuarios (id_rol, numero_documento, nombre_usuario, correo_electronico,
                          numero_celular, contrasena_almacenada, estado_cuenta, intentos_fallidos)
  VALUES (p_id_rol, p_numero_documento, p_nombre_usuario, p_correo,
          p_celular, p_contrasena_hash, 'Activo', 0);
  SET p_id_usuario = LAST_INSERT_ID();
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_usuario_registrar_intento_fallido` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_usuario_registrar_intento_fallido`(
  IN  p_nombre_usuario VARCHAR(100),
  IN  p_max_intentos   INT,
  OUT p_bloqueada      TINYINT
)
BEGIN
  DECLARE v_intentos INT;
  UPDATE t_usuarios
     SET intentos_fallidos = intentos_fallidos + 1
   WHERE nombre_usuario = p_nombre_usuario;
  SELECT intentos_fallidos INTO v_intentos
    FROM t_usuarios WHERE nombre_usuario = p_nombre_usuario;
  SET p_bloqueada = 0;
  IF v_intentos >= p_max_intentos THEN
    UPDATE t_usuarios SET estado_cuenta = 'Bloqueado' WHERE nombre_usuario = p_nombre_usuario;
    SET p_bloqueada = 1;
  END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_usuario_reiniciar_intentos` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_usuario_reiniciar_intentos`(
  IN p_id_usuario INT
)
BEGIN
  UPDATE t_usuarios SET intentos_fallidos = 0 WHERE id_usuario = p_id_usuario;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_vacante_cambiar_estado` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_vacante_cambiar_estado`(
  IN p_id_vacante INT,
  IN p_estado     VARCHAR(30)   -- Abierta / En proceso / Cerrada / Cancelada
)
BEGIN
  IF p_estado NOT IN ('Abierta','En proceso','Cerrada','Cancelada') THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Estado de vacante no válido';
  END IF;
  IF EXISTS (SELECT 1 FROM t_vacantes WHERE id_vacante = p_id_vacante
              AND estado_vacante IN ('Cerrada','Cancelada')) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La vacante ya está cerrada o cancelada';
  END IF;
  UPDATE t_vacantes SET estado_vacante = p_estado WHERE id_vacante = p_id_vacante;
  IF ROW_COUNT() = 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La vacante no existe o el estado no cambió';
  END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_vacante_solicitar` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_vacante_solicitar`(
  IN  p_id_cargo              INT,
  IN  p_id_solicitante        INT,
  IN  p_id_empleado_reemplazo INT,
  IN  p_area                  VARCHAR(100),
  IN  p_motivo_vacante        VARCHAR(500),
  OUT p_id_vacante            INT,
  OUT p_codigo_vacante        VARCHAR(30)
)
BEGIN
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    RESIGNAL;
  END;
  IF NOT EXISTS (SELECT 1 FROM t_cargo WHERE id_cargo = p_id_cargo AND estado_cargo = 'Activo') THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El cargo no existe o está inactivo';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM t_empleado WHERE id_empleado = p_id_solicitante) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El solicitante no existe';
  END IF;
  START TRANSACTION;
    -- Código temporal único; luego se genera el definitivo VAC-AAAA-0001
    INSERT INTO t_vacantes (codigo_vacante, id_cargo, id_solicitante, id_empleado_reemplazo,
                            area, motivo_vacante, estado_vacante)
    VALUES (CONCAT('TMP-', UUID_SHORT()), p_id_cargo, p_id_solicitante, p_id_empleado_reemplazo,
            p_area, p_motivo_vacante, 'Abierta');
    SET p_id_vacante = LAST_INSERT_ID();
    SET p_codigo_vacante = CONCAT('VAC-', YEAR(NOW()), '-', LPAD(p_id_vacante, 4, '0'));
    UPDATE t_vacantes SET codigo_vacante = p_codigo_vacante WHERE id_vacante = p_id_vacante;
  COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `v_aspirantes_soportes`
--

/*!50001 DROP VIEW IF EXISTS `v_aspirantes_soportes`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_aspirantes_soportes` AS select `a`.`id_aspirante` AS `id_aspirante`,`a`.`numero_documento` AS `numero_documento`,concat(`a`.`nombre_aspirante`,' ',`a`.`apellido_aspirante`) AS `aspirante`,`a`.`correo_electronico` AS `correo_electronico`,`a`.`estado_aspirante` AS `estado_aspirante`,`a`.`fecha_registro` AS `fecha_registro`,count(`s`.`id_documento_aspirante`) AS `total_soportes`,sum(`s`.`estado_documento` = 'Vigente') AS `soportes_vigentes` from (`t_aspirante` `a` left join `t_soportes_aspirante` `s` on(`s`.`id_aspirante` = `a`.`id_aspirante`)) group by `a`.`id_aspirante`,`a`.`numero_documento`,`a`.`nombre_aspirante`,`a`.`apellido_aspirante`,`a`.`correo_electronico`,`a`.`estado_aspirante`,`a`.`fecha_registro` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_autorizaciones_pendientes`
--

/*!50001 DROP VIEW IF EXISTS `v_autorizaciones_pendientes`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_autorizaciones_pendientes` AS select `a`.`id_autorizaciones` AS `id_autorizaciones`,`a`.`id_solicitud` AS `id_solicitud`,`ts`.`nombre_tipo_solicitud` AS `nombre_tipo_solicitud`,concat(`sol`.`nombre_empleado`,' ',`sol`.`apellido_empleado`) AS `solicitante`,concat(`au`.`nombre_empleado`,' ',`au`.`apellido_empleado`) AS `autorizador`,`a`.`ronda` AS `ronda`,`a`.`nivel` AS `nivel`,`a`.`fecha_asignacion` AS `fecha_asignacion`,`a`.`fecha_limite` AS `fecha_limite`,to_days(`a`.`fecha_limite`) - to_days(current_timestamp()) AS `dias_restantes` from ((((`t_autorizaciones` `a` join `t_solicitudes` `s` on(`s`.`id_solicitud` = `a`.`id_solicitud`)) join `t_tipo_solicitudes` `ts` on(`ts`.`id_tipo_solicitud` = `s`.`id_tipo_solicitud`)) join `t_empleado` `sol` on(`sol`.`id_empleado` = `s`.`id_empleado`)) left join `t_empleado` `au` on(`au`.`id_empleado` = `a`.`id_autorizador`)) where `a`.`decision` is null or `a`.`decision` = 'Pendiente' */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_documentos_empleado`
--

/*!50001 DROP VIEW IF EXISTS `v_documentos_empleado`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_documentos_empleado` AS select `d`.`id_documento_empleado` AS `id_documento_empleado`,`e`.`id_empleado` AS `id_empleado`,concat(`e`.`nombre_empleado`,' ',`e`.`apellido_empleado`) AS `empleado`,`d`.`tipo_documento` AS `tipo_documento`,`d`.`nombre_archivo` AS `nombre_archivo`,`d`.`ruta_archivo` AS `ruta_archivo`,`d`.`fecha_carga` AS `fecha_carga`,`d`.`fecha_vencimiento` AS `fecha_vencimiento`,to_days(`d`.`fecha_vencimiento`) - to_days(current_timestamp()) AS `dias_para_vencer`,`d`.`estado_documento` AS `estado_documento`,`u`.`nombre_usuario` AS `cargado_por` from ((`t_documentos_empleado` `d` join `t_empleado` `e` on(`e`.`id_empleado` = `d`.`id_empleado`)) left join `t_usuarios` `u` on(`u`.`id_usuario` = `d`.`id_usuario_cargado`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_documentos_por_vencer`
--

/*!50001 DROP VIEW IF EXISTS `v_documentos_por_vencer`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_documentos_por_vencer` AS select `v_documentos_empleado`.`id_documento_empleado` AS `id_documento_empleado`,`v_documentos_empleado`.`id_empleado` AS `id_empleado`,`v_documentos_empleado`.`empleado` AS `empleado`,`v_documentos_empleado`.`tipo_documento` AS `tipo_documento`,`v_documentos_empleado`.`nombre_archivo` AS `nombre_archivo`,`v_documentos_empleado`.`ruta_archivo` AS `ruta_archivo`,`v_documentos_empleado`.`fecha_carga` AS `fecha_carga`,`v_documentos_empleado`.`fecha_vencimiento` AS `fecha_vencimiento`,`v_documentos_empleado`.`dias_para_vencer` AS `dias_para_vencer`,`v_documentos_empleado`.`estado_documento` AS `estado_documento`,`v_documentos_empleado`.`cargado_por` AS `cargado_por` from `v_documentos_empleado` where `v_documentos_empleado`.`fecha_vencimiento` is not null and `v_documentos_empleado`.`fecha_vencimiento` between current_timestamp() and current_timestamp() + interval 30 day */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_empleados_detalle`
--

/*!50001 DROP VIEW IF EXISTS `v_empleados_detalle`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_empleados_detalle` AS select `e`.`id_empleado` AS `id_empleado`,`e`.`numero_documento` AS `numero_documento`,`e`.`tipo_documento` AS `tipo_documento`,concat(`e`.`nombre_empleado`,' ',`e`.`apellido_empleado`) AS `nombre_completo`,`e`.`fecha_nacimiento` AS `fecha_nacimiento`,`e`.`correo_personal` AS `correo_personal`,`e`.`numero_celular` AS `numero_celular`,`u`.`nombre_usuario` AS `nombre_usuario`,`r`.`nombre_rol` AS `nombre_rol`,`c`.`nombre_cargo` AS `nombre_cargo`,concat(`j`.`nombre_empleado`,' ',`j`.`apellido_empleado`) AS `jefe_actual`,`e`.`fecha_ingreso` AS `fecha_ingreso`,`e`.`fecha_retiro` AS `fecha_retiro`,`e`.`estado_laboral` AS `estado_laboral` from (((((`t_empleado` `e` join `t_usuarios` `u` on(`u`.`id_usuario` = `e`.`id_usuario`)) left join `t_roles` `r` on(`r`.`id_rol` = `u`.`id_rol`)) left join `t_cargo` `c` on(`c`.`id_cargo` = `e`.`id_cargo`)) left join `t_empleado_jefe` `ej` on(`ej`.`id_empleado` = `e`.`id_empleado` and `ej`.`estado_relacion` = 'Activa')) left join `t_empleado` `j` on(`j`.`id_empleado` = `ej`.`id_jefe`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_ingresos_detalle`
--

/*!50001 DROP VIEW IF EXISTS `v_ingresos_detalle`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_ingresos_detalle` AS select `i`.`id_ingreso` AS `id_ingreso`,concat(`e`.`nombre_empleado`,' ',`e`.`apellido_empleado`) AS `empleado`,`v`.`codigo_vacante` AS `codigo_vacante`,`c`.`nombre_cargo` AS `nombre_cargo`,concat(`th`.`nombre_empleado`,' ',`th`.`apellido_empleado`) AS `responsable_th`,concat(`jf`.`nombre_empleado`,' ',`jf`.`apellido_empleado`) AS `jefe_inmediato`,`i`.`gestionar_ingreso` AS `gestionar_ingreso`,`i`.`validacion_documental` AS `validacion_documental`,`i`.`vinculacion` AS `vinculacion`,`i`.`controlar_cumplimientos_requisitos` AS `controlar_cumplimientos_requisitos` from (((((`t_ingreso` `i` join `t_empleado` `e` on(`e`.`id_empleado` = `i`.`id_empleado`)) join `t_vacantes` `v` on(`v`.`id_vacante` = `i`.`id_vacante`)) left join `t_cargo` `c` on(`c`.`id_cargo` = `v`.`id_cargo`)) left join `t_empleado` `th` on(`th`.`id_empleado` = `i`.`id_responsable_th`)) left join `t_empleado` `jf` on(`jf`.`id_empleado` = `i`.`id_jefe_inmediato`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_jerarquia_jefes`
--

/*!50001 DROP VIEW IF EXISTS `v_jerarquia_jefes`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_jerarquia_jefes` AS select `ej`.`id_empleado_jefe` AS `id_empleado_jefe`,`e`.`id_empleado` AS `id_empleado`,concat(`e`.`nombre_empleado`,' ',`e`.`apellido_empleado`) AS `empleado`,`j`.`id_empleado` AS `id_jefe`,concat(`j`.`nombre_empleado`,' ',`j`.`apellido_empleado`) AS `jefe`,`ej`.`fecha_inicio` AS `fecha_inicio`,`ej`.`fecha_fin` AS `fecha_fin`,`ej`.`estado_relacion` AS `estado_relacion` from ((`t_empleado_jefe` `ej` join `t_empleado` `e` on(`e`.`id_empleado` = `ej`.`id_empleado`)) join `t_empleado` `j` on(`j`.`id_empleado` = `ej`.`id_jefe`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_postulaciones_detalle`
--

/*!50001 DROP VIEW IF EXISTS `v_postulaciones_detalle`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_postulaciones_detalle` AS select `p`.`id_postulacion` AS `id_postulacion`,`v`.`codigo_vacante` AS `codigo_vacante`,`c`.`nombre_cargo` AS `nombre_cargo`,`a`.`id_aspirante` AS `id_aspirante`,`a`.`numero_documento` AS `numero_documento`,concat(`a`.`nombre_aspirante`,' ',`a`.`apellido_aspirante`) AS `aspirante`,`a`.`correo_electronico` AS `correo_electronico`,`a`.`numero_celular` AS `numero_celular`,`p`.`fecha_postulacion` AS `fecha_postulacion`,`p`.`estado_postulacion` AS `estado_postulacion`,`p`.`observacion` AS `observacion` from (((`t_postulacion` `p` join `t_vacantes` `v` on(`v`.`id_vacante` = `p`.`id_vacante`)) left join `t_cargo` `c` on(`c`.`id_cargo` = `v`.`id_cargo`)) join `t_aspirante` `a` on(`a`.`id_aspirante` = `p`.`id_aspirante`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_resumen_solicitudes`
--

/*!50001 DROP VIEW IF EXISTS `v_resumen_solicitudes`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_resumen_solicitudes` AS select `ts`.`nombre_tipo_solicitud` AS `nombre_tipo_solicitud`,`s`.`estado_solicitud` AS `estado_solicitud`,count(0) AS `total` from (`t_solicitudes` `s` join `t_tipo_solicitudes` `ts` on(`ts`.`id_tipo_solicitud` = `s`.`id_tipo_solicitud`)) group by `ts`.`nombre_tipo_solicitud`,`s`.`estado_solicitud` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_solicitudes_detalle`
--

/*!50001 DROP VIEW IF EXISTS `v_solicitudes_detalle`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_solicitudes_detalle` AS select `s`.`id_solicitud` AS `id_solicitud`,concat(`e`.`nombre_empleado`,' ',`e`.`apellido_empleado`) AS `solicitante`,`ts`.`nombre_tipo_solicitud` AS `nombre_tipo_solicitud`,`s`.`descripcion_solicitud` AS `descripcion_solicitud`,`s`.`fecha_solicitud` AS `fecha_solicitud`,`s`.`estado_solicitud` AS `estado_solicitud`,concat(`au`.`nombre_empleado`,' ',`au`.`apellido_empleado`) AS `autorizador`,`rs`.`respuesta` AS `respuesta`,`rs`.`observacion_responsable` AS `observacion_responsable`,`rs`.`fecha_respuesta` AS `fecha_respuesta`,`ur`.`nombre_usuario` AS `respondido_por`,(select count(0) from `t_anexos_solicitud` `an` where `an`.`id_solicitud` = `s`.`id_solicitud`) AS `total_anexos` from (((((`t_solicitudes` `s` join `t_empleado` `e` on(`e`.`id_empleado` = `s`.`id_empleado`)) join `t_tipo_solicitudes` `ts` on(`ts`.`id_tipo_solicitud` = `s`.`id_tipo_solicitud`)) left join `t_empleado` `au` on(`au`.`id_empleado` = `s`.`id_autorizador`)) left join `t_respuesta_solicitud` `rs` on(`rs`.`id_solicitud` = `s`.`id_solicitud`)) left join `t_usuarios` `ur` on(`ur`.`id_usuario` = `rs`.`id_usuario_responsable`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_usuarios_roles`
--

/*!50001 DROP VIEW IF EXISTS `v_usuarios_roles`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_usuarios_roles` AS select `u`.`id_usuario` AS `id_usuario`,`u`.`numero_documento` AS `numero_documento`,`u`.`nombre_usuario` AS `nombre_usuario`,`u`.`correo_electronico` AS `correo_electronico`,`u`.`numero_celular` AS `numero_celular`,`r`.`id_rol` AS `id_rol`,`r`.`nombre_rol` AS `nombre_rol`,`u`.`estado_cuenta` AS `estado_cuenta`,`u`.`intentos_fallidos` AS `intentos_fallidos`,`u`.`fecha_creacion` AS `fecha_creacion` from (`t_usuarios` `u` left join `t_roles` `r` on(`r`.`id_rol` = `u`.`id_rol`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_vacantes_detalle`
--

/*!50001 DROP VIEW IF EXISTS `v_vacantes_detalle`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_vacantes_detalle` AS select `v`.`id_vacante` AS `id_vacante`,`v`.`codigo_vacante` AS `codigo_vacante`,`c`.`nombre_cargo` AS `nombre_cargo`,`v`.`area` AS `area`,`v`.`motivo_vacante` AS `motivo_vacante`,concat(`s`.`nombre_empleado`,' ',`s`.`apellido_empleado`) AS `solicitante`,concat(`r`.`nombre_empleado`,' ',`r`.`apellido_empleado`) AS `empleado_reemplazado`,`v`.`estado_vacante` AS `estado_vacante`,(select count(0) from `t_postulacion` `p` where `p`.`id_vacante` = `v`.`id_vacante`) AS `total_postulaciones` from (((`t_vacantes` `v` left join `t_cargo` `c` on(`c`.`id_cargo` = `v`.`id_cargo`)) left join `t_empleado` `s` on(`s`.`id_empleado` = `v`.`id_solicitante`)) left join `t_empleado` `r` on(`r`.`id_empleado` = `v`.`id_empleado_reemplazo`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-10-17 15:17:53
