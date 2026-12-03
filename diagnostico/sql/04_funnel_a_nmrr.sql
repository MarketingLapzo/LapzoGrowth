-- De lead a negocio ganado y NMRR, pagado vs no pagado, por cohorte de lead.
-- NMRR = propiedad nmrr de HubSpot; si viene vacía, amount / 12
-- (misma regla que mkt-data-pipelines/reports/generator/data.py).
-- Ganado = el negocio pasó alguna vez por una etapa is_closed_won.
-- Usa enero–septiembre para comparar cohortes maduras: el ciclo mediano de cierre
-- es de 33 a 85 días, así que las cohortes de oct–nov 2026 todavía no cierran.
-- Para enero–noviembre, cambia el 9 por 11.
-- Diferencia con el reporte semanal: aquí no se quitan pruebas, clientes ni duplicados
-- de empresa, así que los conteos pueden variar un poco contra ese reporte.
WITH won AS (
  SELECT DISTINCT h.deal_id
  FROM `marketing-digital-499918.hubspot.hs_deal_stage_history_raw` h
  JOIN `marketing-digital-499918.hubspot.hs_stages_raw` s ON s.stage_id = h.stage_id
  WHERE s.is_closed_won
)
SELECT
  EXTRACT(YEAR FROM d.new_lead_date_cdmx) AS anio,
  IF(d.deal_source_channel IN ('Google Ads', 'Microsoft Ads')
     OR d.hs_analytics_source = 'PAID_SOCIAL', 'Pagado', 'No pagado') AS tipo,
  COUNT(DISTINCT d.deal_id) AS leads,
  COUNT(DISTINCT IF(d.date_entered_sql IS NOT NULL, d.deal_id, NULL)) AS sqls,
  COUNT(DISTINCT w.deal_id) AS ganados,
  ROUND(SUM(IF(w.deal_id IS NOT NULL, IFNULL(r.nmrr, IFNULL(r.amount, 0) / 12), 0))) AS nmrr_ganado
FROM `marketing-digital-499918.hubspot.v_deal_channel` d
JOIN `marketing-digital-499918.hubspot.hs_deals_raw` r USING (deal_id)
LEFT JOIN won w ON w.deal_id = d.deal_id
WHERE EXTRACT(MONTH FROM d.new_lead_date_cdmx) <= 9
  AND EXTRACT(YEAR FROM d.new_lead_date_cdmx) >= 2024
  AND NOT (d.hs_analytics_source = 'PAID_SOCIAL'
           AND LOWER(IFNULL(d.hs_analytics_source_data_1, '')) LIKE '%linkedin%')
GROUP BY 1, 2
ORDER BY 2, 1;
