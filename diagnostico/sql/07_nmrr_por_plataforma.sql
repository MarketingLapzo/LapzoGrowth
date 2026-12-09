-- Ganados y NMRR por plataforma de pauta y canal, por cohorte de lead (enero–septiembre).
-- Responde: ¿qué plataforma recupera su gasto? Meses para recuperar = gasto ene–sep ÷ NMRR ganado.
-- Mismas reglas que 04: ganado = hoy en «Ganado» de Field Sales; NMRR = nmrr o amount / 12;
-- se excluye LinkedIn de pago. El gasto sale de ads_spend.ads_spend_daily (ver 03).
WITH won AS (
  SELECT d.deal_id
  FROM `marketing-digital-499918.hubspot.v_deal_channel` d
  JOIN `marketing-digital-499918.hubspot.hs_stages_raw` s ON s.stage_id = d.dealstage
  JOIN `marketing-digital-499918.hubspot.hs_pipelines_raw` p ON p.pipeline_id = d.pipeline
  WHERE s.is_closed_won AND p.label = 'Field Sales Pipeline'
)
SELECT
  EXTRACT(YEAR FROM d.new_lead_date_cdmx) AS anio,
  CASE WHEN d.deal_source_channel IN ('Google Ads', 'Microsoft Ads') THEN d.deal_source_channel
       WHEN d.hs_analytics_source = 'PAID_SOCIAL' THEN 'Meta Ads'
       WHEN d.deal_source_channel = 'ORGANIC_SEARCH' THEN 'Orgánico'
       ELSE 'Otro no pagado' END AS canal,
  COUNT(DISTINCT IF(d.date_entered_sql IS NOT NULL, d.deal_id, NULL)) AS sqls,
  COUNT(DISTINCT w.deal_id) AS ganados,
  ROUND(SUM(IF(w.deal_id IS NOT NULL, IFNULL(r.nmrr, IFNULL(r.amount, 0) / 12), 0))) AS nmrr
FROM `marketing-digital-499918.hubspot.v_deal_channel` d
JOIN `marketing-digital-499918.hubspot.hs_deals_raw` r USING (deal_id)
LEFT JOIN won w ON w.deal_id = d.deal_id
WHERE EXTRACT(MONTH FROM d.new_lead_date_cdmx) <= 9
  AND EXTRACT(YEAR FROM d.new_lead_date_cdmx) >= 2025
  AND NOT (d.hs_analytics_source = 'PAID_SOCIAL'
           AND LOWER(IFNULL(d.hs_analytics_source_data_1, '')) LIKE '%linkedin%')
GROUP BY 1, 2
ORDER BY 2, 1;
