INSERT INTO dim_Sexo (id_sexo, sexoDes) VALUES
(1, 'Masculino'),
(2, 'Femenino');

INSERT INTO dim_NivelCon (id_nivelConocimiento, nivelConDes) VALUES
(1, 'Ninguno'),
(2, 'Bajo'),
(3, 'Medio'),
(4, 'Avanzado');

INSERT INTO dim_Rol (id_rol, rol) VALUES
(1, 'Ninguno'),
(2, 'Directivos'),
(3, 'DirectivosTISec'),
(4, 'TecnicosTISec'),
(5, 'PersonalWeb'),
(6, 'PersonalGeneral');

INSERT INTO dim_Fecha (id_fecha, año, mes, día, trimestre)
SELECT 
  fecha,
  YEAR(fecha),
  MONTH(fecha),
  DAY(fecha),
  QUARTER(fecha)
FROM (
  SELECT DATE_ADD('2023-03-01', INTERVAL seq DAY) AS fecha
  FROM (
    SELECT @i := @i + 1 AS seq FROM information_schema.tables, (SELECT @i := 0) AS init LIMIT 30
  ) AS days
) AS fechas;

INSERT INTO dim_Institucion (id_institucion, nombre, tipo_Inst, riesgoTotal) VALUES
(1, 'Ninguno', 'Privada', 0),
(2, 'Universidad Autónoma de Madrid', 'Publica', 0.29),
(3, 'Colegio San Ignacio', 'Privada', 0.42),
(4, 'Centro de Formación Digital', 'Privada', 0.61),
(5, 'Escuela de Ciberseguridad Avanzada', 'Publica', 0.23),
(6, 'Instituto de Educación Técnica de Bilbao', 'Publica', 0.38),
(7, 'Academia Innovadora de Valencia', 'Privada', 0.40),
(8, 'Centro Integral de Formación Profesional', 'Publica', 0.50),
(9, 'Universidad del Atlántico', 'Privada', 0.27),
(10, 'Escuela Superior de Tecnología', 'Publica', 0.35);

INSERT INTO dim_Ubicacion (id_Ubicacion, pais,  comunidad, municipio, localidad, cod_Postal) VALUES
(1, 'España', 'Castilla-La Mancha', 'Toledo', 'Illescas', 45200),
(2, 'España', 'Castilla-La Mancha', 'Toledo', 'Ocaña', 45300),
(3, 'España', 'Castilla-La Mancha', 'Guadalajara', 'Azuqueca de Henares', 19200),
(4, 'España', 'Castilla-La Mancha', 'Albacete', 'La Roda', 02630),
(5, 'España', 'Castilla-La Mancha', 'Ciudad Real', 'Puertollano', 13500),
(6, 'España', 'Castilla-La Mancha', 'Cuenca', 'Tarancón', 16400),
(7, 'España', 'Castilla-La Mancha', 'Toledo', 'Consuegra', 45700),
(8, 'España', 'Castilla-La Mancha', 'Ciudad Real', 'Valdepeñas', 13300),
(9, 'España', 'Castilla-La Mancha', 'Albacete', 'Hellín', 02400),
(10, 'España', 'Castilla-La Mancha', 'Guadalajara', 'Cabanillas del Campo', 19171);

INSERT INTO dim_TipoCuestionario (id_tipoCuestionario, cuest_des) VALUES
(1, 'Directivos'),
(2, 'DirectivoTISec'),
(3, 'PersonalTISec'),
(4, 'PersonalWeb'),
(5, 'PersonalGeneral'),
(6, 'CiudadanoBasicoMenor'),
(7, 'CiudadanoMedioMenor'),
(8, 'CiudadanoAvanzadoMenor'),
(9, 'CiudadanoBasicoMayor'),
(10, 'CiudadanoMedioMayor');

INSERT INTO dim_TermSegu (id_dimension_TermSegu, dim_seguDes) VALUES
(1, 'Confidencialidad'),
(2, 'Integridad'),
(3, 'Disponibilidad'),
(4, 'Autenticidad'),
(5, 'NoRepudio');

INSERT INTO dim_CategoriaGeneral (id_categoriaGeneral, categoria_desgen) VALUES
(1, 'Gobernanza y Cumplimiento'),
(2, 'Formación, Concienciación y Cultura'),
(3, 'Gestión de Terceros y Cadena de Suministro'),
(4, 'Operaciones de Seguridad'),
(5, 'Pruebas y Ejercicios de Seguridad'),
(6, 'Resiliencia, Continuidad y Respuesta a Incidentes');

INSERT INTO dim_SubCategoria (id_categoria, categoria_des, id_categoriaGeneral) VALUES
(1, 'Gestión de activos y clasificación', 1),
(2, 'Cifrado y protección de datos', 1),
(3, 'Control de acceso', 1),
(4, 'Gobernanza / Gestión de Seguridad', 1),
(5, 'Conocimientos y Normativas', 1),

(6, 'Concienciación y Formación', 2),
(7, 'Uso de recursos y compromiso', 2),
(8, 'Preguntas de opinión sobre compromiso, cultura y percepción', 2),
(9, 'Formación y Concienciación Básica', 2),
(10, 'Detección y Evitación de Phishing y Fraudes', 2),
(11, 'Buenas Prácticas y Apoyo', 2),

(12, 'Gestión de terceros / Proveedores', 3),

(13, 'Monitorización y detección (CCTV, SIEM)', 4),
(14, 'Seguridad de la infraestructura', 4),
(15, 'Desarrollo seguro (DevSecOps, OWASP)', 4),
(16, 'Auditoría y Monitoreo (SIEM, informes ejecutivos, PDCA)', 4),
(17, 'Mitigación de amenazas', 4),
(18, 'Prevención de Inyección y Validación de Entradas', 4),
(19, 'Autenticación y Gestión de Sesiones', 4),
(20, 'Control de Acceso', 4),
(21, 'Configuración Segura del Servidor y Software', 4),
(22, 'Gestión de Contraseñas y Acceso', 4),
(23, 'Seguridad en Comunicación y Entorno de Trabajo', 4),
(24, 'Gestión de Contraseñas y Dispositivos Personales', 4),
(25, 'Uso Seguro de Internet y Redes Sociales', 4),
(26, 'Percepción y Prácticas de Protección', 4),
(27, 'Gestión de Contraseñas y Autenticación', 4),
(28, 'Seguridad Web y Navegación', 4),
(29, 'Privacidad y Datos Personales', 4),
(30, 'Seguridad de Dispositivos y Actualizaciones', 4),
(31, 'Autenticación, Contraseñas y Sesiones', 4),
(32, 'Conectividad Segura y Configuración de Red', 4),
(33, 'Privacidad de Datos y Rastreo', 4),
(34, 'Uso Seguro de Redes y Compartición de Información', 4),
(35, 'Gestión de Acceso y Contraseñas', 4),
(36, 'Protección de Datos y Cifrado', 4),
(37, 'Seguridad de Red Doméstica', 4),

(38, 'Pruebas y Ejercicios de Ciberseguridad (pentesting, phishing, incorporación de hallazgos)', 5),
(39, 'Pruebas y Gestión de Vulnerabilidades', 5),
(40, 'Ciclo de Vida de Desarrollo y Gestión de Vulnerabilidades', 5),

(41, 'Continuidad de negocio y recuperación (DRP)', 6),
(42, 'Respuesta a incidentes (plan, simulacros)', 6),
(43, 'Continuidad del negocio y Resiliencia (BCP/DRP, actualizaciones, simulacros de crisis)', 6),
(44, 'Preparación y Defensa (equipo IRT, velocidad de notificación, efectividad)', 6),
(45, 'Preparación frente a ciberataques', 6),
(46, 'Reporte de Incidentes y Apoyo Organizacional', 6),
(47, 'Copias de Seguridad y Resiliencia', 6),
(48, 'Resiliencia, Mantenimiento y Respuesta', 6);

INSERT INTO dim_tipoResp (id_tipoResp, frecuencia, likert, binario) VALUES
(1, 0, 1, 0),
(2, 1, 0, 0),
(3, 0, 0, 1);

#Cuestionario Directivos
INSERT INTO dim_Pregunta (id_Pregunta, preg_des, riesgo, id_tipoResp, id_dimension_TermSegu, id_subcategoria, id_tipoCuestionario, is_Opinion, is_Principal) VALUES
# Preguntas principales
(1, '¿La empresa está certificada con la Normativa ISO 27001 o con otros estándares de ciberseguridad similares?', 0.64, 3, 1, 4, 1, 0, 1),
(2, '¿Se imparten formaciones en ciberseguridad en la empresa?', 0.55, 3, 4, 6, 1, 0, 1),
(3, '¿La empresa tiene contratados a proveedores externos o terceros?', 0.52, 3, 3, 12, 1, 0, 1),
(4, '¿La empresa realiza auditorías de seguridad?', 0.60, 3, 2, 16, 1, 0, 1),
(5, '¿La empresa cuenta con un Plan de Continuidad del Negocio (BCP) o equivalente?', 0.68, 3, 3, 43, 1, 0, 1),
(6, '¿La empresa cuenta con un Plan de Recuperación ante Desastres (DRP) o equivalente?', 0.66, 3, 3, 43, 1, 0, 1),
(7, '¿Se realizan ejercicios de ciberseguridad para comprobar las defensas de la empresa?', 0.62, 3, 2, 38, 1, 0, 1),

# Gobernanza / Gestión de Seguridad (id_subcategoria = 4)
(8, '¿En qué medida crees que la empresa sigue las normativas o leyes de ciberseguridad implantadas?', 0.58, 1, 4, 4, 1, 1, 0),
(9, 'La empresa aplica de forma activa los controles y principios de la(s) norma(s) de ciberseguridad en las que está certificada (por ejemplo, ISO 27001).', 0.62, 1, 2, 4, 1, 0, 0),
(10, 'La empresa cumple con los requisitos de GDPR en la recogida y tratamiento de datos personales.', 0.65, 1, 1, 4, 1, 0, 0),
(11, 'La empresa mantiene un procedimiento documentado de revisión periódica de cumplimiento (interno o externo) para GDPR, ISO 27001 y otros marcos relevantes.', 0.60, 1, 5, 4, 1, 0, 0),
(12, 'La empresa dispone de un departamento operativo de Ciberseguridad con roles y responsabilidades claramente definidos.', 0.59, 1, 2, 4, 1, 0, 0),
(13, 'Las políticas de ciberseguridad están aprobadas por la alta dirección y se comunican regularmente a toda la organización.', 0.61, 1, 4, 4, 1, 0, 0),

