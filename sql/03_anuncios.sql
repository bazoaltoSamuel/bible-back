-- =====================================================================
-- bible-back · anuncios (agenda de actividades de la iglesia)
--
--   mysql -u root -p --default-character-set=utf8mb4 bible -e "source sql/03_anuncios.sql"
--
-- Re-ejecutable: INSERT IGNORE contra uq_anuncios_titulo_dia.
-- Para cambiar horarios más adelante no hace falta tocar SQL: usar
-- PUT /anuncios/:id desde la app.
-- =====================================================================

USE bible;

CREATE TABLE IF NOT EXISTS anuncios (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    titulo      VARCHAR(150) NOT NULL,
    -- 1 = Lunes ... 7 = Domingo
    dia_semana  TINYINT      NOT NULL,
    hora_inicio VARCHAR(20)  NOT NULL,
    hora_fin    VARCHAR(20)  NULL,
    frecuencia  VARCHAR(20)  NOT NULL DEFAULT 'semanal',
    detalle     VARCHAR(255) NULL,
    activo      BOOLEAN      NOT NULL DEFAULT TRUE,
    orden       INT          NOT NULL DEFAULT 0,
    UNIQUE KEY uq_anuncios_titulo_dia (titulo, dia_semana),
    KEY idx_anuncios_dia (dia_semana, orden)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_unicode_ci;

INSERT IGNORE INTO anuncios
  (titulo, dia_semana, hora_inicio, hora_fin, frecuencia, detalle, orden) VALUES
  ('Oración',          1, '3:00 pm', '5:00 pm',  'semanal', NULL,                         1),
  ('Culto de oración', 2, '8:00 pm', '10:00 pm', 'semanal', NULL,                         2),
  ('Estudio bíblico',  4, '8:00 pm', '10:00 pm', 'semanal', NULL,                         3),
  ('Ayuno',            5, '8:00 am', '5:00 pm',  'semanal', NULL,                         4),
  ('Vigilia',          6, '8:00 pm', '12:00 am', 'mensual', 'Primer sábado de cada mes',  5),
  ('Culto dominical',  7, '9:30 am', NULL,       'semanal', NULL,                         6);
