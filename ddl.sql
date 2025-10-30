
CREATE SCHEMA IF NOT EXISTS `mydb` DEFAULT CHARACTER SET utf8 ;
USE `mydb` ;

-- -----------------------------------------------------
-- Table `mydb`.`categorias`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`categorias` ;

CREATE TABLE IF NOT EXISTS `mydb`.`categorias` (
  `id_categoria` INT NOT NULL AUTO_INCREMENT,
  `categoria` VARCHAR(45) NOT NULL,
  `descripcion` TEXT NULL,
  PRIMARY KEY (`id_categoria`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`posiciones`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`posiciones` ;

CREATE TABLE IF NOT EXISTS `mydb`.`posiciones` (
  `id_posicion` INT NOT NULL AUTO_INCREMENT,
  `posicion` VARCHAR(45) NOT NULL,
  `descripcion` TEXT NULL,
  PRIMARY KEY (`id_posicion`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`equipos`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`equipos` ;

CREATE TABLE IF NOT EXISTS `mydb`.`equipos` (
  `id_equipo` INT NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`id_equipo`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`jugadores`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`jugadores` ;

CREATE TABLE IF NOT EXISTS `mydb`.`jugadores` (
  `id_jugador` INT NOT NULL AUTO_INCREMENT,
  `nombres` VARCHAR(45) NOT NULL,
  `apellidos` VARCHAR(45) NOT NULL,
  `fecha_nacimiento` DATE NOT NULL,
  `peso` DECIMAL(2,2) NOT NULL,
  `estatura` DECIMAL(2,2) NOT NULL,
  `telefono` VARCHAR(15) NOT NULL,
  `correo` VARCHAR(50) NOT NULL,
  `id_categoria_fk` INT NOT NULL,
  `id_posicion_fk` INT NOT NULL,
  `id_equipo_fk` INT NOT NULL,
  PRIMARY KEY (`id_jugador`),
  CONSTRAINT `fk_jugador_categoria`
    FOREIGN KEY (`id_categoria_fk`)
    REFERENCES `mydb`.`categorias` (`id_categoria`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_jugador_posicion1`
    FOREIGN KEY (`id_posicion_fk`)
    REFERENCES `mydb`.`posiciones` (`id_posicion`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_jugador_equipo1`
    FOREIGN KEY (`id_equipo_fk`)
    REFERENCES `mydb`.`equipos` (`id_equipo`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;

CREATE UNIQUE INDEX `correo_UNIQUE` ON `mydb`.`jugadores` (`correo` ASC) VISIBLE;

CREATE INDEX `fk_jugador_categoria_idx` ON `mydb`.`jugadores` (`id_categoria_fk` ASC) VISIBLE;

CREATE INDEX `fk_jugador_posicion1_idx` ON `mydb`.`jugadores` (`id_posicion_fk` ASC) VISIBLE;

CREATE INDEX `fk_jugador_equipo1_idx` ON `mydb`.`jugadores` (`id_equipo_fk` ASC) VISIBLE;


-- -----------------------------------------------------
-- Table `mydb`.`entrenadores`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`entrenadores` ;

CREATE TABLE IF NOT EXISTS `mydb`.`entrenadores` (
  `id_entrenador` INT NOT NULL AUTO_INCREMENT,
  `nombres` VARCHAR(45) NOT NULL,
  `apellidos` VARCHAR(45) NOT NULL,
  `cedula` INT(20) NOT NULL,
  `telefono` VARCHAR(20) NOT NULL,
  `correo` VARCHAR(50) NOT NULL,
  `especialidad` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`id_entrenador`))
ENGINE = InnoDB;

CREATE UNIQUE INDEX `correo_UNIQUE` ON `mydb`.`entrenadores` (`correo` ASC) VISIBLE;


-- -----------------------------------------------------
-- Table `mydb`.`programa_entrenamiento`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`programa_entrenamiento` ;

CREATE TABLE IF NOT EXISTS `mydb`.`programa_entrenamiento` (
  `id_programa_entrenamiento` INT NOT NULL,
  `nombre` VARCHAR(50) NULL,
  `fecha_inic` DATE NOT NULL,
  `duracion` INT NOT NULL,
  `id_entrenador_fk` INT NOT NULL,
  PRIMARY KEY (`id_programa_entrenamiento`),
  CONSTRAINT `fk_programa_entrenamiento_entrenador1`
    FOREIGN KEY (`id_entrenador_fk`)
    REFERENCES `mydb`.`entrenadores` (`id_entrenador`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;

CREATE INDEX `fk_programa_entrenamiento_entrenador1_idx` ON `mydb`.`programa_entrenamiento` (`id_entrenador_fk` ASC) VISIBLE;


-- -----------------------------------------------------
-- Table `mydb`.`programa_categoria`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`programa_categoria` ;

CREATE TABLE IF NOT EXISTS `mydb`.`programa_categoria` (
  `id_programa_entrenamiento_fk` INT NOT NULL,
  `id_categoria_fk` INT NOT NULL,
  PRIMARY KEY (`id_programa_entrenamiento_fk`, `id_categoria_fk`),
  CONSTRAINT `fk_programa_entrenamiento_has_categoria_programa_entrenamiento1`
    FOREIGN KEY (`id_programa_entrenamiento_fk`)
    REFERENCES `mydb`.`programa_entrenamiento` (`id_programa_entrenamiento`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_programa_entrenamiento_has_categoria_categoria1`
    FOREIGN KEY (`id_categoria_fk`)
    REFERENCES `mydb`.`categorias` (`id_categoria`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;

CREATE INDEX `fk_programa_entrenamiento_has_categoria_categoria1_idx` ON `mydb`.`programa_categoria` (`id_categoria_fk` ASC) VISIBLE;

CREATE INDEX `fk_programa_entrenamiento_has_categoria_programa_entrenamie_idx` ON `mydb`.`programa_categoria` (`id_programa_entrenamiento_fk` ASC) VISIBLE;


-- -----------------------------------------------------
-- Table `mydb`.`ciudades`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`ciudades` ;

CREATE TABLE IF NOT EXISTS `mydb`.`ciudades` (
  `id_ciudad` INT NOT NULL AUTO_INCREMENT,
  `ciudad` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`id_ciudad`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`sedes`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`sedes` ;

CREATE TABLE IF NOT EXISTS `mydb`.`sedes` (
  `id_sede` INT NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(45) NOT NULL,
  `direccion` VARCHAR(45) NOT NULL,
  `id_ciudad_fk` INT NOT NULL,
  PRIMARY KEY (`id_sede`),
  CONSTRAINT `fk_sede_ciudad1`
    FOREIGN KEY (`id_ciudad_fk`)
    REFERENCES `mydb`.`ciudades` (`id_ciudad`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;

CREATE INDEX `fk_sede_ciudad1_idx` ON `mydb`.`sedes` (`id_ciudad_fk` ASC) VISIBLE;


-- -----------------------------------------------------
-- Table `mydb`.`complejos_deportivo`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`complejos_deportivo` ;

CREATE TABLE IF NOT EXISTS `mydb`.`complejos_deportivo` (
  `id_complejo_deportivo` INT NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(45) NOT NULL,
  `estado` ENUM('disponible', 'mantenimiento') NOT NULL DEFAULT 'disponible',
  `tipo` ENUM('cancha', 'gym', 'piscina') NOT NULL,
  `capacidad` INT(20) NOT NULL,
  `id_sede_fk` INT NOT NULL,
  PRIMARY KEY (`id_complejo_deportivo`),
  CONSTRAINT `fk_complejo_deportivo_sede1`
    FOREIGN KEY (`id_sede_fk`)
    REFERENCES `mydb`.`sedes` (`id_sede`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;

CREATE INDEX `fk_complejo_deportivo_sede1_idx` ON `mydb`.`complejos_deportivo` (`id_sede_fk` ASC) VISIBLE;


-- -----------------------------------------------------
-- Table `mydb`.`eventos`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`eventos` ;

CREATE TABLE IF NOT EXISTS `mydb`.`eventos` (
  `id_evento` INT NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(45) NOT NULL,
  `tipo` ENUM('amistoso', 'torneo', 'interno') NOT NULL,
  `fecha` DATETIME NOT NULL,
  `descripcion` TEXT NULL,
  PRIMARY KEY (`id_evento`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`lugar_evento`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`lugar_evento` ;

CREATE TABLE IF NOT EXISTS `mydb`.`lugar_evento` (
  `id_complejo_deportivo_fk` INT NOT NULL AUTO_INCREMENT,
  `id_evento_fk` INT NOT NULL,
  PRIMARY KEY (`id_complejo_deportivo_fk`, `id_evento_fk`),
  CONSTRAINT `fk_complejo_deportivo_has_evento_complejo_deportivo1`
    FOREIGN KEY (`id_complejo_deportivo_fk`)
    REFERENCES `mydb`.`complejos_deportivo` (`id_complejo_deportivo`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_complejo_deportivo_has_evento_evento1`
    FOREIGN KEY (`id_evento_fk`)
    REFERENCES `mydb`.`eventos` (`id_evento`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;

CREATE INDEX `fk_complejo_deportivo_has_evento_evento1_idx` ON `mydb`.`lugar_evento` (`id_evento_fk` ASC) VISIBLE;

CREATE INDEX `fk_complejo_deportivo_has_evento_complejo_deportivo1_idx` ON `mydb`.`lugar_evento` (`id_complejo_deportivo_fk` ASC) VISIBLE;


-- -----------------------------------------------------
-- Table `mydb`.`evento_equipo`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`evento_equipo` ;

CREATE TABLE IF NOT EXISTS `mydb`.`evento_equipo` (
  `id_evento_fk` INT NOT NULL AUTO_INCREMENT,
  `id_equipo_fk` INT NOT NULL,
  `resultados` INT NOT NULL,
  `evento_equipocol` VARCHAR(45) NULL,
  PRIMARY KEY (`id_evento_fk`, `id_equipo_fk`),
  CONSTRAINT `fk_evento_has_equipo_evento1`
    FOREIGN KEY (`id_evento_fk`)
    REFERENCES `mydb`.`eventos` (`id_evento`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_evento_has_equipo_equipo1`
    FOREIGN KEY (`id_equipo_fk`)
    REFERENCES `mydb`.`equipos` (`id_equipo`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;

CREATE INDEX `fk_evento_has_equipo_equipo1_idx` ON `mydb`.`evento_equipo` (`id_equipo_fk` ASC) VISIBLE;

CREATE INDEX `fk_evento_has_equipo_evento1_idx` ON `mydb`.`evento_equipo` (`id_evento_fk` ASC) VISIBLE;


-- -----------------------------------------------------
-- Table `mydb`.`sesiones`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`sesiones` ;

CREATE TABLE IF NOT EXISTS `mydb`.`sesiones` (
  `id_sesion` INT NOT NULL AUTO_INCREMENT,
  `fecha_sesion` DATETIME NOT NULL,
  `objetivo` VARCHAR(45) NOT NULL,
  `id_programa_entrenamiento_fk` INT NOT NULL,
  `id_jugador_fk` INT NOT NULL,
  PRIMARY KEY (`id_sesion`),
  CONSTRAINT `fk_sesion_programa_entrenamiento1`
    FOREIGN KEY (`id_programa_entrenamiento_fk`)
    REFERENCES `mydb`.`programa_entrenamiento` (`id_programa_entrenamiento`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_sesion_jugador1`
    FOREIGN KEY (`id_jugador_fk`)
    REFERENCES `mydb`.`jugadores` (`id_jugador`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;

CREATE INDEX `fk_sesion_programa_entrenamiento1_idx` ON `mydb`.`sesiones` (`id_programa_entrenamiento_fk` ASC) VISIBLE;

CREATE INDEX `fk_sesion_jugador1_idx` ON `mydb`.`sesiones` (`id_jugador_fk` ASC) VISIBLE;


-- -----------------------------------------------------
-- Table `mydb`.`arbitros`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`arbitros` ;

CREATE TABLE IF NOT EXISTS `mydb`.`arbitros` (
  `id_arbitro` INT NOT NULL AUTO_INCREMENT,
  `nombres` VARCHAR(45) NOT NULL,
  `apellidos` VARCHAR(45) NOT NULL,
  `cedula` INT(20) NOT NULL,
  `telefono` VARCHAR(20) NOT NULL,
  `correo` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`id_arbitro`))
ENGINE = InnoDB;

CREATE UNIQUE INDEX `correo_UNIQUE` ON `mydb`.`arbitros` (`correo` ASC) VISIBLE;


-- -----------------------------------------------------
-- Table `mydb`.`evento_arbitro`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`evento_arbitro` ;

CREATE TABLE IF NOT EXISTS `mydb`.`evento_arbitro` (
  `id_arbitro_fk` INT NOT NULL,
  `id_evento_fk` INT NOT NULL,
  PRIMARY KEY (`id_arbitro_fk`, `id_evento_fk`),
  CONSTRAINT `fk_arbitro_has_evento_arbitro1`
    FOREIGN KEY (`id_arbitro_fk`)
    REFERENCES `mydb`.`arbitros` (`id_arbitro`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_arbitro_has_evento_evento1`
    FOREIGN KEY (`id_evento_fk`)
    REFERENCES `mydb`.`eventos` (`id_evento`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
COMMENT = '		';

CREATE INDEX `fk_arbitro_has_evento_evento1_idx` ON `mydb`.`evento_arbitro` (`id_evento_fk` ASC) VISIBLE;

CREATE INDEX `fk_arbitro_has_evento_arbitro1_idx` ON `mydb`.`evento_arbitro` (`id_arbitro_fk` ASC) VISIBLE;


-- -----------------------------------------------------
-- Table `mydb`.`comisarios`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`comisarios` ;

CREATE TABLE IF NOT EXISTS `mydb`.`comisarios` (
  `id_arbitro` INT NOT NULL AUTO_INCREMENT,
  `nombres` VARCHAR(45) NOT NULL,
  `apellidos` VARCHAR(45) NOT NULL,
  `cedula` INT(20) NOT NULL,
  `telefono` VARCHAR(20) NOT NULL,
  `correo` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`id_arbitro`))
ENGINE = InnoDB;

CREATE UNIQUE INDEX `correo_UNIQUE` ON `mydb`.`comisarios` (`correo` ASC) VISIBLE;


-- -----------------------------------------------------
-- Table `mydb`.`evento_comisario`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`evento_comisario` ;

CREATE TABLE IF NOT EXISTS `mydb`.`evento_comisario` (
  `id_arbitro_fk` INT NOT NULL,
  `id_evento_fk` INT NOT NULL,
  PRIMARY KEY (`id_arbitro_fk`, `id_evento_fk`),
  CONSTRAINT `fk_comisario_has_evento_comisario1`
    FOREIGN KEY (`id_arbitro_fk`)
    REFERENCES `mydb`.`comisarios` (`id_arbitro`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_comisario_has_evento_evento1`
    FOREIGN KEY (`id_evento_fk`)
    REFERENCES `mydb`.`eventos` (`id_evento`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;

CREATE INDEX `fk_comisario_has_evento_evento1_idx` ON `mydb`.`evento_comisario` (`id_evento_fk` ASC) VISIBLE;

CREATE INDEX `fk_comisario_has_evento_comisario1_idx` ON `mydb`.`evento_comisario` (`id_arbitro_fk` ASC) VISIBLE;