# Concienciación y Formación (id_subcategoria = 6)
(14, '¿En qué medida considera que la formación en ciberseguridad de su empresa es efectiva?', 0.60, 1, 2, 6, 1, 1, 0),
(15, '¿Con qué frecuencia se imparten formaciones en ciberseguridad?', 0.58, 2, 5, 6, 1, 0, 0),
(16, '¿Con qué frecuencia se actualizan los contenidos de formación en ciberseguridad en función de nuevas amenazas?', 0.59, 2, 2, 6, 1, 0, 0),
(17, 'Los empleados de la empresa reciben una formación adecuada en ciberseguridad.', 0.62, 1, 2, 6, 1, 0, 0),
(18, 'La dirección fomenta una cultura de ciberseguridad con iniciativas de comunicación interna periódicas.', 0.57, 1, 4, 6, 1, 0, 0),
(19, '¿Se miden y revisan las métricas de asistencia y desempeño en los programas de formación?', 0.60, 2, 5, 6, 1, 0, 0),

# Gestión de terceros / Proveedores (id_subcategoria = 12)
(20, '¿En qué medida considera que las cláusulas de seguridad en los contratos con proveedores son adecuadas?', 0.58, 1, 2, 12, 1, 1, 0),
(21, '¿Con qué frecuencia se revisan las evaluaciones de seguridad de proveedores críticos?', 0.56, 2, 5, 12, 1, 0, 0),
(22, 'La empresa evalúa correctamente a los proveedores externos en términos de ciberseguridad antes de su contratación.', 0.60, 1, 2, 12, 1, 0, 0),
(23, 'La empresa exige certificaciones de seguridad (por ejemplo, ISO 27001) a sus proveedores críticos.', 0.62, 1, 1, 12, 1, 0, 0),
(24, 'Se monitoriza el cumplimiento de los controles de seguridad contractuales durante la relación con proveedores.', 0.61, 1, 2, 12, 1, 0, 0),
(25, 'Se realiza auditoría independiente de seguridad a los principales proveedores críticos.', 0.63, 1, 2, 12, 1, 0, 0),

# Auditoría y Monitoreo (id_subcategoria = 16)
(26, '¿En qué medida considera que los informes de auditoría proveen información útil para la dirección?', 0.55, 1, 5, 16, 1, 1, 0),
(27, '¿Con qué frecuencia se realizan auditorías de seguridad?', 0.58, 2, 3, 16, 1, 0, 0),
(28, 'La empresa realiza auditorías de seguridad de forma basada en estándares de ciberseguridad.', 0.62, 1, 2, 16, 1, 0, 0),
(29, 'La empresa utiliza herramientas SIEM para la recolección y correlación de eventos de seguridad.', 0.60, 1, 3, 16, 1, 0, 0),
(30, 'La empresa revisa los incidentes detectados por SIEM en reuniones ejecutivas.', 0.57, 1, 5, 16, 1, 0, 0),
(31, 'Se integran los resultados de auditorías con el proceso de mejora continua (PDCA).', 0.59, 1, 2, 16, 1, 0, 0),

# Continuidad del negocio y Resiliencia (id_subcategoria = 43)
(32, '¿En qué medida considera que el BCP (o equivalente) cubre todos los procesos críticos de la empresa?', 0.64, 1, 3, 43, 1, 1, 0),
(33, '¿Con qué frecuencia se revisan y actualizan las políticas de seguridad?', 0.58, 2, 2, 43, 1, 0, 0),
(34, '¿Se realizan pruebas de restauración de datos como parte del DRP (o equivalente)?', 0.60, 2, 3, 43, 1, 0, 0),
(35, '¿Se actualiza el BCP (o equivalente) después de cada cambio significativo en la infraestructura?', 0.61, 2, 3, 43, 1, 0, 0),
(36, 'La alta dirección participa en simulacros de crisis de ciberseguridad.', 0.59, 1, 4, 43, 1, 0, 0),

# Preparación y Defensa (id_subcategoria = 44)
(37, '¿Qué tan preparado/a se siente usted personalmente para actuar ante un incidente de ciberseguridad en su área?', 0.55, 1, 4, 44, 1, 1, 0),
(38, '¿En qué medida considera la velocidad de respuesta ante incidentes satisfactoria para mitigar el impacto?', 0.57, 1, 3, 44, 1, 1, 0),
(39, 'La empresa está preparada para defenderse de un ciberataque.', 0.62, 1, 2, 44, 1, 0, 0),
(40, 'La empresa cuenta con un equipo de respuesta a incidentes (IRT) formalmente establecido.', 0.64, 1, 2, 44, 1, 0, 0),
(41, '¿Cuánto tiempo tarda la junta directiva en ser informada de los incidentes críticos de seguridad?', 0.56, 2, 5, 44, 1, 0, 0),

# Pruebas y Ejercicios de Ciberseguridad (id_subcategoria = 38)
(42, '¿En qué medida cree que es efectivo realizar ejercicios de ciberseguridad (¿pentesting, simulaciones de phishing, etc.?) en la empresa?', 0.60, 1, 2, 38, 1, 1, 0),
(43, '¿Con qué grado de frecuencia se realizan ciber-ejercicios para comprobar la efectividad de los diferentes planes de gestión de ciberseguridad?', 0.59, 2, 2, 38, 1, 0, 0),
(44, '¿Con que frecuencia se realizan pruebas de penetración dirigidas a aplicaciones críticas de negocio?', 0.61, 2, 2, 38, 1, 0, 0),
(45, '¿Con qué frecuencia se llevan a cabo simulaciones de phishing a la plantilla?', 0.60, 2, 2, 38, 1, 0, 0),
(46, 'Los resultados de las pruebas de ciberseguridad se incorporan al plan de gestión de vulnerabilidades.', 0.63, 1, 2, 38, 1, 0, 0),
(47, 'Se evalúa el cumplimiento de los hallazgos de los ejercicios de ciberseguridad en plazos definidos y se reporta a la alta dirección.', 0.62, 1, 5, 38, 1, 0, 0),

# Opinión / Cultura / Compromiso (id_subcategoria = 8)
(48, '¿Qué nivel de compromiso personal cree tener con la ciberseguridad en la empresa?', 0.55, 1, 4, 8, 1, 1, 0),
(49, '¿En qué medida considera que la ciberseguridad está integrada en la estrategia general de la empresa?', 0.56, 1, 4, 8, 1, 1, 0),
(50, '¿En qué medida cree que sus decisiones como directivo/a tienen un impacto directo en la postura de ciberseguridad de la empresa?', 0.58, 1, 4, 8, 1, 1, 0),
(51, '¿Qué tan seguro/a se siente respecto al manejo de información confidencial dentro de su puesto de trabajo?', 0.55, 1, 1, 8, 1, 1, 0),
(52, '¿Cómo valora su grado de participación en decisiones de inversión en ciberseguridad?', 0.57, 1, 5, 8, 1, 1, 0);

#Cuestionario Directivos de TI/SEC
INSERT INTO dim_Pregunta (id_Pregunta, preg_des, riesgo, id_tipoResp, id_dimension_TermSegu, id_subcategoria, id_tipoCuestionario, is_Opinion, is_Principal) VALUES
#Preguntas Principales
(53, '¿La empresa mantiene un inventario de activos?', 0.62, 3, 2, 1, 2, 0, 1),
(54, '¿Se cifran los documentos o los archivos críticos de la empresa?', 0.63, 3, 1, 2, 2, 0, 1),
(55, '¿La empresa utiliza un sistema de autentificación de usuarios para el acceso físico de áreas críticas?', 0.60, 3, 4, 3, 2, 0, 1),
(56, '¿La empresa utiliza sistemas de monitoreo y CCTV?', 0.58, 3, 3, 13, 2, 0, 1),
(57, '¿Se utilizan metodologías seguras de desarrollo?', 0.59, 3, 2, 15, 2, 0, 1),
(58, '¿La empresa tiene un plan de mitigación de amenazas?', 0.61, 3, 2, 17, 2, 0, 1),
(59, '¿La empresa cuenta con un plan formal de respuesta a incidentes?', 0.65, 3, 3, 42, 2, 0, 1),
(60, '¿Existe un procedimiento documentado para la recuperación ante desastres (DRP)?', 0.64, 3, 3, 41, 2, 0, 1),
(61, '¿Existe un plan de continuidad de negocio en la empresa?', 0.64, 3, 3, 41, 2, 0, 1),

# Gestión de activos y clasificación (id_subcategoria = 1)
(62, '¿Cuánto cree que contribuye la gestión de activos y su clasificación al fortalecimiento de la postura de ciberseguridad de la empresa?', 0.60, 1, 2, 1, 2, 1, 0),
(63, '¿Con qué frecuencia se actualiza el inventario de activos?', 0.58, 2, 5, 1, 2, 0, 0),
(64, 'El inventario de activos refleja con precisión todos los cambios recientes en la infraestructura.', 0.59, 1, 2, 1, 2, 0, 0),
(65, 'La metodología usada para clasificar los activos según su criticidad y sensibilidad es adecuada.', 0.60, 1, 2, 1, 2, 0, 0),
(66, 'La información se clasifica según su nivel de seguridad.', 0.61, 1, 1, 1, 2, 0, 0),

