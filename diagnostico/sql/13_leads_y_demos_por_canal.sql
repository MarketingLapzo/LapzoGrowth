-- Leads, demos completadas y SQL por canal, ene–sep 2025 vs ene–sep 2026 (cuadro 1 del reporte de estrategia).
-- Responde: ¿cómo se movió el volumen de arriba del embudo por canal, no sólo el NMRR?
-- Mismas reglas que 11 y 12: cohorte por fecha de lead (hora CDMX), sin LinkedIn de pago; demo completada =
-- reunión COMPLETED asociada al negocio o demo completada del respaldo de Julio (igual que Cohorts).
-- Outbound como 06, 11c y 12: oportunidades del Field Sales Pipeline con channel_demand «OUT…», por fecha de
-- creación; las entregas del motor no se guardan, así que aquí «leads» de outbound = oportunidades.
-- Ojo: en 2025 casi no se registraban las demos en HubSpot (en 08, sólo 17% de los SQL tenía demo), así que el
-- alza de demos 2025 → 2026 es sobre todo registro y no se debe leer como crecimiento.
--
-- Resultado (corte 2026-12-07; puede moverse ±1 contra 11b por negocios editados después del 6 dic):
--   canal                         leads 25 → 26   demos 25 → 26   SQL 25 → 26
--   Google Ads                      508 → 419        38 → 212      232 → 219
--   Meta Ads                        310 → 208        14 →  54       94 →  69
--   Microsoft Ads                   143 → 118         7 →  53       63 →  63
--   Orgánico / SEO                  147 →  87        14 →  48       49 →  46
--   Directo, offline y referidos    189 → 171        23 →  85       82 →  78
--   Outbound (oportunidades)        166 →  75        20 →  41      166 →  75
--   Total                         1,463 → 1,078     116 → 493      686 → 550
WITH demo AS (
  SELECT DISTINCT a.from_id AS deal_id
  FROM `marketing-digital-499918.hubspot.hs_activities_raw` m
  JOIN `marketing-digital-499918.hubspot.hs_associations_raw` a
    ON a.to_id = m.activity_id AND a.from_object_type = 'deals' AND a.to_object_type = 'meetings'
  WHERE m.activity_type = 'meetings' AND m.hs_meeting_outcome = 'COMPLETED'
  UNION DISTINCT
  SELECT id FROM `marketing-digital-499918.reports.demos_respaldo_julio`,
       UNNEST(ARRAY_CONCAT(IFNULL(deal_ids, []), IF(won_deal_id IS NULL, [], [won_deal_id]))) id
  WHERE resultado IN ('COMPLETED', 'Completada', 'completada')),
m AS (
  SELECT EXTRACT(YEAR FROM d.new_lead_date_cdmx) AS anio,
    CASE WHEN d.deal_source_channel = 'Google Ads' THEN '1 Google Ads'
         WHEN d.hs_analytics_source = 'PAID_SOCIAL' THEN '2 Meta Ads'
         WHEN d.deal_source_channel = 'Microsoft Ads' THEN '3 Microsoft Ads'
         WHEN d.deal_source_channel = 'ORGANIC_SEARCH' THEN '4 Organico SEO'
         ELSE '5 Directo offline referidos' END AS canal,
    dm.deal_id IS NOT NULL AS dem, d.date_entered_sql IS NOT NULL AS es_sql
  FROM `marketing-digital-499918.hubspot.v_deal_channel` d
  LEFT JOIN demo dm ON dm.deal_id = d.deal_id
  WHERE EXTRACT(MONTH FROM d.new_lead_date_cdmx) <= 9 AND EXTRACT(YEAR FROM d.new_lead_date_cdmx) IN (2025, 2026)
    AND NOT (d.hs_analytics_source = 'PAID_SOCIAL' AND LOWER(IFNULL(d.hs_analytics_source_data_1, '')) LIKE '%linkedin%')),
o AS (
  SELECT EXTRACT(YEAR FROM DATE(r.createdate, 'America/Mexico_City')) AS anio, '6 Outbound' AS canal,
    dm.deal_id IS NOT NULL AS dem, TRUE AS es_sql
  FROM `marketing-digital-499918.hubspot.hs_deals_raw` r
  LEFT JOIN demo dm ON dm.deal_id = r.deal_id
  WHERE r.pipeline = '113675439' AND STARTS_WITH(UPPER(IFNULL(r.channel_demand, '')), 'OUT')
    AND EXTRACT(MONTH FROM DATE(r.createdate, 'America/Mexico_City')) <= 9
    AND EXTRACT(YEAR FROM DATE(r.createdate, 'America/Mexico_City')) IN (2025, 2026))
SELECT canal, anio, COUNT(*) AS leads, COUNTIF(dem) AS demos, COUNTIF(es_sql) AS sqls
FROM (SELECT * FROM m UNION ALL SELECT * FROM o)
GROUP BY 1, 2 ORDER BY 1, 2;
