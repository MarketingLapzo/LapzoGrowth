-- NMRR de los SQL (valor del pipeline) contra NMRR ganado, por canal, ene–sep 2025 vs ene–sep 2026.
-- Responde: ¿cuánto NMRR traían los SQL de cada canal, no sólo lo que cerró? (cuadro 1 del reporte de estrategia).
-- Mismas reglas que 04, 07 y 11: cohorte por fecha de lead (hora CDMX), SQL = date_entered_sql no vacío,
-- NMRR = nmrr o amount / 12 de TODOS los SQL (ganados, perdidos y abiertos), sin LinkedIn de pago.
-- Canales como 11e: Orgánico / SEO = 'ORGANIC_SEARCH'; directo, offline y referidos = el resto no pagado.
-- Outbound como 06 y 11c: oportunidades del Field Sales Pipeline con channel_demand «OUT…», por fecha de creación
-- (cada oportunidad de outbound cuenta como SQL).
-- Ojo: no todos los SQL tienen monto. Con monto: 2025 541 de 686 (79%); 2026 342 de 550 (62%).
-- Parte de la caída del NMRR de SQL viene de esa menor cobertura, no sólo de menos valor.
--
-- Resultado (corte 2026-12-07):
--   canal                        SQL 25  con monto  NMRR SQL 25 | SQL 26  con monto  NMRR SQL 26 | ganado 25 → 26
--   Google Ads                     232      172     $2,105,635  |  219      132     $1,263,183  | $131,824 → $222,546
--   Meta Ads                        94       64       $722,641  |   69       29       $247,300  |  $53,868 →  $40,000
--   Microsoft Ads                   63       43       $545,298  |   63       34       $327,055  |  $22,033 →  $15,500
--   Orgánico / SEO                  49       39       $581,934  |   46       23       $277,017  | $141,953 →  $35,242
--   Directo, offline y referidos    82       66     $1,084,303  |   78       55       $571,071  | $134,401 →  $90,096
--   Outbound                       166      157     $2,015,798  |   75       69       $728,977  | $293,467 → $119,638
--   Total                          686      541     $7,055,609  |  550      342     $3,414,603  (−52%)
-- El ganado de Google 2026 aquí ($222.5k) es menor que en 07 ($228.0k) porque sólo cuenta ganados que pasaron por SQL.
WITH won AS (
  SELECT d.deal_id FROM `marketing-digital-499918.hubspot.v_deal_channel` d
  JOIN `marketing-digital-499918.hubspot.hs_stages_raw` s ON s.stage_id = d.dealstage
  JOIN `marketing-digital-499918.hubspot.hs_pipelines_raw` p ON p.pipeline_id = d.pipeline
  WHERE s.is_closed_won AND p.label = 'Field Sales Pipeline'),
m AS (
  SELECT EXTRACT(YEAR FROM d.new_lead_date_cdmx) AS anio,
    CASE WHEN d.deal_source_channel = 'Google Ads' THEN '1 Google Ads'
         WHEN d.hs_analytics_source = 'PAID_SOCIAL' THEN '2 Meta Ads'
         WHEN d.deal_source_channel = 'Microsoft Ads' THEN '3 Microsoft Ads'
         WHEN d.deal_source_channel = 'ORGANIC_SEARCH' THEN '4 Organico SEO'
         ELSE '5 Directo offline referidos' END AS canal,
    r.nmrr, r.amount, w.deal_id IS NOT NULL AS g
  FROM `marketing-digital-499918.hubspot.v_deal_channel` d
  JOIN `marketing-digital-499918.hubspot.hs_deals_raw` r USING (deal_id)
  LEFT JOIN won w ON w.deal_id = d.deal_id
  WHERE d.date_entered_sql IS NOT NULL
    AND EXTRACT(MONTH FROM d.new_lead_date_cdmx) <= 9 AND EXTRACT(YEAR FROM d.new_lead_date_cdmx) IN (2025, 2026)
    AND NOT (d.hs_analytics_source = 'PAID_SOCIAL' AND LOWER(IFNULL(d.hs_analytics_source_data_1, '')) LIKE '%linkedin%')),
o AS (
  SELECT EXTRACT(YEAR FROM DATE(r.createdate, 'America/Mexico_City')) AS anio, '6 Outbound' AS canal,
    r.nmrr, r.amount, COALESCE(s.is_closed_won, FALSE) AS g
  FROM `marketing-digital-499918.hubspot.hs_deals_raw` r
  LEFT JOIN `marketing-digital-499918.hubspot.hs_stages_raw` s ON s.stage_id = r.dealstage
  WHERE r.pipeline = '113675439' AND STARTS_WITH(UPPER(IFNULL(r.channel_demand, '')), 'OUT')
    AND EXTRACT(MONTH FROM DATE(r.createdate, 'America/Mexico_City')) <= 9
    AND EXTRACT(YEAR FROM DATE(r.createdate, 'America/Mexico_City')) IN (2025, 2026))
SELECT canal, anio, COUNT(*) AS sqls,
  COUNTIF(nmrr IS NOT NULL OR IFNULL(amount, 0) > 0) AS con_valor,
  ROUND(SUM(IFNULL(nmrr, IFNULL(amount, 0) / 12))) AS nmrr_sql,
  COUNTIF(g) AS ganados,
  ROUND(SUM(IF(g, IFNULL(nmrr, IFNULL(amount, 0) / 12), 0))) AS nmrr_ganado
FROM (SELECT * FROM m UNION ALL SELECT * FROM o)
GROUP BY 1, 2 ORDER BY 1, 2;