# Cifrado y protección de datos (id_subcategoria = 2)
(67, '¿Crees que el nivel de cifrado que tenéis aplicado en archivos importantes de la empresa reduce eficazmente el riesgo de exposición de datos?', 0.62, 1, 1, 2, 2, 1, 0),
(68, 'La estrategia de cifrado aplicada en la empresa es segura.', 0.61, 1, 1, 2, 2, 0, 0),
(69, 'La gestión de claves y certificados de cifrado se realiza de forma oportuna y segura.', 0.60, 1, 1, 2, 2, 0, 0),
(70, 'La empresa utiliza canales seguros para transferir datos sensibles.', 0.59, 1, 1, 2, 2, 0, 0),
(71, '¿Con qué frecuencia se revisan los mecanismos de cifrado en uso para garantizar que sigan siendo robustos?', 0.58, 2, 5, 2, 2, 0, 0),

# Control de acceso (id_subcategoria = 3)
(72, '¿Considera que los procedimientos de registro y auditoría de accesos permiten detectar accesos no autorizados de manera efectiva?', 0.61, 1, 5, 3, 2, 1, 0),
(73, 'El sistema de autenticación y permisos de usuario garantiza que solo el personal autorizado acceda a sistemas sensibles.', 0.62, 1, 1, 3, 2, 0, 0),
(74, '¿Con qué frecuencia se revisan y actualizan los permisos de acceso para reflejar cambios de rol o de personal?', 0.59, 2, 5, 3, 2, 0, 0),

# Monitorización y detección (id_subcategoria = 13)
(75, '¿En qué medida crees que el sistema de monitorización de la empresa ayuda a la detección de instrucciones tanto físicas como digitales?', 0.60, 1, 3, 13, 2, 1, 0),
(76, 'Existen sistemas de monitoreo y CCTV en las áreas sensibles.', 0.59, 1, 3, 13, 2, 0, 0),
(77, 'Se realiza monitoreo continuo de eventos de seguridad mediante SIEM o herramientas equivalentes.', 0.62, 1, 3, 13, 2, 0, 0),
(78, '¿Con qué frecuencia se ajustan o refinan las reglas de alerta de monitoreo para adaptarse a nuevas tácticas de ataque?', 0.58, 2, 5, 13, 2, 0, 0),
(79, 'Los registros de eventos críticos se analizan de forma sistemática para identificar patrones sospechosos.', 0.60, 1, 3, 13, 2, 0, 0),
(80, 'La empresa utiliza sistemas de detección de intrusiones (IDS o IPS) en la red o en los equipos.', 0.61, 1, 3, 13, 2, 0, 0),

# Desarrollo seguro (id_subcategoria = 15)
(81, '¿Considera que el uso de metodologías seguras utilizadas previene la introducción de vulnerabilidades en la empresa?', 0.61, 1, 2, 15, 2, 1, 0),
(82, 'Se utilizan metodologías seguras de desarrollo como DevSecOps o las recomendaciones de OWASP.', 0.60, 1, 2, 15, 2, 0, 0),
(83, 'El código de las aplicaciones críticas es sometido a revisiones de seguridad antes de cada despliegue.', 0.59, 1, 2, 15, 2, 0, 0),
(84, '¿Con qué frecuencia se actualizan las dependencias y bibliotecas de software para corregir vulnerabilidades conocidas?', 0.58, 2, 2, 15, 2, 0, 0),

# Mitigación de amenazas (id_subcategoria = 17)
(85, '¿Considera que la estrategia de mitigación de amenazas responde adecuadamente al contexto de riesgos de la empresa?', 0.62, 1, 2, 17, 2, 1, 0),
(86, 'La empresa dispone de un catálogo actualizado de posibles amenazas y contramedidas.', 0.61, 1, 2, 17, 2, 0, 0),
(87, 'La empresa integra fuentes de inteligencia de amenazas en su catálogo de amenazas.', 0.60, 1, 2, 17, 2, 0, 0),
(88, '¿Con qué frecuencia se revisa y actualiza dicho catálogo para incluir nuevas tipologías de ataque?', 0.59, 2, 5, 17, 2, 0, 0),
(89, '¿Se realizan ejercicios de simulación de ataques (red teaming) para validar las contramedidas definidas?', 0.58, 2, 2, 17, 2, 0, 0),

# Respuesta a incidentes (id_subcategoria = 42)
(90, '¿Crees que el plan de respuesta a incidentes ha demostrado ser efectivo en simulacros o situaciones reales?', 0.63, 1, 2, 42, 2, 1, 0),
(91, 'Se realizan simulacros de incidentes de seguridad en la empresa.', 0.60, 1, 2, 42, 2, 0, 0),
(92, '¿Cada cuánto se evalúa la efectividad del plan de respuesta a incidentes?', 0.58, 2, 5, 42, 2, 0, 0),
(93, 'Tras cada incidente o simulacro, se documentan y aplican las acciones correctivas y preventivas.', 0.61, 1, 2, 42, 2, 0, 0),

# Continuidad del negocio y recuperación (id_subcategoria = 41)
(94, '¿En qué medida crees que el Plan de Continuidad de Negocio y Recuperación ante Desastres empleado en la empresa es sólido?', 0.64, 1, 3, 41, 2, 1, 0),
(95, '¿En qué medida crees que el procedimiento de Recuperación ante Desastres empleado en la empresa es sólido?', 0.64, 1, 3, 41, 2, 1, 0),
(96, '¿Cada cuánto se revisan las políticas de seguridad en la empresa?', 0.59, 2, 2, 41, 2, 0, 0),
(97, '¿Con qué frecuencia se actualizan las estrategias de seguridad en base a nuevas amenazas?', 0.58, 2, 2, 41, 2, 0, 0),
(98, '¿Con que frecuencia se prueban los procedimientos de restauración de datos con datos reales?', 0.60, 2, 3, 41, 2, 0, 0),

 # Seguridad de la infraestructura (id_subcategoria = 14)
(99, '¿En qué medida crees que la seguridad de la infraestructura en la empresa está bien implementada?', 0.63, 1, 2, 14, 2, 1, 0),
(100, 'La empresa mantiene un inventario actualizado de activos (hardware, software, nube).', 0.60, 1, 2, 14, 2, 0, 0),
(101, 'Se llevan a cabo revisiones periódicas de la seguridad de la infraestructura tecnológica.', 0.61, 1, 2, 14, 2, 0, 0),
(102, '¿Con qué periodicidad se realizan escaneos de vulnerabilidades y pentests?', 0.59, 2, 5, 14, 2, 0, 0),
(103, 'Se aplican parches críticos en un plazo máximo de 30 días tras CVEs de alto riesgo.', 0.62, 1, 2, 14, 2, 0, 0),

# Preparación frente a ciberataques (id_subcategoria = 45)
(104, '¿Crees que la empresa en tu opinión está preparada para enfrentar un ciberataque de alto impacto?', 0.64, 1, 2, 45, 2, 1, 0),
(105, 'La empresa dispone de un programa de concienciación y formación continua en ciberseguridad.', 0.60, 1, 2, 45, 2, 0, 0),
(106, '¿Con que frecuencia se forma a los empleados de la empresa en concienciación en ciberseguridad?', 0.58, 2, 2, 45, 2, 0, 0),

# Uso de recursos y compromiso (id_subcategoria = 7)
(107, '¿Crees que existe un compromiso real por parte de la alta dirección hacia la mejora continua en ciberseguridad?', 0.63, 1, 4, 7, 2, 1, 0),
(108, '¿Piensas que se destinan suficientes recursos (humanos, tecnológicos, financieros) a la ciberseguridad en la empresa?', 0.62, 1, 4, 7, 2, 1, 0),
(109, 'Se establecen KPI de ciberseguridad y se reportan al consejo de administración.', 0.61, 1, 4, 7, 2, 0, 0);

#Cuestionario Técnicos TI/SEC
INSERT INTO dim_Pregunta (id_Pregunta, preg_des, riesgo, id_tipoResp, id_dimension_TermSegu, id_subcategoria, id_tipoCuestionario, is_Opinion, is_Principal) VALUES
#Preguntas Principales
(110, '¿El acceso de los empleados se revoca de manera oportuna cuando son dados de baja o despedidos?', 0.62, 1, 2, 35, 3, 0, 1),
(111, '¿La empresa cifra los datos confidenciales?', 0.63, 1, 1, 36, 3, 0, 1),
(112, '¿La empresa etiqueta los datos confidenciales?', 0.60, 1, 1, 36, 3, 0, 1),
(113, '¿Se realizan pruebas de seguridad durante el ciclo de desarrollo?', 0.61, 1, 2, 39, 3, 0, 1),
(114, '¿La empresa utiliza sistemas de monitoreo y CCTV?', 0.58, 1, 3, 13, 3, 0, 1),

 # Control de Acceso (id_subcategoria = 35)
(115, '¿Crees que la empresa realiza una rápida y eficaz revocación de accesos al finalizar la relación laboral (baja o despido) de cualquier empleado?', 0.61, 1, 2, 35, 3, 1, 0),
(116, 'La empresa utiliza un control de acceso basado en roles (RBAC) de forma efectiva, asignando permisos mínimos necesarios.', 0.60, 1, 2, 35, 3, 0, 0),
(117, 'Se implementa autenticación multifactor (MFA) en los sistemas críticos sin degradar la experiencia de usuario ni la operatividad.', 0.59, 1, 2, 35, 3, 0, 0),
(118, 'Los accesos a sistemas críticos se revisan de manera periódica para detectar cuentas huérfanas o permisos innecesarios.', 0.58, 1, 2, 35, 3, 0, 0),
(119, '¿Con qué frecuencia se revisan los accesos a sistemas críticos?', 0.57, 2, 5, 35, 3, 0, 0),

# Clasificación y Cifrado de Datos (id_subcategoria = 36)
(120, '¿Crees que el cifrado de datos confidenciales que utiliza la empresa es adecuado para proteger la información sensible?', 0.62, 1, 1, 36, 3, 1, 0),
(121, 'Los documentos confidenciales se etiquetan correctamente según la clasificación de la empresa.', 0.60, 1, 1, 36, 3, 0, 0),
(122, 'La empresa cifra adecuadamente los archivos y documentos sensibles en reposo y en tránsito.', 0.61, 1, 1, 36, 3, 0, 0),
(123, 'Se utilizan estándares de cifrado robustos, como AES-256, y se gestionan correctamente las claves.', 0.60, 1, 1, 36, 3, 0, 0),
(124, 'Los mecanismos de cifrado utilizados son consistentes y apropiados para cada tipo de información tratada.', 0.59, 1, 1, 36, 3, 0, 0),

