-- Cuadre con Cohorts «Demos a Ganado» de Growth Marketing Central.
-- Responde: ¿por qué la conversión SQL → ganado del repo (cohorte de lead) no es la misma que
-- demo → ganado de Cohorts (cohorte de demo), y si las dos cuentan la misma historia?
-- Mismas reglas que 04: cohorte por fecha de lead (ene–sep), ganado = hoy en «Ganado» de Field Sales,
-- NMRR = nmrr o amount / 12, sin LinkedIn de pago.
-- Demo completada = reunión de HubSpot con resultado COMPLETED asociada al negocio, o demo
-- completada del respaldo de Julio (reports.demos_respaldo_julio), igual que Cohorts.
-- Corte 2026-12-06: Pagado 2025 389 SQL, 55 con demo, 20 ganados · 2026 352 SQL, 262 con demo, 21 ganados.
--                  No pagado 2025 131 SQL, 32 con demo, 14 ganados · 2026 123 SQL, 96 con demo, 6 ganados.
-- Lectura: en 2025 sólo 17% de los SQL (87 de 520) tienen una demo registrada (las reuniones no se tipificaban),
-- así que Cohorts no puede comparar 2025 contra 2026; la comparación anual sólo se puede hacer aquí.
-- El reparto de Cohorts por canal se reproduce con el propio código de Growth Central:
-- ver 08b_cohorts_por_canal.ts.
WITH won AS (
  SELECT d.deal_id
  FROM `marketing-digital-499918.hubspot.v_deal_channel` d
  JOIN `marketing-digital-499918.hubspot.hs_stages_raw` s ON s.stage_id = d.dealstage
  JOIN `marketing-digital-499918.hubspot.hs_pipelines_raw` p ON p.pipeline_id = d.pipeline
  WHERE s.is_closed_won AND p.label = 'Field Sales Pipeline'
),
demo AS (
  SELECT DISTINCT a.from_id AS deal_id
  FROM `marketing-digital-499918.hubspot.hs_activities_raw` m
  JOIN `marketing-digital-499918.hubspot.hs_associations_raw` a
    ON a.to_id = m.activity_id AND a.from_object_type = 'deals' AND a.to_object_type = 'meetings'
  WHERE m.activity_type = 'meetings' AND m.hs_meeting_outcome = 'COMPLETED'
  UNION DISTINCT
  SELECT id
  FROM `marketing-digital-499918.reports.demos_respaldo_julio`,
       UNNEST(ARRAY_CONCAT(IFNULL(deal_ids, []), IF(won_deal_id IS NULL, [], [won_deal_id]))) id
  WHERE resultado IN ('COMPLETED', 'Completada', 'completada')
)
SELECT
  EXTRACT(YEAR FROM d.new_lead_date_cdmx) AS anio,
  IF(d.deal_source_channel IN ('Google Ads', 'Microsoft Ads')
     OR d.hs_analytics_source = 'PAID_SOCIAL', 'Pagado', 'No pagado') AS tipo,
  COUNT(DISTINCT IF(d.date_entered_sql IS NOT NULL, d.deal_id, NULL)) AS sqls,
  COUNT(DISTINCT IF(d.date_entered_sql IS NOT NULL AND dm.deal_id IS NOT NULL, d.deal_id, NULL)) AS sqls_con_demo,
  COUNT(DISTINCT w.deal_id) AS ganados,
  COUNT(DISTINCT IF(w.deal_id IS NOT NULL AND dm.deal_id IS NOT NULL, w.deal_id, NULL)) AS ganados_con_demo
FROM `marketing-digital-499918.hubspot.v_deal_channel` d
JOIN `marketing-digital-499918.hubspot.hs_deals_raw` r USING (deal_id)
LEFT JOIN won w ON w.deal_id = d.deal_id
LEFT JOIN demo dm ON dm.deal_id = d.deal_id
WHERE EXTRACT(MONTH FROM d.new_lead_date_cdmx) <= 9
  AND EXTRACT(YEAR FROM d.new_lead_date_cdmx) >= 2025
  AND NOT (d.hs_analytics_source = 'PAID_SOCIAL'
           AND LOWER(IFNULL(d.hs_analytics_source_data_1, '')) LIKE '%linkedin%')
GROUP BY 1, 2
ORDER BY 2, 1;

-- 08c. Etapa actual de los SQL no pagados de 2026 (cohortes ene–sep). ¿Está subestimada la tasa de 4.9%?
-- Resultado (corte 2026-12-06), 123 SQL: Ganado 6 · Perdido 42 + 1 (One Shots) · Descalificado 20 + 15 ·
-- abiertos 39 = Demo Agendado 19, Negociación 5, No show 4, Nurture 4, Propuesta 3 + 1 (One Shots),
-- Nurturing 2, Calificación 1. Sólo 9 están en etapas avanzadas (Negociación, Propuesta, Calificación).
-- Sobre los SQL ya decididos (ganados + perdidos + descalificados): 6 de 84 = 7.1% en 2026 contra
-- 14 de 120 = 11.7% en 2025. La caída es real aunque menor que 10.7% → 4.9%.
SELECT p.label AS pipeline, s.label AS etapa, s.is_closed_won, COUNT(*) AS sqls
FROM `marketing-digital-499918.hubspot.v_deal_channel` d
JOIN `marketing-digital-499918.hubspot.hs_stages_raw` s ON s.stage_id = d.dealstage
JOIN `marketing-digital-499918.hubspot.hs_pipelines_raw` p ON p.pipeline_id = d.pipeline
WHERE d.date_entered_sql IS NOT NULL
  AND EXTRACT(MONTH FROM d.new_lead_date_cdmx) <= 9 AND EXTRACT(YEAR FROM d.new_lead_date_cdmx) = 2026
  AND NOT (d.deal_source_channel IN ('Google Ads', 'Microsoft Ads') OR d.hs_analytics_source = 'PAID_SOCIAL')
GROUP BY 1, 2, 3 ORDER BY 1, sqls DESC;
-- Para 2025 cambia el año; ese año 11 SQL no pagados siguen abiertos y 106 están cerrados sin ganar.
