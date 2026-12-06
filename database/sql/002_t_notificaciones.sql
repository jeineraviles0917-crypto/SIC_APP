-- Bandeja de notificaciones (HU-43 / RF-019)
CREATE TABLE IF NOT EXISTS `t_notificaciones` (
  `id_notificacion` int(11) NOT NULL AUTO_INCREMENT,
  `id_usuario` int(11) NOT NULL,
  `id_solicitud` int(11) DEFAULT NULL,
  `tipo_evento` varchar(40) NOT NULL,
  `asunto` varchar(150) NOT NULL,
  `mensaje` varchar(500) NOT NULL,
  `estado_notificacion` varchar(20) NOT NULL DEFAULT 'No leída',
  `fecha_creacion` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `fecha_lectura` datetime DEFAULT NULL,
  `estado_envio_correo` varchar(20) NOT NULL DEFAULT 'Pendiente',
  PRIMARY KEY (`id_notificacion`),
  KEY `idx_notificacion_usuario_estado` (`id_usuario`, `estado_notificacion`),
  KEY `fk_notificacion_solicitud` (`id_solicitud`),
  CONSTRAINT `fk_notificacion_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `t_usuarios` (`id_usuario`),
  CONSTRAINT `fk_notificacion_solicitud` FOREIGN KEY (`id_solicitud`) REFERENCES `t_solicitudes` (`id_solicitud`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;