# Pruebas y Gestión de Vulnerabilidades (id_subcategoria = 39)
(125, '¿Estas satisfecho con la cobertura y frecuencia de las pruebas de seguridad implementadas en el ciclo de desarrollo?', 0.63, 1, 2, 39, 3, 1, 0),
(126, '¿Consideras que las pruebas de seguridad en desarrollo son suficientes para detectar fallos críticos antes del despliegue?', 0.62, 1, 2, 39, 3, 1, 0),
(127, 'Se implementan pruebas de seguridad (SAST/DAST) durante el desarrollo de software para detectar vulnerabilidades tempranas.', 0.61, 1, 2, 39, 3, 0, 0),
(128, 'La empresa gestiona activamente las vulnerabilidades identificadas y aplica parches de seguridad de forma oportuna.', 0.60, 1, 2, 39, 3, 0, 0),
(129, '¿Con qué frecuencia se realizan pruebas de penetración (pentesting) externas e internas?', 0.59, 2, 5, 39, 3, 0, 0),

# Monitorización y detección (id_subcategoria = 13)
(130, '¿Crees que las capacidades de monitoreo y análisis de seguridad de la empresa son eficaces para detectar y responder a incidentes?', 0.64, 1, 3, 13, 3, 1, 0),
(131, 'El tráfico de red es monitoreado continuamente para detectar amenazas potenciales.', 0.61, 1, 3, 13, 3, 0, 0),
(132, '¿Con qué frecuencia se analizan logs en busca de actividad sospechosa?', 0.60, 2, 5, 13, 3, 0, 0),
(133, '¿Con qué frecuencia se revisan las alertas generadas por los sistemas de monitoreo (SIEM)?', 0.59, 2, 5, 13, 3, 0, 0),
(134, '¿Cada cuánto se revisan las grabaciones de seguridad (CCTV, registros de acceso físico) para detectar posibles incidentes?', 0.58, 2, 5, 13, 3, 0, 0);

#Cuestionario Técnicos WEB
INSERT INTO dim_Pregunta (id_Pregunta, preg_des, riesgo, id_tipoResp, id_dimension_TermSegu, id_subcategoria, id_tipoCuestionario, is_Opinion, is_Principal) VALUES
#Preguntas Principales
(135, '¿Existen medidas efectivas para prevenir ataques de inyección como SQL Injection, XML Injection o Code Injection?', 0.64, 1, 2, 18, 4, 0, 1),
(136, '¿Se protege la autentificación y la gestión de sesiones en las aplicaciones web de la empresa?', 0.63, 1, 2, 19, 4, 0, 1),
(137, '¿La aplicación o web implementa controles de acceso, permitiendo únicamente los accesos autorizados?', 0.62, 1, 2, 20, 4, 0, 1),
(138, '¿En la empresa se siguen los procesos del ciclo de vida del desarrollo de software (SDLC)?', 0.60, 1, 2, 40, 4, 0, 1),

 # Prevención de Inyección y Validación de Entradas (id_subcategoria = 18)
(139, '¿Consideras que las medidas actuales de prevención de inyección (SQLi, XMLi, code injection) son eficaces?', 0.63, 1, 2, 18, 4, 1, 0),
(140, 'El código de la aplicación valida y filtra adecuadamente la entrada de datos de los usuarios.', 0.60, 1, 2, 18, 4, 0, 0),
(141, 'La validación de entrada en las aplicaciones web de la empresa es efectiva.', 0.61, 1, 2, 18, 4, 0, 0),
(142, 'Se aplican medidas para prevenir la inyección de scripts maliciosos en las aplicaciones web (Cross-Site Scripting).', 0.62, 1, 2, 18, 4, 0, 0),
(143, 'Las aplicaciones gestionan correctamente la deserialización de objetos para prevenir la ejecución de código malicioso.', 0.61, 1, 2, 18, 4, 0, 0),
(144, '¿Con qué frecuencia se realizan pruebas de seguridad para detectar vulnerabilidades de inyección?', 0.60, 2, 5, 18, 4, 0, 0),

# Autenticación y Gestión de Sesiones (id_subcategoria = 19)
(145, '¿En qué medida crees que es efectiva la protección de la autenticación y la gestión de sesiones en las aplicaciones web de la empresa?', 0.64, 1, 2, 19, 4, 1, 0),
(146, 'La autenticación y la gestión de sesiones están protegidas adecuadamente contra secuestro o fijación de sesión.', 0.62, 1, 2, 19, 4, 0, 0),
(147, 'Se implementan correctamente medidas de autenticación multifactor (MFA) en los accesos críticos de las aplicaciones web.', 0.60, 1, 2, 19, 4, 0, 0),
(148, 'HTTPS se utiliza adecuadamente para proteger las comunicaciones y el cifrado de datos sensibles.', 0.59, 1, 2, 19, 4, 0, 0),
(149, '¿Con qué frecuencia se revisan y actualizan los certificados SSL/TLS?', 0.58, 2, 1, 19, 4, 0, 0),

# Control de Acceso y Privilegios (id_subcategoria = 20)
(150, '¿Crees que los controles de acceso en las aplicaciones o webs de la empresa garantizan una separación clara de privilegios?', 0.64, 1, 2, 20, 4, 1, 0),
(151, 'Los usuarios tienen restringido el acceso según sus privilegios, definidos por roles claros.', 0.62, 1, 2, 20, 4, 0, 0),
(152, 'Existen controles eficaces para prevenir la escalada de privilegios en las aplicaciones.', 0.60, 1, 2, 20, 4, 0, 0),
(153, 'Los controles de acceso implementados en la empresa son efectivos.', 0.61, 1, 2, 20, 4, 0, 0),
(154, '¿Se realizan auditorías periódicas sobre los accesos a las aplicaciones y sistemas?', 0.59, 2, 5, 20, 4, 0, 0),

# Configuración Segura del Servidor y Software (id_subcategoria = 21)
(155, '¿Crees que la configuración de servidores y software mantiene una postura de seguridad adecuada?', 0.62, 1, 2, 21, 4, 1, 0),
(156, 'Las configuraciones predeterminadas (por ejemplo, contraseñas o puertos abiertos) han sido cambiadas correctamente.', 0.60, 1, 2, 21, 4, 0, 0),
(157, 'Existen procesos formales para revisar y asegurar la configuración del servidor y el software.', 0.59, 1, 2, 21, 4, 0, 0),
(158, 'La empresa realiza una gestión activa de vulnerabilidades en bibliotecas y componentes de software.', 0.61, 1, 2, 21, 4, 0, 0),
(159, '¿Con qué frecuencia se revisan y actualizan las configuraciones del servidor y software para mitigar vulnerabilidades?', 0.58, 2, 5, 21, 4, 0, 0),

# Ciclo de Vida de Desarrollo y Gestión de Vulnerabilidades (id_subcategoria = 40)
(160, '¿En qué medida crees que se aplica la integración de seguridad en todas las fases del SDLC?', 0.63, 1, 2, 40, 4, 1, 0),
(161, 'Se implementan pruebas de seguridad (SAST/DAST) durante el desarrollo de la aplicación web.', 0.62, 1, 2, 40, 4, 0, 0),
(162, 'La empresa gestiona activamente las vulnerabilidades y aplica parches de seguridad de forma oportuna.', 0.61, 1, 2, 40, 4, 0, 0),
(163, 'El tráfico de red es monitoreado continuamente para detectar amenazas potenciales en las aplicaciones web.', 0.60, 1, 2, 40, 4, 0, 0),
(164, '¿Con qué frecuencia se analizan logs en busca de actividad sospechosa?', 0.59, 2, 5, 40, 4, 0, 0);

#Cuestionario Personal General
INSERT INTO dim_Pregunta (id_Pregunta, preg_des, riesgo, id_tipoResp, id_dimension_TermSegu, id_subcategoria, id_tipoCuestionario, is_Opinion, is_Principal) VALUES
#Preguntas Principales
(165, '¿En la empresa se realiza una formación de seguridad informática para los empleados?', 0.61, 1, 4, 9, 5, 0, 1),
(166, '¿Crees que en la empresa se utilizan contraseñas seguras para proteger la información personal y de carácter privado?', 0.62, 1, 1, 22, 5, 0, 1),

 # Formación y Concienciación (id_subcategoria = 9)
(167, '¿Consideras que la formación en seguridad informática que has recibido es útil y mejora tu comportamiento digital?', 0.60, 1, 4, 9, 5, 1, 0),
(168, 'Sé qué hacer si recibo un correo sospechoso.', 0.59, 1, 4, 9, 5, 0, 0),
(169, 'Me siento confiado/a para identificar intentos de phishing.', 0.60, 1, 4, 9, 5, 0, 0),
(170, 'Sé a quién contactar en caso de un incidente de seguridad.', 0.58, 1, 4, 9, 5, 0, 0),
(171, '¿Con qué frecuencia participas en formaciones o charlas sobre ciberseguridad?', 0.57, 2, 5, 9, 5, 0, 0),

# Gestión de Contraseñas y Acceso (id_subcategoria = 22)
(172, '¿Crees que el uso de contraseñas seguras para proteger la información personal y de carácter privado en la empresa es realmente útil?', 0.61, 1, 1, 22, 5, 1, 0),
(173, 'Se utilizan contraseñas diferentes para cada sistema o cuenta de la empresa.', 0.60, 1, 1, 22, 5, 0, 0),
(174, 'En la empresa se cambian las contraseñas regularmente.', 0.59, 1, 1, 22, 5, 0, 0),
(175, 'Se hace uso de un gestor de contraseñas para almacenar las credenciales de los empleados.', 0.58, 1, 1, 22, 5, 0, 0),
(176, '¿Con qué frecuencia se actualizan o actualizas las contraseñas en la empresa?', 0.57, 2, 1, 22, 5, 0, 0),

