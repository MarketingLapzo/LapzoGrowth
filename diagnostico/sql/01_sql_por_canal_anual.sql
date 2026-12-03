-- Leads, SQL y gasto por canal y año, enero–noviembre (mismo periodo en cada año).
-- Cohorte por fecha de entrada como lead (hora CDMX). Fuente: vista mensual de canales.
-- Nota: LinkedIn 2024 (2,245 leads, 25 SQL) se excluye de las comparaciones del diagnóstico
-- porque eran formularios de lead-gen de baja calidad.
SELECT
  EXTRACT(YEAR FROM month) AS anio,
  channel                  AS canal,
  ROUND(SUM(spend_mxn))    AS gasto_mxn,
  SUM(leads)               AS leads,
  SUM(sqls)                AS sqls
FROM `marketing-digital-499918.marketing_digital.v_channel_performance_monthly`
WHERE EXTRACT(MONTH FROM month) <= 11
GROUP BY 1, 2
HAVING leads > 20 OR gasto_mxn > 0
ORDER BY canal, anio;
