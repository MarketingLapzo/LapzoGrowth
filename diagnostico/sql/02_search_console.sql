-- Search Console (https://www.lapzo.com/). Los datos empiezan el 2025-08-02.

-- A) Mismo periodo año contra año: 2 de agosto a 30 de noviembre.
SELECT
  EXTRACT(YEAR FROM date) AS anio,
  SUM(clicks)       AS clics,
  SUM(impressions)  AS impresiones,
  ROUND(SAFE_DIVIDE(SUM(clicks), SUM(impressions)), 4) AS ctr,
  ROUND(SAFE_DIVIDE(SUM(position * impressions), SUM(impressions)), 1) AS posicion
FROM `marketing-digital-499918.searchconsole.gsc_site_daily`
WHERE FORMAT_DATE('%m-%d', date) BETWEEN '08-02' AND '11-30'
GROUP BY 1
ORDER BY 1;

-- B) Serie mensual.
SELECT
  FORMAT_DATE('%Y-%m', DATE_TRUNC(date, MONTH)) AS mes,
  SUM(impressions) AS impresiones,
  SUM(clicks)      AS clics
FROM `marketing-digital-499918.searchconsole.gsc_site_daily`
GROUP BY 1
ORDER BY 1;

-- C) Marca vs no marca y blog vs resto del sitio (nov-2025, mar-2026, nov-2026).
-- gsc_page_query_daily omite las consultas anonimizadas, por eso suma menos que gsc_site_daily.
SELECT
  FORMAT_DATE('%Y-%m', DATE_TRUNC(date, MONTH)) AS mes,
  IF(REGEXP_CONTAINS(LOWER(query), r'lapzo'), 'marca', 'no marca') AS tipo,
  IF(REGEXP_CONTAINS(page, r'/blog'), 'blog', 'sitio') AS seccion,
  SUM(clicks) AS clics,
  SUM(impressions) AS impresiones,
  COUNT(DISTINCT page) AS paginas,
  ROUND(SAFE_DIVIDE(SUM(position * impressions), SUM(impressions)), 1) AS posicion
FROM `marketing-digital-499918.searchconsole.gsc_page_query_daily`
WHERE DATE_TRUNC(date, MONTH) IN ('2025-11-01', '2026-03-01', '2026-11-01')
GROUP BY 1, 2, 3
ORDER BY 2, 3, 1;
