-- Clics orgánicos de Google por tema y línea de producto, ago–nov 2025 contra ago–nov 2026 (Search Console).
-- Responde: ¿Lapzo aparece en las búsquedas de compra de lo que vende (LMS / capacitación) o sólo en informativas?
-- Sólo consultas que Search Console reporta (las anónimas no traen texto). Search Console empieza el 2025-08-02.
-- Resultado (corte 2026-12-07):
--   tema                              clics 25  clics 26   impresiones 25  impresiones 26
--   Marca («lapzo»)                      5,375     4,286          256,533          64,965
--   LMS / capacitación (compra)              2         1           33,253           7,460
--   Desempeño y clima                    3,322       895          236,524          84,595
--   Competencias y DNC                   1,103       434          136,120          57,098
--   Reclutamiento                            2         1              920           9,529
--   OKR                                    718       229          116,221          41,639
--   DC3 / STPS                           1,619       727          138,927         207,943
--   Plantillas / ejemplos                4,176     1,234          315,442         140,161
--   Otras                                7,472     3,950        1,124,724         643,600
-- Lectura: en búsquedas de compra de LMS y capacitación, Lapzo tiene 1–2 clics en cuatro meses;
-- el tráfico orgánico que se perdió era informativo (desempeño, plantillas, OKR).
WITH q AS (
  SELECT * FROM `marketing-digital-499918.searchconsole.gsc_page_query_daily`
  WHERE date BETWEEN '2025-08-02' AND '2025-11-30' OR date BETWEEN '2026-08-02' AND '2026-11-30'),
t AS (
  SELECT EXTRACT(YEAR FROM date) AS y, clicks, impressions,
    CASE WHEN REGEXP_CONTAINS(LOWER(query), r'lapzo') THEN '0 Marca'
         WHEN REGEXP_CONTAINS(LOWER(query), r'\blms\b|plataforma.*(capacita|aprendiz|e-?learning)|capacitaci[oó]n (empresarial|de personal|corporativa)|software.*capacita') THEN '1 LMS / capacitación (compra)'
         WHEN REGEXP_CONTAINS(LOWER(query), r'desempe[nñ]o|clima|360|nom.?035') THEN '2 Desempeño y clima'
         WHEN REGEXP_CONTAINS(LOWER(query), r'competencia|dnc|detecci[oó]n de necesidades|plan de (capacitaci|desarrollo)') THEN '3 Competencias y DNC'
         WHEN REGEXP_CONTAINS(LOWER(query), r'\bats\b|reclut|selecci[oó]n de personal|vacante') THEN '4 Reclutamiento'
         WHEN REGEXP_CONTAINS(LOWER(query), r'\bokr|objetivos') THEN '5 OKR'
         WHEN REGEXP_CONTAINS(LOWER(query), r'dc-?3|stps|constancia') THEN '6 DC3 / STPS'
         WHEN REGEXP_CONTAINS(LOWER(query), r'plantilla|ejemplo|formato|pdf|word|excel') THEN '7 Plantillas / ejemplos'
         ELSE '8 Otras' END AS tema
  FROM q)
SELECT tema, SUM(IF(y = 2025, clicks, 0)) AS clics_25, SUM(IF(y = 2026, clicks, 0)) AS clics_26,
  SUM(IF(y = 2025, impressions, 0)) AS imp_25, SUM(IF(y = 2026, impressions, 0)) AS imp_26
FROM t GROUP BY 1 ORDER BY 1;
