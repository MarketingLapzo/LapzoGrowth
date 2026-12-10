-- ¿La caída orgánica es de indexación (las URLs desaparecen) o de posición (las mismas URLs bajan)?
-- Compara las páginas con impresiones en marzo y en noviembre de 2026, por sección.
-- gsc_page_query_daily omite las consultas anonimizadas, por eso suma menos que gsc_site_daily.
WITH p AS (
  SELECT page, DATE_TRUNC(date, MONTH) m, SUM(impressions) imp, SUM(clicks) clk,
    SAFE_DIVIDE(SUM(position * impressions), SUM(impressions)) pos
  FROM `marketing-digital-499918.searchconsole.gsc_page_query_daily`
  WHERE DATE_TRUNC(date, MONTH) IN ('2026-03-01', '2026-11-01')
  GROUP BY 1, 2
),
w AS (
  SELECT page,
    MAX(IF(m = '2026-03-01', imp, NULL)) imp_mar, MAX(IF(m = '2026-11-01', imp, NULL)) imp_nov,
    MAX(IF(m = '2026-03-01', clk, NULL)) clk_mar, MAX(IF(m = '2026-11-01', clk, NULL)) clk_nov,
    MAX(IF(m = '2026-03-01', pos, NULL)) pos_mar, MAX(IF(m = '2026-11-01', pos, NULL)) pos_nov
  FROM p GROUP BY 1
)
SELECT IF(REGEXP_CONTAINS(page, r'/blog'), 'blog', 'sitio') AS seccion,
  CASE WHEN imp_mar IS NOT NULL AND imp_nov IS NULL THEN '1 sólo en marzo (desapareció)'
       WHEN imp_mar IS NULL THEN '3 nueva en noviembre'
       ELSE '2 en ambos meses' END AS grupo,
  COUNT(*) AS paginas,
  SUM(IFNULL(imp_mar, 0)) AS imp_mar, SUM(IFNULL(imp_nov, 0)) AS imp_nov,
  SUM(IFNULL(clk_mar, 0)) AS clk_mar, SUM(IFNULL(clk_nov, 0)) AS clk_nov,
  ROUND(SAFE_DIVIDE(SUM(pos_mar * imp_mar), SUM(imp_mar)), 1) AS pos_mar,
  ROUND(SAFE_DIVIDE(SUM(pos_nov * imp_nov), SUM(imp_nov)), 1) AS pos_nov
FROM w
GROUP BY 1, 2
ORDER BY 1, 2;