# Seguridad en Comunicación y Entorno de Trabajo (id_subcategoria = 23)
(177, '¿En qué medida crees que aplicas buenas prácticas de seguridad en tu trabajo diario?', 0.60, 1, 2, 23, 5, 1, 0),
(178, '¿En qué medida crees que se aplican buenas prácticas de seguridad en general en la empresa?', 0.59, 1, 2, 23, 5, 1, 0),
(179, 'Verificas siempre el remitente antes de abrir enlaces o adjuntos en correos electrónicos.', 0.58, 1, 2, 23, 5, 0, 0),
(180, 'Evitas conectarme a redes WiFi públicas sin protección cuando trabajo.', 0.57, 1, 2, 23, 5, 0, 0),
(181, 'Bloqueas o apagas tu ordenador cuando te alejas de tu puesto de trabajo.', 0.56, 1, 2, 23, 5, 0, 0),
(182, 'Sabes cómo identificar sitios web fraudulentos o de phishing.', 0.58, 1, 2, 23, 5, 0, 0),

# Reporte de Incidentes y Apoyo Organizacional (id_subcategoria = 46)
(183, '¿En qué medida crees que recibes apoyo de la empresa para mantener prácticas seguras?', 0.60, 1, 4, 46, 5, 1, 0),
(184, '¿Te sientes preparado/a para reconocer amenazas comunes como correos fraudulentos o sitios web maliciosos?', 0.59, 1, 4, 46, 5, 1, 0),
(185, '¿Crees que la cultura de seguridad en la empresa promueve un entorno consciente del riesgo digital?', 0.58, 1, 4, 46, 5, 1, 0),
(186, 'Reportas cualquier actividad sospechosa en tu equipo o cuenta de usuario.', 0.57, 1, 4, 46, 5, 0, 0);

#Cuestionario Ciudadano menor de 50 años con conocimiento básico.
INSERT INTO dim_Pregunta (id_Pregunta, preg_des, riesgo, id_tipoResp, id_dimension_TermSegu, id_subcategoria, id_tipoCuestionario, is_Opinion, is_Principal) VALUES
# Formación y Concienciación Básica (id_subcategoria = 9)
(187, '¿En qué medida crees que te sientes preparado/a para mantenerme seguro/a en internet?', 0.57, 1, 4, 9, 6, 1, 0),
(188, 'Te han explicado alguna vez cómo mantenerte seguro en internet.', 0.56, 1, 4, 9, 6, 0, 0),
(189, 'Sabes qué es un antivirus y para qué sirve.', 0.55, 1, 4, 9, 6, 0, 0),
(190, 'Sabes qué es un virus o malware.', 0.55, 1, 4, 9, 6, 0, 0),
(191, 'Has escuchado consejos sobre no abrir correos de personas desconocidas.', 0.56, 1, 4, 9, 6, 0, 0),
(192, '¿Con qué frecuencia participas en formaciones o lees información sobre seguridad en internet?', 0.54, 2, 5, 9, 6, 0, 0),

# Gestión de Contraseñas y Dispositivos Personales (id_subcategoria = 24)
(193, '¿En qué medida consideras que tus contraseñas y dispositivos están bien protegidos?', 0.58, 1, 1, 24, 6, 1, 0),
(194, 'Sabes qué es una contraseña segura.', 0.57, 1, 1, 24, 6, 0, 0),
(195, 'Utilizas diferentes contraseñas para cada cuenta o servicio (redes sociales, juegos).', 0.56, 1, 1, 24, 6, 0, 0),
(196, 'Utilizas un gestor de contraseñas o una técnica para recordarlas de forma segura.', 0.55, 1, 1, 24, 6, 0, 0),
(197, '¿Con qué frecuencia cambias tus contraseñas personales?', 0.54, 2, 1, 24, 6, 0, 0),
(198, '¿Bloqueas o apagas tus dispositivos (PC, móvil, tablet) cuando no los usas?', 0.55, 1, 1, 24, 6, 0, 0),

# Uso Seguro de Internet y Redes Sociales (id_subcategoria = 25)
(199, '¿En qué medida te sientes consciente de los riesgos al compartir información en internet?', 0.57, 1, 1, 25, 6, 1, 0),
(200, '¿Cómo calificarías tu nivel de seguridad al navegar en internet?', 0.56, 1, 1, 25, 6, 1, 0),
(201, 'Has compartido alguna vez información personal (dirección, teléfono) en internet.', 0.55, 1, 1, 25, 6, 0, 0),
(202, 'No aceptas solicitudes de amistad de desconocidos en redes sociales.', 0.55, 1, 1, 25, 6, 0, 0),
(203, 'Evitas compartir tu contraseña con amigos o desconocidos.', 0.55, 1, 1, 25, 6, 0, 0),
(204, 'Sabes qué es el phishing o suplantación de identidad.', 0.56, 1, 1, 25, 6, 0, 0),
(205, '¿Con qué frecuencia te llegan correos sospechosos o de phishing?', 0.54, 2, 1, 25, 6, 0, 0),

# Percepción y Prácticas de Protección (id_subcategoria = 26)
(206, '¿En qué medida crees que tus dispositivos están suficientemente protegidos contra amenazas?', 0.57, 1, 1, 26, 6, 1, 0),
(207, '¿Qué tan consciente eres de los riesgos de compartir tu información personal en internet?', 0.56, 1, 1, 26, 6, 1, 0),
(208, 'Realizas análisis de virus en tus dispositivos.', 0.56, 1, 1, 26, 6, 0, 0),
(209, '¿Con qué frecuencia realizas un análisis de virus o malware en tus dispositivos?', 0.55, 2, 1, 26, 6, 0, 0),
(210, 'No descargas archivos o programas de páginas desconocidas.', 0.55, 1, 1, 26, 6, 0, 0),
(211, 'No has instalado alguna vez una aplicación sin verificar su seguridad.', 0.55, 1, 1, 26, 6, 0, 0);

#Cuestionario Ciudadano menor de 50 años con conocimiento intermedio.
INSERT INTO dim_Pregunta (id_Pregunta, preg_des, riesgo, id_tipoResp, id_dimension_TermSegu, id_subcategoria, id_tipoCuestionario, is_Opinion, is_Principal) VALUES
 # Gestión de Contraseñas y Autenticación (id_subcategoria = 27)
(212, '¿En qué medida crees que tus prácticas de creación y gestión de contraseñas son seguras?', 0.60, 1, 1, 27, 7, 1, 0),
(213, 'Creas contraseñas largas (más de 8 caracteres) y seguras para tus cuentas en línea.', 0.59, 1, 1, 27, 7, 0, 0),
(214, '¿Con qué frecuencia cambias tus contraseñas por motivos de segurida?', 0.58, 2, 1, 27, 7, 0, 0),
(215, 'Sabes habilitar la autenticación de dos factores (2FA).', 0.58, 1, 1, 27, 7, 0, 0),
(216, 'Habilitas la autenticación de dos factores (2FA) almenos en tus cuentas más importantes.', 0.57, 1, 1, 27, 7, 0, 0),
(217, 'Cambias tu contraseña si crees que alguien más la conoce', 0.56, 1, 1, 27, 7, 0, 0),
(218, 'Cierras sesión cuando terminas de usar una computadora pública o compartida.', 0.55, 1, 1, 27, 7, 0, 0),

# Seguridad Web y Navegación (id_subcategoria = 28)
(219, '¿En qué medida crees que navegas de forma segura por internet?', 0.60, 1, 1, 28, 7, 1, 0),
(220, 'Sabes cómo verificar si una página web es segura (por ejemplo, comprobando el candado en la barra de direcciones).', 0.59, 1, 1, 28, 7, 0, 0),
(221, '¿Con qué frecuencia revisas si un sitio web es seguro antes de ingresar datos personales?', 0.58, 2, 1, 28, 7, 0, 0),
(222, 'Sabes qué es el phishing o suplantación de identidad.', 0.58, 1, 1, 28, 7, 0, 0),
(223, 'Sabes qué hacer si alguien te envía un enlace sospechoso.', 0.57, 1, 1, 28, 7, 0, 0),
(224, 'Has utilizado alguna vez una aplicación o extensión de seguridad para detectar enlaces o archivos maliciosos.', 0.56, 1, 1, 28, 7, 0, 0),

# Privacidad y Datos Personales (id_subcategoria = 29)
(225, '¿En qué medida consideras que manejas correctamente tu información personal en línea?', 0.60, 1, 1, 29, 7, 1, 0),
(226, 'Has compartido alguna vez tu información personal en internet (dirección, teléfono) de forma pública.', 0.58, 1, 1, 29, 7, 0, 0),
(227, 'Conoces los riesgos de descargar contenido pirateado o de fuentes desconocidas.', 0.58, 1, 1, 29, 7, 0, 0),
(228, 'Sabes qué hacer si te hackean una cuenta.', 0.57, 1, 1, 29, 7, 0, 0),
(229, '¿Revisas los permisos que solicitan las aplicaciones antes de instalarlas en tu dispositivo?', 0.56, 2, 1, 29, 7, 0, 0),
(230, '¿Con qué frecuencia utilizas una VPN o conexión segura cuando accedes a redes Wi-Fi públicas?', 0.56, 2, 1, 29, 7, 0, 0),

# Seguridad de Dispositivos y Actualizaciones (id_subcategoria = 30)
(231, '¿En qué medida estas seguro de que tus dispositivos están bien protegidos y actualizados?', 0.60, 1, 1, 30, 7, 1, 0),
(232, '¿Con qué frecuencia actualizas tu software o aplicaciones para evitar vulnerabilidades de seguridad?', 0.59, 2, 1, 30, 7, 0, 0),
(233, 'Haces uso de aplicaciones de seguridad (antivirus, antimalware) para proteger tus dispositivos.', 0.58, 1, 1, 30, 7, 0, 0),
(234, '¿Con qué frecuencia realizas copias de seguridad de tus datos personales?', 0.57, 2, 1, 30, 7, 0, 0),
(235, 'Has instalado alguna vez una aplicación sin verificar su origen o seguridad.', 0.56, 1, 1, 30, 7, 0, 0);

