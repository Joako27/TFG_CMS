-- Parámetro: proporción mínima de vacíos
SET @p_empty := 0.20;

-- Empezar a generar claves continuando desde el máximo existente
SET @idRespuesta := (SELECT COALESCE(MAX(id_Respuesta), 0) FROM respuesta);

INSERT INTO respuesta (id_Respuesta, id_Pregunta, id_Persona, id_fecha, valorResp, is_empty)
SELECT
  (@idRespuesta := @idRespuesta + 1)                      AS id_Respuesta,
  t.id_Pregunta,
  t.id_Persona,
  t.id_fecha,
  -- valorResp forzado a 0 si toca vacío; en caso contrario coge el valor de la respuesta adecuado
  CASE
    WHEN t.is_empty = 1 THEN 0
    WHEN t.id_tipoResp = 2 THEN (
      SELECT ddr.columna
      FROM dim_desResp ddr
      WHERE ddr.id_Pregunta = t.id_Pregunta
        AND ddr.id_tipoResp = 2
        AND ddr.columna <> 0               -- evita coger el 0 cuando NO es vacío
      ORDER BY RAND()
      LIMIT 1
    )
    WHEN t.id_tipoResp = 1 THEN FLOOR(1 + RAND() * 5)     -- Likert 1–5
    WHEN t.is_Principal = 1 THEN FLOOR(1 + RAND() * 2)    -- Binario 1–2
    ELSE NULL
  END                                                    AS valorResp,
  t.is_empty
FROM (
  SELECT
    p.id_Pregunta,
    per.id_persona                                     AS id_Persona,
    (SELECT id_fecha FROM dim_Fecha ORDER BY RAND() LIMIT 1) AS id_fecha,
    p.id_tipoResp,
    p.is_Principal,
    -- Marcamos como vacío a las primeras CEIL(p_empty * total) filas tras un shuffle
    CASE
      WHEN ROW_NUMBER() OVER (ORDER BY RAND()) <= CEIL(@p_empty * COUNT(*) OVER ())
      THEN 1 ELSE 0
    END                                                AS is_empty
  FROM dim_Persona per
  JOIN (
    SELECT 
      id_persona,
      CASE 
        WHEN id_rol = 2 THEN 1
        WHEN id_rol = 3 THEN 2
        WHEN id_rol = 4 THEN 3
        WHEN id_rol = 5 THEN 4
        WHEN id_rol = 6 THEN 5

        WHEN id_rol = 1 AND id_nivelConocimiento = 2 AND edad <= 50 THEN 6
        WHEN id_rol = 1 AND id_nivelConocimiento = 2 AND edad >  50 THEN 9

        WHEN id_rol = 1 AND id_nivelConocimiento = 3 AND edad <= 50 THEN 7
        WHEN id_rol = 1 AND id_nivelConocimiento = 3 AND edad >  50 THEN 10

        WHEN id_rol = 1 AND id_nivelConocimiento = 4 AND edad <= 50 THEN 8
        WHEN id_rol = 1 AND id_nivelConocimiento = 4 AND edad >  50 THEN 10
        ELSE NULL
      END AS tipoCuest
    FROM dim_Persona
    WHERE id_rol != 1 OR id_nivelConocimiento IN (2,3,4)
  ) asignacion
    ON per.id_persona = asignacion.id_persona
  JOIN dim_Pregunta p
    ON p.id_tipoCuestionario = asignacion.tipoCuest
  JOIN dim_tipoResp tr
    ON p.id_tipoResp = tr.id_tipoResp
  WHERE asignacion.tipoCuest IS NOT NULL
) AS t;