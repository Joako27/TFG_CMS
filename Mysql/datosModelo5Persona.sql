SET @i := 0;

INSERT INTO dim_Persona (
  id_persona,
  id_sexo,
  edad,
  id_nivelConocimiento,
  id_rol,
  id_Ubicacion,
  id_institucion,
  riesgo
)
SELECT 
  @i := @i + 1 AS id_persona,
  FLOOR(1 + RAND() * 2) AS id_sexo,
  FLOOR(18 + RAND() * (65 - 18 + 1)) AS edad,
  CASE 
    WHEN rol_random = 1 THEN FLOOR(2 + RAND() * 3)
    ELSE 1
  END AS id_nivelConocimiento,
  rol_random AS id_rol,
  FLOOR(1 + RAND() * 10) AS id_Ubicacion,
  CASE 
    WHEN rol_random = 1 THEN 1
    ELSE FLOOR(2 + RAND() * 9)
  END AS id_institucion,
  ROUND(RAND(), 2) AS riesgo
FROM (
  SELECT FLOOR(1 + RAND() * 6) AS rol_random
  FROM (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10) t1,
       (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10) t2,
       (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10) t3
  LIMIT 1000
) AS gen;