#Cuestionario Ciudadano menor de 50 años con conocimiento avanzado.
INSERT INTO dim_Pregunta (id_Pregunta, preg_des, riesgo, id_tipoResp, id_dimension_TermSegu, id_subcategoria, id_tipoCuestionario, is_Opinion, is_Principal) VALUES
# Autenticación, Contraseñas y Sesiones (id_subcategoria = 31)
(236, '¿En qué medida crees que tus credenciales y métodos de autenticación están bien gestionados y seguros?', 0.60, 1, 1, 31, 8, 1, 0),
(237, 'Sabes habilitar la autenticación en dos factores (2FA).', 0.59, 1, 1, 31, 8, 0, 0),
(238, '¿Habilitas 2FA en todos los servicios donde está disponible?', 0.58, 2, 1, 31, 8, 0, 0),
(239, 'Has auditado tus contraseñas para verificar si han sido filtradas en brechas de seguridad.', 0.58, 1, 1, 31, 8, 0, 0),
(240, 'Utilizas un administrador de contraseñas para almacenar tus claves de manera segura.', 0.57, 1, 1, 31, 8, 0, 0),
(241, '¿Con qué frecuencia cambias tus contraseñas por motivos de seguridad?', 0.56, 2, 1, 31, 8, 0, 0),
(242, '¿Revisas el historial de sesiones de tus cuentas para detectar actividad inusual?', 0.56, 2, 1, 31, 8, 0, 0),
(243, 'Revocas permisos de aplicaciones conectadas a tus cuentas.', 0.56, 1, 1, 31, 8, 0, 0),

# Conectividad Segura y Configuración de Red (id_subcategoria = 32)
(244, '¿Como te sientes de protegido al usar redes públicas y al gestionar tu red doméstica?', 0.60, 1, 1, 32, 8, 1, 0),
(245, 'Sabes activar y usar una VPN para proteger tu conexión en redes públicas.', 0.59, 1, 1, 32, 8, 0, 0),
(246, '¿Con qué frecuencia utilizas una VPN al navegar por internet?', 0.58, 2, 1, 32, 8, 0, 0),
(247, 'Sabes cómo configurar seguridad avanzada en tu router Wi‑Fi (cambiar credenciales predeterminadas, activar WPA3, segmentar redes, etc..).', 0.58, 1, 1, 32, 8, 0, 0),
(248, 'Sabes evitar el rastreo de tu actividad en línea mediante bloqueadores de rastreadores.', 0.57, 1, 1, 32, 8, 0, 0),
(249, 'Reconoces URL acortadas o sospechosas antes de hacer clic en ellas.', 0.57, 1, 1, 32, 8, 0, 0),
(250, 'Sabes identificar certificados SSL/TLS en sitios web para verificar su seguridad.', 0.56, 1, 1, 32, 8, 0, 0),

# Privacidad de Datos y Rastreo (id_subcategoria = 33)
(251, '¿En qué medida estas preocupado por la privacidad de tus datos en línea?', 0.60, 1, 1, 33, 8, 1, 0),
(252, 'Has revisado y ajustado la configuración de privacidad en todas las plataformas que usas.', 0.59, 1, 1, 33, 8, 0, 0),
(253, 'Sabes qué hacer si alguien te envía un enlace sospechoso.', 0.57, 1, 1, 33, 8, 0, 0),
(254, 'Sabes qué es el phishing y cómo detectarlo.', 0.56, 1, 1, 33, 8, 0, 0),
(255, '¿Con que frecuencia recibes intentos de phishing?', 0.56, 2, 1, 33, 8, 0, 0),

# Copias de Seguridad y Resiliencia (id_subcategoria = 47)
(256, '¿En qué medida consideras que tus datos están bien respaldados y preparados ante incidencias?', 0.60, 1, 1, 47, 8, 1, 0),
(257, '¿Cómo calificarías tu nivel de preparación ante un ciberataque?', 0.59, 1, 1, 47, 8, 1, 0),
(258, 'Sabes cómo crear copias de seguridad automáticas de tu información importante.', 0.59, 1, 1, 47, 8, 0, 0),
(259, 'Cifras tu información importante.', 0.58, 1, 1, 47, 8, 0, 0),
(260, '¿Con qué frecuencia realizas copias de seguridad automáticas de tu información importante?', 0.57, 2, 1, 47, 8, 0, 0),
(261, '¿Con qué frecuencia encriptas tu información más crítica?', 0.56, 2, 1, 47, 8, 0, 0),
(262, 'Sabes cómo prevenir un ataque de ransomware.', 0.56, 1, 1, 47, 8, 0, 0);

#Cuestionario Ciudadano mayor de 50 años con conocimiento básico.
INSERT INTO dim_Pregunta (id_Pregunta, preg_des, riesgo, id_tipoResp, id_dimension_TermSegu, id_subcategoria, id_tipoCuestionario, is_Opinion, is_Principal) VALUES
# Gestión de Contraseñas (id_subcategoria = 22)
(263, '¿En qué medida consideras que tus contraseñas protegen adecuadamente tus cuentas?', 0.60, 1, 1, 22, 9, 1, 0),
(264, 'No compartes tus contraseñas con otras personas.', 0.58, 1, 1, 22, 9, 0, 0),
(265, 'Utilizas diferentes contraseñas para cada una de tus cuentas importantes.', 0.58, 1, 1, 22, 9, 0, 0),
(266, '¿Cada cuánto tiempo cambias tus contraseñas?', 0.57, 2, 1, 22, 9, 0, 0),
(267, 'Has cambiado alguna vez tu contraseña por una más segura si crees que alguien la conoce.', 0.58, 1, 1, 22, 9, 0, 0),

# Detección y Evitación de Phishing y Fraudes (id_subcategoria = 10)
(268, '¿En qué medida te sientes capaz de identificar correos o mensajes falsos?', 0.61, 1, 1, 10, 9, 1, 0),
(269, 'Sabes qué es el phishing (mensajes que intentan robar tu información).', 0.59, 1, 1, 10, 9, 0, 0),
(270, '¿Con que frecuencia recibes correos sospechosos pidiéndote dinero o información personal?', 0.58, 2, 1, 10, 9, 0, 0),
(271, 'No haces clic en enlaces desconocidos o sospechosos.', 0.57, 1, 1, 10, 9, 0, 0),
(272, 'No haces clic o ignoras mensajes o correos que dicen que has ganado premios para asegurarte de no caer en estafas.', 0.57, 1, 1, 10, 9, 0, 0),

# Seguridad de Dispositivos y Actualizaciones (id_subcategoria = 30)
(273, '¿En qué medida crees que mantienes tus dispositivos como tu ordenador o teléfono móvil actualizados y seguros?', 0.60, 1, 1, 30, 9, 1, 0),
(274, 'Has escuchado hablar de antivirus y programas de seguridad.', 0.58, 1, 1, 30, 9, 0, 0),
(275, 'Tienes instalado un antivirus en tu computadora o dispositivo.', 0.57, 1, 1, 30, 9, 0, 0),
(276, 'Actualizas tu ordenador o dispositivo móvil para protegerte.', 0.59, 1, 1, 30, 9, 0, 0),
(277, '¿Cada cuánto tiempo actualizas tu ordenador o móvil?', 0.58, 2, 1, 30, 9, 0, 0),
(278, '¿Qué tan importante crees que es actualizar tus dispositivos para la seguridad?', 0.61, 1, 1, 30, 9, 1, 0),

# Uso Seguro de Redes y Compartición de Información (id_subcategoria = 34)
(279, '¿En qué medida crees que actuas con precaución al usar redes públicas?', 0.60, 1, 1, 34, 9, 1, 0),
(280, 'Sabes lo que es una red Wi-Fi.', 0.58, 1, 1, 34, 9, 0, 0),
(281, 'Evitas conectarte a redes Wi-Fi públicas para operaciones importantes.', 0.58, 1, 1, 34, 9, 0, 0),
(282, 'No compartes información bancaria o contraseñas por teléfono o internet sin verificar quién lo pide.', 0.59, 1, 1, 34, 9, 0, 0),
(283, 'Revisas los permisos que solicitan las aplicaciones o sitios web antes de compartir información.', 0.58, 1, 1, 34, 9, 0, 0),

# Buenas Prácticas y Apoyo (id_subcategoria = 11)
(284, '¿En qué medida crees que te sentirías de confiado como para pedir ayuda si tienes problemas relacionados con las estafas o suplantaciones de identidad en internet?', 0.61, 1, 1, 11, 9, 1, 0),
(285, 'Has pedido ayuda a alguien de confianza si no estabas seguro de algo en internet.', 0.58, 1, 1, 11, 9, 0, 0),
(286, 'Cierras sesión en tu cuenta después de usar un ordenador público o compartido.', 0.59, 1, 1, 11, 9, 0, 0),
(287, '¿Has recibido llamadas sospechosas pidiéndote instalar programas o compartir información personal?', 0.57, 1, 1, 11, 9, 1, 0),
(288, 'Tienes cuidado al descargar archivos de internet o correos de desconocidos.', 0.58, 1, 1, 11, 9, 0, 0);

#Cuestionario Ciudadano mayor de 50 años con conocimiento intermedio/avanzado.
INSERT INTO dim_Pregunta (id_Pregunta, preg_des, riesgo, id_tipoResp, id_dimension_TermSegu, id_subcategoria, id_tipoCuestionario, is_Opinion, is_Principal) VALUES
# Conocimientos y Normativas (id_subcategoria = 5)
(289, '¿En qué medida crees que te sientes familiarizado/a con las buenas prácticas y normas de ciberseguridad?', 0.6, 1, 1, 5, 10, 1, 0),
(290, 'Conoces la normativa ISO 27001 o las recomendaciones de organismos internacionales en ciberseguridad.', 0.5, 1, 1, 5, 10, 0, 0),
(291, 'Has realizado alguna formación o curso en ciberseguridad en los últimos años.', 0.6, 1, 1, 5, 10, 0, 0),
(292, '¿Lees o te mantienes informado sobre las últimas amenazas de ciberseguridad?', 0.5, 2, 1, 5, 10, 0, 0),
(293, 'Sabes cómo identificar riesgos de ciberseguridad en tus dispositivos o redes.', 0.6, 1, 1, 5, 10, 0, 0),
(294, 'Tienes identificados los servicios de soporte o denuncia de incidentes de ciberseguridad en caso de emergencia.', 0.7, 1, 1, 5, 10, 0, 0),

