-- SQL no pagados de cohortes enero–septiembre, 2025 contra 2026: ¿en qué etapa están hoy?
-- Responde si la caída en la tasa de SQL a ganado (10.7% → 4.9%) es por negocios perdidos,
-- descalificados o todavía abiertos. Agregado por etapa, sin nombres de cuentas.
WITH won AS (
  SELECT DISTINCT h.deal_id
  FROM `marketing-digital-499918.hubspot.hs_deal_stage_history_raw` h
  JOIN `marketing-digital-499918.hubspot.hs_stages_raw` s ON s.stage_id = h.stage_id
  WHERE s.is_closed_won
)
SELECT
  EXTRACT(YEAR FROM d.new_lead_date_cdmx) AS anio,
  IF(w.deal_id IS NOT NULL, 'ganado', IFNULL(st.label, '(sin etapa)')) AS etapa_actual,
  COUNT(DISTINCT d.deal_id) AS sqls
FROM `marketing-digital-499918.hubspot.v_deal_channel` d
LEFT JOIN won w ON w.deal_id = d.deal_id
LEFT JOIN `marketing-digital-499918.hubspot.hs_stages_raw` st ON st.stage_id = d.dealstage
WHERE d.date_entered_sql IS NOT NULL
  AND EXTRACT(MONTH FROM d.new_lead_date_cdmx) <= 9
  AND EXTRACT(YEAR FROM d.new_lead_date_cdmx) IN (2025, 2026)
  AND NOT (d.deal_source_channel IN ('Google Ads', 'Microsoft Ads')
           OR IFNULL(d.hs_analytics_source, '') = 'PAID_SOCIAL')
GROUP BY 1, 2
ORDER BY 2, 1;
