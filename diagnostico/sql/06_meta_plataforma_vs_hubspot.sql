-- ¿La caída de leads de Meta es de conversión o de seguimiento?
-- Compara, por trimestre, los leads que reporta Meta (meta_adset_daily.leads) contra los que
-- llegan a HubSpot como social pagado (sin LinkedIn), y la tasa de lead por clic al enlace.
-- Si la proporción HubSpot / Meta cambia mucho, hay un problema de registro o de calidad del lead
-- antes de llegar al CRM, no sólo de creatividad.
WITH m AS (
  SELECT DATE_TRUNC(date, QUARTER) q, SUM(link_clicks) link_clicks, SUM(leads) leads_meta
  FROM `marketing-digital-499918.ads_spend.meta_adset_daily`
  GROUP BY 1
),
h AS (
  SELECT DATE_TRUNC(new_lead_date_cdmx, QUARTER) q, COUNT(DISTINCT deal_id) leads_hs
  FROM `marketing-digital-499918.hubspot.v_deal_channel`
  WHERE hs_analytics_source = 'PAID_SOCIAL'
    AND LOWER(IFNULL(hs_analytics_source_data_1, '')) NOT LIKE '%linkedin%'
  GROUP BY 1
)
SELECT FORMAT_DATE('%Y-Q%Q', q) AS trimestre, link_clicks, leads_meta, leads_hs,
  ROUND(100 * SAFE_DIVIDE(leads_meta, link_clicks), 2) AS pct_lead_por_clic_meta,
  ROUND(100 * SAFE_DIVIDE(leads_hs, leads_meta), 0)    AS pct_hubspot_vs_meta
FROM m LEFT JOIN h USING (q)
WHERE q >= '2025-01-01'
ORDER BY q;

-- Objetivo de optimización de los conjuntos de anuncios por trimestre.
SELECT FORMAT_DATE('%Y-Q%Q', DATE_TRUNC(d.date, QUARTER)) AS trimestre,
  IFNULL(a.optimization_goal, '(sin dim)') AS objetivo,
  ROUND(SUM(d.spend)) AS gasto, SUM(d.link_clicks) AS link_clicks, SUM(d.leads) AS leads_meta,
  COUNT(DISTINCT d.campaign_id) AS campanas
FROM `marketing-digital-499918.ads_spend.meta_adset_daily` d
LEFT JOIN `marketing-digital-499918.ads_spend.meta_adset_dim` a USING (adset_id)
WHERE d.date >= '2025-01-01'
GROUP BY 1, 2
HAVING gasto > 0
ORDER BY 1, 2;
