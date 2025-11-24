CREATE TABLE `dim_Persona` (
  `id_persona` int PRIMARY KEY,
  `id_sexo` int,
  `edad` int,
  `id_nivelConocimiento` int,
  `id_rol` int,
  `id_Ubicacion` int,
  `id_institucion` int,
  `riesgo` float
);

CREATE TABLE `dim_Sexo` (
  `id_sexo` int PRIMARY KEY,
  `sexoDes` ENUM ('Masculino', 'Femenino')
);

CREATE TABLE `dim_NivelCon` (
  `id_nivelConocimiento` int PRIMARY KEY,
  `nivelConDes` ENUM ('Ninguno', 'Bajo', 'Medio', 'Avanzado')
);

CREATE TABLE `dim_Rol` (
  `id_rol` int PRIMARY KEY,
  `rol` ENUM ('Ninguno', 'Directivos', 'DirectivosTISec', 'TecnicosTISec', 'PersonalWeb', 'PersonalGeneral')
);

CREATE TABLE `dim_Fecha` (
  `id_fecha` date PRIMARY KEY,
  `año` int,
  `mes` int,
  `día` int,
  `trimestre` int
);

CREATE TABLE `dim_Ubicacion` (
  `id_Ubicacion` int PRIMARY KEY,
  `pais` varchar(255),
  `comunidad` varchar(255),
  `municipio` varchar(255),
  `localidad` varchar(255),
  `cod_Postal` int
);

CREATE TABLE `dim_Institucion` (
  `id_institucion` int PRIMARY KEY,
  `nombre` varchar(255),
  `tipo_Inst` ENUM ('Privada', 'Publica'),
  `riesgoTotal` float
);

CREATE TABLE `dim_TipoCuestionario` (
  `id_tipoCuestionario` int PRIMARY KEY,
  `cuest_des` ENUM ('Directivos', 'PersonalTISec', 'DirectivoTISec', 'PersonalWeb', 'PersonalGeneral', 'CiudadanoBasicoMenor', 'CiudadanoMedioMenor', 'CiudadanoAvanzadoMenor', 'CiudadanoBasicoMayor', 'CiudadanoMedioMayor')
);

CREATE TABLE `dim_Pregunta` (
  `id_Pregunta` int PRIMARY KEY,
  `preg_des` varchar(255),
  `riesgo` float,
  `id_tipoResp` int,
  `id_dimension_TermSegu` int,
  `id_subcategoria` int,
  `id_tipoCuestionario` int,
  `is_Opinion` bit,
  `is_Principal` bit
); 

CREATE TABLE `dim_SubCategoria` (
  `id_categoria` int PRIMARY KEY,
  `categoria_des` varchar(255),
  `id_categoriaGeneral` int
);

CREATE TABLE `dim_CategoriaGeneral` (
  `id_categoriaGeneral` int PRIMARY KEY,
  `categoria_desgen` varchar(255)
);

CREATE TABLE `dim_TermSegu` (
  `id_dimension_TermSegu` int PRIMARY KEY,
  `dim_seguDes` ENUM ('Confidencialidad', 'Integridad', 'Disponibilidad', 'Autenticidad', 'NoRepudio')
);

CREATE TABLE `dim_tipoResp` (
  `id_tipoResp` int PRIMARY KEY,
  `frecuencia` bit,
  `likert` bit,
  `binario` bit
);

CREATE TABLE `respuesta` (
  `id_Respuesta` int PRIMARY KEY,
  `id_Pregunta` int,
  `id_Persona` int,
  `id_fecha` date,
  `valorResp` int
);

CREATE TABLE `dim_desResp` (
  `id_desResp` int PRIMARY KEY,
  `id_tipoResp` int,
  `columna` int,
  `valor` varchar(255),
  `id_Pregunta` int
);

ALTER TABLE `dim_Persona` ADD FOREIGN KEY (`id_sexo`) REFERENCES `dim_Sexo` (`id_sexo`);

ALTER TABLE `dim_Persona` ADD FOREIGN KEY (`id_rol`) REFERENCES `dim_Rol` (`id_rol`);

ALTER TABLE `dim_Persona` ADD FOREIGN KEY (`id_nivelConocimiento`) REFERENCES `dim_NivelCon` (`id_nivelConocimiento`);

ALTER TABLE `dim_Persona` ADD FOREIGN KEY (`id_Ubicacion`) REFERENCES `dim_Ubicacion` (`id_Ubicacion`);

ALTER TABLE `dim_Persona` ADD FOREIGN KEY (`id_institucion`) REFERENCES `dim_Institucion` (`id_institucion`);

ALTER TABLE `dim_Pregunta` ADD FOREIGN KEY (`id_subcategoria`) REFERENCES `dim_SubCategoria` (`id_categoria`);

ALTER TABLE `dim_Pregunta` ADD FOREIGN KEY (`id_dimension_TermSegu`) REFERENCES `dim_TermSegu` (`id_dimension_TermSegu`);

ALTER TABLE `dim_Pregunta` ADD FOREIGN KEY (`id_tipoCuestionario`) REFERENCES `dim_TipoCuestionario` (`id_tipoCuestionario`);

ALTER TABLE `respuesta` ADD FOREIGN KEY (`id_Persona`) REFERENCES `dim_Persona` (`id_persona`);

ALTER TABLE `respuesta` ADD FOREIGN KEY (`id_fecha`) REFERENCES `dim_Fecha` (`id_fecha`);

ALTER TABLE `respuesta` ADD FOREIGN KEY (`id_Pregunta`) REFERENCES `dim_Pregunta` (`id_Pregunta`);

ALTER TABLE `dim_Pregunta` ADD FOREIGN KEY (`id_tipoResp`) REFERENCES `dim_tipoResp` (`id_tipoResp`);

ALTER TABLE `dim_SubCategoria` ADD FOREIGN KEY (`id_categoriaGeneral`) REFERENCES `dim_CategoriaGeneral` (`id_categoriaGeneral`);

ALTER TABLE `dim_desResp` ADD FOREIGN KEY (`id_tipoResp`) REFERENCES `dim_tipoResp` (`id_tipoResp`);

ALTER TABLE `dim_desResp` ADD FOREIGN KEY (`id_Pregunta`) REFERENCES `dim_Pregunta` (`id_Pregunta`);


