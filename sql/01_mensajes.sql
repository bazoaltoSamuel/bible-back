-- =====================================================================
-- bible-back · mensajes categorizados para proyección
-- Ejecutar DESPUÉS de 00_setup.sql
--
--   mysql -u root -p --default-character-set=utf8mb4 bible -e "source sql/01_mensajes.sql"
-- =====================================================================

USE bible;

CREATE TABLE IF NOT EXISTS categorias (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    slug        VARCHAR(50)  NOT NULL UNIQUE,
    nombre      VARCHAR(100) NOT NULL,
    descripcion VARCHAR(255) NULL,
    orden       INT          NOT NULL DEFAULT 0
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS mensajes (
    id           INT AUTO_INCREMENT PRIMARY KEY,
    texto        TEXT         NOT NULL,
    referencia   VARCHAR(100) NOT NULL,
    activo       BOOLEAN      NOT NULL DEFAULT TRUE,
    categoria_id INT          NOT NULL,
    CONSTRAINT fk_mensajes_categoria
        FOREIGN KEY (categoria_id) REFERENCES categorias (id) ON DELETE CASCADE,
    KEY idx_mensajes_categoria_activo (categoria_id, activo),
    -- Permite re-correr el seed con INSERT IGNORE sin duplicar contenido
    UNIQUE KEY uq_mensajes_categoria_texto (categoria_id, texto(191))
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_unicode_ci;

-- ---------------------------------------------------------------------
-- Categorías
-- ---------------------------------------------------------------------
INSERT INTO categorias (slug, nombre, descripcion, orden) VALUES
  ('perdon',     'Perdón',      'Confesión, restauración y libertad del pasado',      1),
  ('amor',       'Amor',        'El amor de Dios y el amor al prójimo',               2),
  ('salvacion',  'Salvación',   'La obra de Cristo y la vida nueva',                  3),
  ('fe',         'Fe',          'Confiar en Dios cuando no vemos el camino',          4),
  ('esperanza',  'Esperanza',   'La promesa que sostiene en la espera',               5),
  ('gracia',     'Gracia',      'El favor inmerecido de Dios',                        6),
  ('consuelo',   'Consuelo',    'Dios cerca del quebrantado',                         7),
  ('paz',        'Paz',         'Descanso frente a la ansiedad y el temor',           8),
  ('fortaleza',  'Fortaleza',   'Fuerza de Dios en la prueba y la debilidad',         9),
  ('oracion',    'Oración',     'Buscar el rostro de Dios',                          10),
  ('gratitud',   'Gratitud',    'Reconocer lo que Dios ha hecho',                    11),
  ('adoracion',  'Adoración',   'Exaltar a Dios por quién es',                       12),
  ('familia',    'Familia',     'El hogar, los hijos y el matrimonio',               13),
  ('sabiduria',  'Sabiduría',   'Discernimiento para decidir y caminar',             14),
  ('servicio',   'Servicio',    'Servir a Dios sirviendo a otros',                   15)
ON DUPLICATE KEY UPDATE
  nombre      = VALUES(nombre),
  descripcion = VALUES(descripcion),
  orden       = VALUES(orden);