-- Gestión de Acceso y Contraseñas (id_subcategoria = 35)
(295, '¿En qué medida consideras que tu gestión de contraseñas y autenticación es sólida?', 0.65, 1, 1, 35, 10, 1, 0),
(296, 'Utilizas contraseñas únicas y seguras en todas tus cuentas importantes.', 0.7, 1, 1, 35, 10, 0, 0),
(297, 'Has activado la autenticación multifactor (MFA) en tus cuentas más sensibles (banco, correo, redes).', 0.75, 1, 1, 35, 10, 0, 0),
(298, '¿Con qué frecuencia cambias tus contraseñas por motivos de seguridad? (Cada 6 meses/ Anualmente/ Sólo tras sospecha/Nunca)', 0.55, 2, 1, 35, 10, 0, 0),
(299, '¿Evalúas periódicamente si tus contraseñas han sido comprometidas en filtraciones de datos? (Mensual / Trimestral / Nunca)', 0.6, 2, 1, 35, 10, 0, 0),
(300, 'Sabes cómo revocar permisos de aplicaciones conectadas a tus cuentas.', 0.7, 1, 1, 35, 10, 0, 0),
(301, 'Cierras sesión y borras cualquier información sensible tuya en aplicaciones que ya no utilizas.', 0.6, 1, 1, 35, 10, 0, 0),

-- Protección de Datos y Cifrado (id_subcategoria = 36)
(302, '¿Cree que tus datos confidenciales están bien protegidos?', 0.65, 1, 1, 36, 10, 1, 0),
(303, 'Clasificas o separas tu información según su nivel de privacidad (personal, pública, confidencial).', 0.7, 1, 1, 36, 10, 0, 0),
(304, 'Utilizas cifrado para proteger archivos confidenciales o sensibles.', 0.75, 1, 1, 36, 10, 0, 0),
(305, '¿Te aseguras de que tus archivos respaldados estén almacenados en lugares seguros?', 0.5, 2, 1, 36, 10, 0, 0),
(306, 'Guardas tus copias de seguridad en un lugar diferente al de tus dispositivos principales.', 0.7, 1, 1, 36, 10, 0, 0),
(307, 'Haces copias de seguridad de tu documentos o archivos sensibles.', 0.75, 1, 1, 36, 10, 0, 0),

-- Seguridad de Red Doméstica (id_subcategoria = 37)
(308, '¿En qué medida estas seguro de que tu Wi-Fi doméstica está bien protegida?', 0.65, 1, 1, 37, 10, 1, 0),
(309, 'Tu red Wi-Fi está protegida con una contraseña compleja y segura.', 0.7, 1, 1, 37, 10, 0, 0),
(310, 'Has cambiado la contraseña predeterminada de tu router.', 0.75, 1, 1, 37, 10, 0, 0),
(311, 'Tu red Wi-Fi está configurada para evitar accesos no autorizados (segmentación, filtrado MAC).', 0.8, 1, 1, 37, 10, 0, 0),
(312, 'Monitoreas el uso o el tráfico de tu red doméstica en caso de que sospeches de una actividad inusual.', 0.7, 1, 1, 37, 10, 0, 0),
(313, 'Sabes activar y usar una VPN para proteger tu conexión en redes públicas.', 0.8, 1, 1, 37, 10, 0, 0),

-- Resiliencia, Mantenimiento y Respuesta (id_subcategoria = 48)
(314, '¿Cómo calificarías tu nivel de preparación ante un ciberataque?', 0.75, 1, 1, 48, 10, 1, 0),
(315, 'Tienes instalado un software antivirus o antimalware en todos tus dispositivos.', 0.8, 1, 1, 48, 10, 0, 0),
(316, 'Mantienes actualizado tu software antivirus/antimalware.', 0.8, 1, 1, 48, 10, 0, 0),
(317, 'Evitas descargar archivos o programas de fuentes desconocidas.', 0.7, 1, 1, 48, 10, 0, 0),
(318, '¿Con qué frecuencia haces un escaneo de tu dispositivo utilizando un antivirus para detectar posibles virus o malware?', 0.6, 2, 1, 48, 10, 0, 0),
(319, 'Sabes cómo actuar en caso de sufrir un ataque de phishing o pérdida de datos.', 0.75, 1, 1, 48, 10, 0, 0);

INSERT INTO dim_desResp (id_desResp, id_tipoResp, columna, valor, id_Pregunta) VALUES
(1, 1, 1, 'Totalmente', 1),
(2, 1, 2, 'Bastante', 1),
(3, 1, 3, 'Parcialmente', 1),
(4, 1, 4, 'Poco', 1),
(5, 1, 5, 'Nada', 1),

(6, 2, 1, 'Anualmente', 15),  -- Se imparten formaciones en ciberseguridad
(7, 2, 2, 'Cada 2 años', 15),
(8, 2, 3, 'Sólo tras cambios normativos o incidentes críticos', 15),

(9, 2, 1, 'Cada 6 meses', 16),  -- Se actualizan los contenidos de formación
(10, 2, 2, 'Anualmente', 16),
(11, 2, 3, 'Solo tras un incidente', 16),
(12, 2, 4, 'No se actualizan', 16),

(13, 2, 1, 'Sí, tras cada curso', 19),  -- Se miden y se revisan las métricas
(14, 2, 2, 'Sí, anualmente', 19),
(15, 2, 3, 'No se miden', 19),

(16, 2, 1, 'Cada 6 meses', 21),  -- Se revisan las evaluaciones de deguridad
(17, 2, 2, 'Anualmente', 21),
(18, 2, 3, 'Cada 2 años', 21),
(19, 2, 4, 'No se revisan', 21),

(20, 2, 1, 'Trimestralmente', 27),  -- Se realizan auditorías de seguridad
(21, 2, 2, 'Anualmente', 27),
(22, 2, 3, 'Cada 2 o 3 años', 27),

(23, 2, 1, 'Anualmente', 33),  -- Se revisan y actualizan las políticas de seguridad
(24, 2, 2, 'Cada 3 años', 33),
(25, 2, 3, 'No se Imparten', 33),

(26, 2, 1, 'Anualmente', 34),  -- Se revisan pruebas de restauracion de datos
(27, 2, 2, 'Semestralmente', 34),
(28, 2, 3, 'Nunca', 34),

(29, 2, 1, 'Tras cada cambio', 35),  -- Se actualiza el BCP
(30, 2, 2, 'Anualmente', 35),
(31, 2, 3, 'Nunca', 35),

(32, 2, 1, 'Inmediatamente', 41),  -- Junta directiva informada de incidentes
(33, 2, 2, 'Menos de 24 h', 41),
(34, 2, 3, 'Más de 24 h', 41),

(35, 2, 1, 'Anualmente', 43),  -- Ciber-ejercicios para comprobar planes
(36, 2, 2, 'Cada 3 años', 43),
(37, 2, 3, 'Cada muchos años', 43),

(38, 2, 1, 'Trimestralmente', 44),  -- Pruebas de penetración dirigidas
(39, 2, 2, 'Semestralmente', 44),
(40, 2, 3, 'Anualmente', 44),
(41, 2, 4, 'No se realizan', 44),

(42, 2, 1, 'Trimestralmente', 45),  -- Simulaciones de phishing
(43, 2, 2, 'Semestralmente', 45),
(44, 2, 3, 'Anualmente', 45),
(45, 2, 4, 'No se realizan', 45),

-- Gestión de activos y clasificación
(46, 2, 1, 'Mensualmente', 63),  -- ¿Con qué frecuencia se actualiza el inventario de activos?
(47, 2, 2, 'Trimestralmente', 63),
(48, 2, 3, 'Anualmente', 63),
(49, 2, 4, 'No se actualiza', 63),

-- Cifrado y protección de datos
(50, 2, 1, 'Solo tras un cambio significativo', 71),  -- ¿Con qué frecuencia se revisan los mecanismos de cifrado?
(51, 2, 2, 'Cada 6 meses', 71),
(52, 2, 3, 'Anualmente', 71),
(53, 2, 4, 'No se renuevan', 71),

-- Control de acceso
(54, 2, 1, 'Trimestralmente', 74),  -- ¿Con qué frecuencia se revisan y actualizan los permisos de acceso?
(55, 2, 2, 'Semestralmente', 74),
(56, 2, 3, 'Anualmente', 74),
(57, 2, 4, 'Cuando se requiere', 74),

-- Monitorización y detección
(58, 2, 1, 'Mensualmente', 78),  -- ¿Con qué frecuencia se ajustan o refinan las reglas de alerta de monitoreo?
(59, 2, 2, 'Trimestralmente', 78),
(60, 2, 3, 'Tras un incidente', 78),

-- Desarrollo seguro
(61, 2, 1, 'Mensualmente', 84),  -- ¿Con qué frecuencia se actualizan las dependencias y bibliotecas de software?
(62, 2, 2, 'Trimestralmente', 84),
(63, 2, 3, 'Solo tras un lanzamiento', 84),

-- Mitigación de amenazas
(64, 2, 1, 'Semestralmente', 88),  -- ¿Con qué frecuencia se revisa y actualiza el catálogo de amenazas?
(65, 2, 2, 'Anualmente', 88),
(66, 2, 3, 'Solo tras un incidente', 88),

(67, 2, 1, 'Anualmente', 89),  -- ¿Se realizan ejercicios de simulación de ataques?
(68, 2, 2, 'Solo tras cambios críticos', 89),
(69, 2, 3, 'No se realizan', 89),

-- Respuesta a incidentes
(70, 2, 1, 'Anualmente', 92),  -- ¿Cada cuánto se evalúa la efectividad del plan de respuesta a incidentes?
(71, 2, 2, 'Después de un incidente/simulacro importante', 92),
(72, 2, 3, 'No se evalúan', 92),

-- Continuidad de negocio y recuperación
(73, 2, 1, 'Anualmente', 96),  -- ¿Cada cuánto se revisan las políticas de seguridad en la empresa?
(74, 2, 2, 'Cada 3 años', 96),
(75, 2, 3, 'No se revisan', 96),

