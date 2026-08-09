-- =====================================================================
-- bible-back · esquema completo
-- Ejecutar ANTES de los archivos de datos.
--
--   mysql -u root -p --default-character-set=utf8mb4 < sql/00_setup.sql
--
-- El nombre de la base DEBE ser `bible`: los archivos de datos traen los
-- INSERT cualificados como `bible.bible_rv60`, `bible.bible_rv60_books`.
-- =====================================================================

CREATE DATABASE IF NOT EXISTS bible
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE bible;

-- ---------------------------------------------------------------------
-- Libros de la Biblia (66 filas)
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS bible_rv60_books (
    id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(50) NOT NULL,
    abreviation VARCHAR(10) NOT NULL,
    testament   VARCHAR(1)  NOT NULL,
    genre       VARCHAR(45) NOT NULL,
    KEY idx_books_name (name),
    KEY idx_books_abreviation (abreviation)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_unicode_ci
  COMMENT = 'Libros de la Biblia';

-- ---------------------------------------------------------------------
-- Versículos RV60 (~31.100 filas)
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS bible_rv60 (
    book    INT      NOT NULL,
    chapter SMALLINT NOT NULL,
    verse   SMALLINT NOT NULL,
    text    LONGTEXT NOT NULL,
    -- Índice compuesto: cubre exactamente el WHERE de findVerses/findChapter
    -- (book = ? AND chapter = ? AND verse BETWEEN ? AND ?)
    KEY idx_bible_book_chapter_verse (book, chapter, verse),
    FULLTEXT KEY ft_bible_text (text)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_unicode_ci
  COMMENT = 'Versículos';

-- ---------------------------------------------------------------------
-- Cancionero (sin datos semilla en el repo: se llena por la API)
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS canciones (
    id       INT AUTO_INCREMENT PRIMARY KEY,
    titulo   VARCHAR(255) NOT NULL,
    numero   INT          NOT NULL,
    himnario VARCHAR(100) NOT NULL,
    KEY idx_canciones_himnario_numero (himnario, numero)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_unicode_ci;

-- OJO: la entidad Estrofa (src/entities/estrofa.entity.ts) usa `@Entity()`
-- sin nombre, así que TypeORM la resuelve a la tabla `estrofa` (singular),
-- mientras que sql/cancionero.sql crea `estrofas` (plural). Aquí se crea
-- `estrofas` y el arreglo correcto es en el código:
--     @Entity({ name: 'estrofas' })
CREATE TABLE IF NOT EXISTS estrofas (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    numero     INT     NOT NULL,
    texto      TEXT    NOT NULL,
    es_coro    BOOLEAN DEFAULT FALSE,
    cancion_id INT     NOT NULL,
    CONSTRAINT fk_estrofas_cancion
        FOREIGN KEY (cancion_id) REFERENCES canciones (id) ON DELETE CASCADE
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_unicode_ci;
