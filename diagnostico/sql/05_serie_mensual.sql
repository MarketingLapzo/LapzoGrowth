-- Serie mensual: SQL pagados y no pagados, gasto de pauta e impresiones/clics orgánicos.
-- Es la base de las gráficas del diagnóstico.
WITH f AS (
  SELECT
    DATE_TRUNC(d.new_lead_date_cdmx, MONTH) AS m,
    COUNT(DISTINCT IF((d.deal_source_channel IN ('Google Ads', 'Microsoft Ads')
                       OR d.hs_analytics_source = 'PAID_SOCIAL')
                      AND d.date_entered_sql IS NOT NULL, d.deal_id, NULL)) AS sql_pagado,
    COUNT(DISTINCT IF(NOT (d.deal_source_channel IN ('Google Ads', 'Microsoft Ads')
                           OR IFNULL(d.hs_analytics_source, '') = 'PAID_SOCIAL')
                      AND d.date_entered_sql IS NOT NULL, d.deal_id, NULL)) AS sql_no_pagado
  FROM `marketing-digital-499918.hubspot.v_deal_channel` d
  WHERE d.new_lead_date_cdmx BETWEEN '2024-01-01' AND '2026-11-30'
    AND NOT (d.hs_analytics_source = 'PAID_SOCIAL'
             AND LOWER(IFNULL(d.hs_analytics_source_data_1, '')) LIKE '%linkedin%')
  GROUP BY 1
),
s AS (
  SELECT DATE_TRUNC(date, MONTH) AS m, ROUND(SUM(spend)) AS gasto_mxn
  FROM `marketing-digital-499918.ads_spend.ads_spend_daily`
  WHERE currency = 'MXN'
  GROUP BY 1
),
g AS (
  SELECT DATE_TRUNC(date, MONTH) AS m, SUM(impressions) AS impresiones_org, SUM(clicks) AS clics_org
  FROM `marketing-digital-499918.searchconsole.gsc_site_daily`
  GROUP BY 1
)
SELECT FORMAT_DATE('%Y-%m', f.m) AS mes, f.sql_pagado, f.sql_no_pagado,
       s.gasto_mxn, g.impresiones_org, g.clics_org
FROM f
LEFT JOIN s USING (m)
LEFT JOIN g USING (m)
ORDER BY 1;
