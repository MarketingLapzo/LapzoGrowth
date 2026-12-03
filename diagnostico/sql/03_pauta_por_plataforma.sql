-- Gasto, clics, impresiones y conversiones de plataforma por año, enero–noviembre.
-- El ETL de pauta empieza en enero de 2025: no hay gasto de 2024 en BigQuery.
SELECT
  EXTRACT(YEAR FROM date) AS anio,
  platform_ads            AS plataforma,
  ROUND(SUM(spend))       AS gasto_mxn,
  SUM(clicks)             AS clics,
  SUM(impressions)        AS impresiones,
  ROUND(SUM(conversions)) AS conversiones_plataforma,
  ROUND(SAFE_DIVIDE(SUM(spend), SUM(clicks)), 1) AS cpc_mxn
FROM `marketing-digital-499918.ads_spend.ads_spend_by_ad`
WHERE currency = 'MXN' AND EXTRACT(MONTH FROM date) <= 11
GROUP BY 1, 2
ORDER BY 2, 1;