(76, 2, 1, 'Anualmente', 97),  -- ¿Con qué frecuencia se actualizan las estrategias de seguridad en base a nuevas amenazas?
(77, 2, 2, 'Cada 3 años', 97),
(78, 2, 3, 'No se actualizan', 97),

(79, 2, 1, 'Anualmente', 98),  -- ¿Con que frecuencia se prueban los procedimientos de restauración de datos con datos reales?
(80, 2, 2, 'Cada dos años', 98),
(81, 2, 3, 'No se prueban', 98),

-- Seguridad de la infraestructura
(82, 2, 1, 'Mensual', 102),  -- ¿Con qué periodicidad se realizan escaneos de vulnerabilidades y pentests?
(83, 2, 2, 'Trimestral', 102),
(84, 2, 3, 'Anualmente', 102),
(85, 2, 4, 'No se hacen', 102),

-- Preparación frente a ciberataques
(86, 2, 1, 'Anualmente', 106),  -- ¿Con que frecuencia se forma a los empleados en ciberseguridad?
(87, 2, 2, 'Cada 2 años', 106),
(88, 2, 3, 'Por cada incidente', 106),

-- Frecuencia: Accesos a sistemas críticos (id_Pregunta = 119)
(89, 2, 1, 'Mensualmente', 119),
(90, 2, 2, 'Trimestralmente', 119),
(91, 2, 3, 'Anualmente', 119),
(92, 2, 4, 'Nunca', 119),

-- Frecuencia: Pruebas de penetración (id_Pregunta = 129)
(93, 2, 1, 'Semestralmente', 129),
(94, 2, 2, 'Anualmente', 129),
(95, 2, 3, 'Nunca', 129),

-- Frecuencia: Análisis de logs (id_Pregunta = 132)
(96, 2, 1, 'Diario', 132),
(97, 2, 2, 'Semanal', 132),
(98, 2, 3, 'Después de un incidente', 132),
(99, 2, 4, 'No hay logs', 132),

-- Frecuencia: Revisión de alertas (id_Pregunta = 133)
(100, 2, 1, 'En tiempo real', 133),
(101, 2, 2, 'Diario', 133),
(102, 2, 3, 'Semanal', 133),

-- Frecuencia: Grabaciones de CCTV (id_Pregunta = 134)
(103, 2, 1, 'Semanalmente', 134),
(104, 2, 2, 'Mensualmente', 134),
(105, 2, 3, 'Solo ante sospecha de un incidente', 134),

-- Prevención de Inyección y Validación de Entradas
(106, 2, 1, 'Trimestralmente', 144),
(107, 2, 2, 'Semestralmente', 144),
(108, 2, 3, 'Sólo después de cambios en el código', 144),
(109, 2, 4, 'Nunca', 144),

-- Autenticación y Gestión de Sesiones
(110, 2, 1, 'Cada 3 meses', 149),
(111, 2, 2, 'Semestralmente', 149),
(112, 2, 3, 'Al caducar el certificado', 149),

-- Control de Acceso y Privilegios
(113, 2, 1, 'Mensualmente', 154),
(114, 2, 2, 'Trimestralmente', 154),
(115, 2, 3, 'Anualmente', 154),
(116, 2, 4, 'No se hacen', 154),

-- Configuración Segura del Servidor y Software
(117, 2, 1, 'Mensualmente', 159),
(118, 2, 2, 'Trimestralmente', 159),
(119, 2, 3, 'Solo ante cambios importantes', 159),
(120, 2, 4, 'No se hace', 159),

-- Ciclo de Vida de Desarrollo y Gestión de Vulnerabilidades
(121, 2, 1, 'Diariamente', 164),
(122, 2, 2, 'Semanalmente', 164),
(123, 2, 3, 'Después de un incidente', 164),
(124, 2, 4, 'No se hace', 164),

-- Frecuencia: Formación en ciberseguridad (id_Pregunta = 171)
(125, 2, 1, 'Cada 6 meses', 171),
(126, 2, 2, 'Anualmente', 171),
(127, 2, 3, 'Cada dos años o más', 171),

-- Frecuencia: Actualización de contraseñas (id_Pregunta = 176)
(128, 2, 1, 'Trimestralmente', 176),
(129, 2, 2, 'Anualmente', 176),
(130, 2, 3, 'Solo cuando es obligatorio', 176),
(131, 2, 4, 'No se actualizan', 176),

-- Frecuencia: Formación en seguridad en internet (id_Pregunta = 192)
(132, 2, 1, 'Cada 6 meses', 192),
(133, 2, 2, 'Anualmente', 192),
(134, 2, 3, 'Nunca', 192),

-- Frecuencia: Cambio de contraseñas personales (id_Pregunta = 197)
(135, 2, 1, 'Cada 6 meses', 197),
(136, 2, 2, 'Anualmente', 197),
(137, 2, 3, 'Solo cuando es obligatorio', 197),
(138, 2, 4, 'Nunca', 197),

-- Frecuencia: Correos sospechosos o de phishing (id_Pregunta = 205)
(139, 2, 1, 'Diariamente', 205),
(140, 2, 2, 'Semanalmente', 205),
(141, 2, 3, 'Rara vez', 205),
(142, 2, 4, 'Nunca', 205),

-- Frecuencia: Análisis de virus o malware (id_Pregunta = 209)
(143, 2, 1, 'Mensualmente', 209),
(144, 2, 2, 'Trimestralmente', 209),
(145, 2, 3, 'Sólo después de sospecha de infección', 209),
(146, 2, 4, 'Nunca', 209),

-- Frecuencia: Cambio de contraseñas por seguridad (id_Pregunta = 214)
(147, 2, 1, 'Trimestralmente', 214),
(148, 2, 2, 'Cada 6 meses', 214),
(149, 2, 3, 'Sólo cuando sospecho un riesgo', 214),
(150, 2, 4, 'Nunca', 214),

-- Frecuencia: Revisión de seguridad en sitios web antes de ingresar datos personales (id_Pregunta = 221)
(151, 2, 1, 'Siempre', 221),
(152, 2, 2, 'A veces', 221),
(153, 2, 3, 'Nunca', 221),

-- Frecuencia: Revisión de permisos de aplicaciones antes de instalarlas (id_Pregunta = 229)
(154, 2, 1, 'Cada vez que lo piden', 229),
(155, 2, 2, 'A veces', 229),
(156, 2, 3, 'Nunca', 229),

-- Frecuencia: Uso de VPN en redes Wi-Fi públicas (id_Pregunta = 230)
(157, 2, 1, 'Siempre', 230),
(158, 2, 2, 'A veces', 230),
(159, 2, 3, 'Nunca', 230),

-- Frecuencia: Actualización de software y apps (id_Pregunta = 232)
(160, 2, 1, 'Mensualmente', 232),
(161, 2, 2, 'Trimestralmente', 232),
(162, 2, 3, 'Sólo tras recibir alertas', 232),
(163, 2, 4, 'Nunca', 232),

-- Frecuencia: Copias de seguridad de datos personales (id_Pregunta = 234)
(164, 2, 1, 'Cada 4 meses', 234),
(165, 2, 2, 'Rara vez', 234),
(166, 2, 3, 'Nunca', 234),

-- Frecuencia: ¿Cada cuánto tiempo cambias tus contraseñas? (id_Pregunta = 266)
(167, 2, 1, 'Cada 6 meses', 266),
(168, 2, 2, 'Anualmente', 266),
(169, 2, 3, 'Cuando es obligatorio', 266),
(170, 2, 4, 'Nunca', 266),

-- Frecuencia: ¿Con que frecuencia recibes correos sospechosos pidiéndote dinero o información personal? (id_Pregunta = 270)
(171, 2, 1, 'Con frecuencia', 270),
(172, 2, 2, 'Rara vez', 270),
(173, 2, 3, 'Nunca', 270),

-- Frecuencia: ¿Cada cuánto tiempo actualizas tu ordenador o móvil? (id_Pregunta = 277)
(174, 2, 1, 'Trimestralmente', 277),
(175, 2, 2, 'Al recibir un aviso', 277),
(176, 2, 3, 'Nunca', 277),

-- Frecuencia: ¿Lees o te mantienes informado sobre las últimas amenazas de ciberseguridad? (id_Pregunta = 292)
(177, 2, 1, 'Mensualmente', 292),
(178, 2, 2, 'Trimestralmente', 292),
(179, 2, 3, 'Nunca', 292),

-- Frecuencia: ¿Con qué frecuencia cambias tus contraseñas por motivos de seguridad? (id_Pregunta = 298)
(180, 2, 1, 'Cada 6 meses', 298),
(181, 2, 2, 'Anualmente', 298),
(182, 2, 3, 'Sólo tras sospecha', 298),
(183, 2, 4, 'Nunca', 298),

-- Frecuencia: ¿Evalúas periódicamente si tus contraseñas han sido comprometidas en filtraciones de datos? (id_Pregunta = 299)
(184, 2, 1, 'Mensual', 299),
(185, 2, 2, 'Trimestral', 299),
(186, 2, 3, 'Nunca', 299),

-- Frecuencia: ¿Te aseguras de que tus archivos respaldados estén almacenados en lugares seguros? (id_Pregunta = 305)
(187, 2, 1, 'De vez en cuando', 305),
(188, 2, 2, 'Rara vez', 305),
(189, 2, 3, 'Sólo tras incidentes', 305),
(190, 2, 4, 'Nunca', 305),

-- Frecuencia: ¿Con qué frecuencia haces un escaneo de tu dispositivo utilizando un antivirus para detectar posibles virus o malware? (id_Pregunta = 318)
(191, 2, 1, 'De forma regular', 318),
(192, 2, 2, 'Rara vez', 318),
(193, 2, 3, 'Después de un incidente', 318),
(194, 2, 4, 'Nunca', 318);

INSERT INTO dim_desResp (id_desResp, id_tipoResp, columna, valor, id_Pregunta) VALUES
(195, 3, 1, 'Si', 2),
(196, 3, 2, 'No', 2);