-- Proyección de NMRR para las cohortes de enero–marzo de 2027.
-- Responde: ¿cuánto NMRR es conseguible si se cumplen los volúmenes del plan de 90 días?
-- 10a. Valor por SQL u oportunidad de las cohortes de ene–mar 2026 (el referente a igualar).
-- Resultado (corte 2026-12-06): Pagado 142 SQL → 13 ganados → $163,753 · No pagado 46 → 3 → $67,882 ·
-- Outbound 42 oportunidades → 4 → $61,323. Total $292,958.
-- Las tasas anuales ene–sep 2026 salen de 07 (pagado 352 SQL → $283.5k; no pagado 123 → $125.3k)
-- y de 06 (outbound 75 oportunidades → $119.6k). Los volúmenes base (may–nov 2026: 35.4 SQL de pauta,
-- 12.6 no pagados y 6.6 oportunidades outbound al mes) salen de 05 y de la serie de 06.
WITH won AS (
  SELECT d.deal_id FROM `marketing-digital-499918.hubspot.v_deal_channel` d
  JOIN `marketing-digital-499918.hubspot.hs_stages_raw` s ON s.stage_id = d.dealstage
  JOIN `marketing-digital-499918.hubspot.hs_pipelines_raw` p ON p.pipeline_id = d.pipeline
  WHERE s.is_closed_won AND p.label = 'Field Sales Pipeline')
SELECT IF(d.deal_source_channel IN ('Google Ads', 'Microsoft Ads') OR d.hs_analytics_source = 'PAID_SOCIAL', 'Pagado', 'No pagado') AS tipo,
  COUNT(DISTINCT IF(d.date_entered_sql IS NOT NULL, d.deal_id, NULL)) AS sqls,
  COUNT(DISTINCT w.deal_id) AS ganados,
  ROUND(SUM(IF(w.deal_id IS NOT NULL, IFNULL(r.nmrr, IFNULL(r.amount, 0) / 12), 0))) AS nmrr
FROM `marketing-digital-499918.hubspot.v_deal_channel` d
JOIN `marketing-digital-499918.hubspot.hs_deals_raw` r USING (deal_id)
LEFT JOIN won w USING (deal_id)
WHERE d.new_lead_date_cdmx BETWEEN '2026-01-01' AND '2026-03-31'
  AND NOT (d.hs_analytics_source = 'PAID_SOCIAL' AND LOWER(IFNULL(d.hs_analytics_source_data_1, '')) LIKE '%linkedin%')
GROUP BY 1
UNION ALL
SELECT 'Outbound', COUNT(*), COUNTIF(s.is_closed_won), ROUND(SUM(IF(s.is_closed_won, IFNULL(r.nmrr, r.amount / 12), 0)))
FROM `marketing-digital-499918.hubspot.hs_deals_raw` r
LEFT JOIN `marketing-digital-499918.hubspot.hs_stages_raw` s ON s.stage_id = r.dealstage
WHERE r.pipeline = '113675439' AND STARTS_WITH(UPPER(IFNULL(r.channel_demand, '')), 'OUT')
  AND DATE(r.createdate, 'America/Mexico_City') BETWEEN '2026-01-01' AND '2026-03-31';
