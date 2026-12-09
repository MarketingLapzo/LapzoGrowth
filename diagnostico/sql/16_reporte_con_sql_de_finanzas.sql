-- Reporte de estrategia y forecast Q1 2027 con SQL = definición de Finanzas (decisión del 2026-12-08).
-- Responde: ¿cómo quedan el cuadro 1, los SQL por canal y las tasas del forecast cuando SQL = el negocio entra a la
-- etapa SQL de Field Sales (hs_deals_raw.date_entered_field_sales_sql)? Reemplaza en el reporte a 11b, 12 y 13.
-- Corte 2026-12-08. Reglas como 11 y 12: NMRR = nmrr o amount / 12; ganado = hoy en «Ganado» de Field Sales;
-- sin LinkedIn de pago en la cohorte de leads.
--
-- 16a. Dinero por mes de cierre, ene–nov (cuadro 1). Total, Marketing, Outbound y Partners = Finanzas (14a);
--      Marketing por canal = HubSpot (14c). La fila de ajuste es la diferencia de registro HubSpot vs Finanzas (14b).
--                                    2025 ene–nov   2026 ene–nov
--   Google Ads                          $265,662       $367,398
--   Meta Ads                            $146,715        $76,350
--   Microsoft Ads                        $13,875        $25,300
--   LinkedIn de pago                          $0        $10,000
--   Orgánico / SEO                      $111,867        $86,632
--   Directo, offline y referidos        $141,370       $110,316
--   Marketing en HubSpot                $679,489       $675,996
--   Ajuste de registro a Finanzas       +$61,788       −$52,706
--   Marketing (Finanzas)                $741,277       $623,290   −16%
--   Outbound (Finanzas)                 $333,292       $289,207   −13%
--   Partners (Finanzas)                 $146,630        $84,763   −42%
--   Bookings (Finanzas)               $1,221,199       $997,260   −18%
--
-- 16b. SQL de Field Sales por canal y mes en que entró a SQL, ene–nov (query de abajo, primera).
--   canal                          SQL 25 → 26    NMRR de esos SQL 25 → 26     con monto 2026
--   Google Ads                      217 → 151     $2,575,722 → $1,669,384       150 de 151
--   Meta Ads                         86 →  31       $906,122 →   $367,510        31
--   LinkedIn de pago                  2 →   1        $25,000 →    $10,000         1
--   Microsoft Ads                    53 →  33       $637,254 →   $399,625        33
--   Orgánico / SEO                   48 →  21       $752,299 →   $303,125        21
--   Directo, offline y referidos     83 →  56     $1,366,426 →   $839,286        56
--   Outbound                        185 →  78     $2,797,075 →   $905,565        77
--   Total                           674 → 371     $9,059,898 → $4,494,495 (−50%)
--   Finanzas ene–nov: Marketing 539 → 296, Outbound 183 → 89 (2026 cuadra en Marketing; 2025 HubSpot queda abajo
--   por etiqueta de canal; Partner 0 → 9 y «Otro» 13 → 16 no están en la tabla).
--   SQL de pauta por mes (may–nov 2026, por fecha de SQL): Google 11.6, Meta 2.3, Microsoft 2.6.
--
-- 16c. Leads y demos completadas por canal, ene–nov, cohorte de lead (segunda query; misma lógica que 13).
--   Google 621 → 514 leads, 67 → 251 demos · Meta 370 → 261, 26 → 80 · Microsoft 192 → 141, 14 → 60
--   Orgánico 171 → 105, 19 → 59 · Directo 228 → 235, 37 → 119 · Outbound (oportunidades) 211 → 94, 31 → 57
--   Total 1,793 → 1,350 leads (−25%) · 194 → 626 demos.
--
-- 16d. Tasas del forecast: cohorte de lead con SQL de Finanzas (tercera query). Ene–sep 2026:
--   Google Ads     419 leads, 212 demos, 123 SQL, 17 ganados, $228,046 → 29.4% lead→SQL, 13.8% SQL→ganado, $1,854 por SQL
--   Meta Ads       208 leads,  54 demos,  20 SQL,  2 ganados,  $40,000 →  9.6%, 10.0%, $2,000
--   Microsoft Ads  118 leads,  53 demos,  28 SQL,  2 ganados,  $15,500 → 23.7%,  7.1%,   $554
--   Orgánico / SEO  87 leads,  48 demos,  17 SQL,  1 ganado,   $35,242 → 19.5%,  5.9%, $2,073
--   Directo, offline 171 leads, 85 demos, 43 SQL,  5 ganados,  $90,096 → 25.1%, 11.6%, $2,095
--   Orgánico y offline juntos: 2026 60 SQL, 6 ganados, $125,338 ($2,089 por SQL); 2025 104 SQL, 14 ganados, $276,354 ($2,657).
--   Todos los ganados de 2026 pasaron por SQL de Field Sales: el NMRR no cambia, sólo baja el número de SQL.
--   Q1 2025 SQL: Google 42, Meta 14, Microsoft 8, Orgánico 13, Directo 25 = 102 · Q1 2026: 54, 11, 12, 7, 20 = 104.
--   Base may–nov 2026 por cohorte de lead (SQL al mes): Google 10.7, Meta 2.0, Microsoft 2.4, Orgánico 1.3, Directo 3.9.
--   Antes (date_entered_sql): 219, 69, 63, 46 y 78 SQL; por eso lead→SQL bajó y el valor por SQL subió.
--
-- 16e. Outbound con SQL de Finanzas: oportunidades OUT… por fecha de creación que entraron a SQL (cuarta query).
--   Q1 2025 45 oportunidades, 33 SQL, 3 ganados, $115,000 · Q1 2026 42, 32, 4, $61,323
--   Ene–sep 2026 75, 59 SQL, 41 demos, 8 ganados, $119,638 → 13.6% SQL→ganado, $2,028 por SQL · may–nov 2026 37 SQL.
--
-- 16f. SQL de orgánico y offline sin ganar (cohorte ene–sep, quinta query): 2025 104 SQL = 14 ganados, 88 perdidos, 2 abiertos
--   (13.7% de los decididos); 2026 60 = 6 ganados, 46 perdidos, 8 abiertos (11.5%). Con la definición anterior el cierre
--   parecía caer de 10.7% a 4.9%; con la de Finanzas casi no cae (13.5% → 10.0% de todos los SQL).
--   Pauta: 2025 280 SQL, 19 ganados, 257 perdidos · 2026 171, 22, 135 (14 abiertos).
--
-- 16g. Plan Q1 2027 (cálculo, no query): los SQL del plan anterior por canal × (SQL de Finanzas / SQL anterior) de 16d,
--   redondeados: Google 14/15/16, Meta 3/3/4, Microsoft 1/1/1, Orgánico 1/2/2, Directo 5/4/4, eventos 0/1/2, outbound 7/9/12.
--   Leads = SQL / lead→SQL; demos = SQL × demos/SQL; ganados = SQL × SQL→ganado; NMRR = SQL × valor por SQL.
--   Cierre de orgánico y offline en marzo a medio camino entre 2026 y 2025 ($2,373 por SQL, 8 SQL): +$2.3k (antes +$9.8k).
--   Resultado: 347 leads, 176 demos, 79 SQL de marketing + 28 de outbound, 13.4 ganados, $208,013 de NMRR
--   (ene $59.3k, feb $67.2k, mar $81.5k). Pauta $105.1k (51%), outbound $56.8k (27%), orgánico y offline $46.1k (22%).
--   Contra $221k del forecast anterior: −$7.5k por la palanca de cierre y −$5.7k por redondear SQL a enteros.
--   Techo con valor por SQL de Q1 2026 en pauta y outbound y de 2025 en orgánico y offline: $239.9k.
--   Escenario con tasa promedio de pauta ($1,658 por SQL) y sin cierre: $196.8k; +$8.9k por la mezcla hacia Google; +$2.3k cierre.
--   Riesgos: pauta en su base (15.1 SQL al mes) −$29.5k; outbound en 7 SQL al mes −$14.2k; Meta en su base −$8.0k.
--   Costo por SQL de pauta (gasto may–nov $279,888 al mes de 11f / 15.1 SQL): $18.5k (antes $7.9k); Google $20.1k.

-- 16b
WITH x AS (
  SELECT DATE(r.date_entered_field_sales_sql, 'America/Mexico_City') AS sd, IFNULL(r.nmrr, IFNULL(r.amount, 0) / 12) AS n,
    (r.nmrr IS NOT NULL OR IFNULL(r.amount, 0) > 0) AS con_monto,
    CASE WHEN STARTS_WITH(UPPER(IFNULL(r.channel_demand, '')), 'OUT') OR r.channel_demand = 'Outbound' THEN '6 Outbound'
         WHEN r.channel_demand = 'Partner' THEN '7 Partner'
         WHEN r.channel_demand IS NULL OR r.channel_demand <> 'Marketing' THEN '8 Otro'
         WHEN d.deal_source_channel = 'Google Ads' THEN '1 Google Ads'
         WHEN d.hs_analytics_source = 'PAID_SOCIAL' AND LOWER(IFNULL(d.hs_analytics_source_data_1, '')) LIKE '%linkedin%' THEN '2b LinkedIn'
         WHEN d.hs_analytics_source = 'PAID_SOCIAL' THEN '2 Meta Ads'
         WHEN d.deal_source_channel = 'Microsoft Ads' THEN '3 Microsoft Ads'
         WHEN d.deal_source_channel = 'ORGANIC_SEARCH' THEN '4 Organico SEO'
         ELSE '5 Directo offline referidos' END AS canal
  FROM `marketing-digital-499918.hubspot.hs_deals_raw` r
  LEFT JOIN `marketing-digital-499918.hubspot.v_deal_channel` d ON d.deal_id = r.deal_id
  WHERE r.date_entered_field_sales_sql IS NOT NULL)
SELECT canal,
  COUNTIF(sd BETWEEN '2025-01-01' AND '2025-11-30') AS sql_25, COUNTIF(sd BETWEEN '2026-01-01' AND '2026-11-30') AS sql_26,
  COUNTIF(con_monto AND sd BETWEEN '2025-01-01' AND '2025-11-30') AS monto_25, COUNTIF(con_monto AND sd BETWEEN '2026-01-01' AND '2026-11-30') AS monto_26,
  ROUND(SUM(IF(sd BETWEEN '2025-01-01' AND '2025-11-30', n, 0))) AS nmrr_25,
  ROUND(SUM(IF(sd BETWEEN '2026-01-01' AND '2026-11-30', n, 0))) AS nmrr_26,
  ROUND(SUM(IF(sd BETWEEN '2026-05-01' AND '2026-11-30', 1, 0)) / 7, 1) AS sql_mes_may_nov26
FROM x GROUP BY 1 ORDER BY 1;

-- 16c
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
    dm.deal_id IS NOT NULL AS dem
  FROM `marketing-digital-499918.hubspot.v_deal_channel` d
  LEFT JOIN demo dm ON dm.deal_id = d.deal_id
  WHERE EXTRACT(MONTH FROM d.new_lead_date_cdmx) <= 11 AND EXTRACT(YEAR FROM d.new_lead_date_cdmx) IN (2025, 2026)
    AND NOT (d.hs_analytics_source = 'PAID_SOCIAL' AND LOWER(IFNULL(d.hs_analytics_source_data_1, '')) LIKE '%linkedin%')),
o AS (
  SELECT EXTRACT(YEAR FROM DATE(r.createdate, 'America/Mexico_City')) AS anio, '6 Outbound' AS canal,
    dm.deal_id IS NOT NULL AS dem
  FROM `marketing-digital-499918.hubspot.hs_deals_raw` r
  LEFT JOIN demo dm ON dm.deal_id = r.deal_id
  WHERE r.pipeline = '113675439' AND STARTS_WITH(UPPER(IFNULL(r.channel_demand, '')), 'OUT')
    AND EXTRACT(MONTH FROM DATE(r.createdate, 'America/Mexico_City')) <= 11
    AND EXTRACT(YEAR FROM DATE(r.createdate, 'America/Mexico_City')) IN (2025, 2026))
SELECT canal, anio, COUNT(*) AS leads, COUNTIF(dem) AS demos
FROM (SELECT * FROM m UNION ALL SELECT * FROM o)
GROUP BY 1, 2 ORDER BY 1, 2;

-- 16d
WITH won AS (
  SELECT d.deal_id FROM `marketing-digital-499918.hubspot.v_deal_channel` d
  JOIN `marketing-digital-499918.hubspot.hs_stages_raw` s ON s.stage_id = d.dealstage
  JOIN `marketing-digital-499918.hubspot.hs_pipelines_raw` p ON p.pipeline_id = d.pipeline
  WHERE s.is_closed_won AND p.label = 'Field Sales Pipeline'),
demo AS (
  SELECT DISTINCT a.from_id AS deal_id
  FROM `marketing-digital-499918.hubspot.hs_activities_raw` m
  JOIN `marketing-digital-499918.hubspot.hs_associations_raw` a
    ON a.to_id = m.activity_id AND a.from_object_type = 'deals' AND a.to_object_type = 'meetings'
  WHERE m.activity_type = 'meetings' AND m.hs_meeting_outcome = 'COMPLETED'
  UNION DISTINCT
  SELECT id FROM `marketing-digital-499918.reports.demos_respaldo_julio`,
       UNNEST(ARRAY_CONCAT(IFNULL(deal_ids, []), IF(won_deal_id IS NULL, [], [won_deal_id]))) id
  WHERE resultado IN ('COMPLETED', 'Completada', 'completada')),
b AS (
  SELECT d.new_lead_date_cdmx AS f,
    CASE WHEN d.deal_source_channel = 'Google Ads' THEN '1 Google Ads'
         WHEN d.hs_analytics_source = 'PAID_SOCIAL' THEN '2 Meta Ads'
         WHEN d.deal_source_channel = 'Microsoft Ads' THEN '3 Microsoft Ads'
         WHEN d.deal_source_channel = 'ORGANIC_SEARCH' THEN '4 Organico SEO'
         ELSE '5 Directo offline referidos' END AS canal,
    r.date_entered_field_sales_sql IS NOT NULL AS es_sql, d.date_entered_sql IS NOT NULL AS es_sql_viejo,
    dm.deal_id IS NOT NULL AS con_demo, w.deal_id IS NOT NULL AS ganado,
    IF(w.deal_id IS NOT NULL, IFNULL(r.nmrr, IFNULL(r.amount, 0) / 12), 0) AS nmrr
  FROM `marketing-digital-499918.hubspot.v_deal_channel` d
  JOIN `marketing-digital-499918.hubspot.hs_deals_raw` r USING (deal_id)
  LEFT JOIN won w ON w.deal_id = d.deal_id
  LEFT JOIN demo dm ON dm.deal_id = d.deal_id
  WHERE NOT (d.hs_analytics_source = 'PAID_SOCIAL' AND LOWER(IFNULL(d.hs_analytics_source_data_1, '')) LIKE '%linkedin%'))
SELECT canal, periodo, COUNT(*) AS leads, COUNTIF(con_demo) AS demos, COUNTIF(es_sql) AS sql_fin, COUNTIF(es_sql_viejo) AS sql_viejo,
  COUNTIF(ganado) AS ganados, COUNTIF(ganado AND es_sql) AS ganados_con_sql, ROUND(SUM(nmrr)) AS nmrr
FROM b, UNNEST([
  IF(f BETWEEN '2025-01-01' AND '2025-03-31', 'Q1 2025', NULL),
  IF(f BETWEEN '2026-01-01' AND '2026-03-31', 'Q1 2026', NULL),
  IF(f BETWEEN '2025-01-01' AND '2025-09-30', 'a 2025 ene-sep', NULL),
  IF(f BETWEEN '2026-01-01' AND '2026-09-30', 'b 2026 ene-sep', NULL),
  IF(f BETWEEN '2026-05-01' AND '2026-11-30', 'c may-nov26', NULL)]) AS periodo
WHERE periodo IS NOT NULL
GROUP BY 1, 2 ORDER BY 1, 2;

-- 16e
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
o AS (
  SELECT DATE(r.createdate, 'America/Mexico_City') AS f, COALESCE(s.is_closed_won, FALSE) AS g,
    IF(COALESCE(s.is_closed_won, FALSE), IFNULL(r.nmrr, r.amount / 12), 0) AS n, dm.deal_id IS NOT NULL AS dem,
    r.date_entered_field_sales_sql IS NOT NULL AS es_sql
  FROM `marketing-digital-499918.hubspot.hs_deals_raw` r
  LEFT JOIN `marketing-digital-499918.hubspot.hs_stages_raw` s ON s.stage_id = r.dealstage
  LEFT JOIN demo dm ON dm.deal_id = r.deal_id
  WHERE r.pipeline = '113675439' AND STARTS_WITH(UPPER(IFNULL(r.channel_demand, '')), 'OUT'))
SELECT periodo, COUNT(*) AS oportunidades, COUNTIF(es_sql) AS sql_fin, COUNTIF(dem) AS demos, COUNTIF(g) AS ganados,
  COUNTIF(g AND es_sql) AS ganados_sql, ROUND(SUM(n)) AS nmrr
FROM o, UNNEST([
  IF(f BETWEEN '2025-01-01' AND '2025-03-31', 'Q1 2025', NULL),
  IF(f BETWEEN '2026-01-01' AND '2026-03-31', 'Q1 2026', NULL),
  IF(f BETWEEN '2026-01-01' AND '2026-09-30', 'b 2026 ene-sep', NULL),
  IF(f BETWEEN '2026-05-01' AND '2026-11-30', 'c may-nov26', NULL)]) AS periodo
WHERE periodo IS NOT NULL
GROUP BY 1 ORDER BY 1;

-- 16f
WITH b AS (
  SELECT EXTRACT(YEAR FROM d.new_lead_date_cdmx) AS anio,
    CASE WHEN d.deal_source_channel IN ('Google Ads', 'Microsoft Ads') OR d.hs_analytics_source = 'PAID_SOCIAL' THEN 'pauta'
         ELSE 'organico y offline' END AS grupo,
    s.label AS etapa, IFNULL(s.is_closed_won, FALSE) AS won
  FROM `marketing-digital-499918.hubspot.v_deal_channel` d
  JOIN `marketing-digital-499918.hubspot.hs_deals_raw` r USING (deal_id)
  LEFT JOIN `marketing-digital-499918.hubspot.hs_stages_raw` s ON s.stage_id = d.dealstage
  WHERE r.date_entered_field_sales_sql IS NOT NULL
    AND EXTRACT(MONTH FROM d.new_lead_date_cdmx) <= 9 AND EXTRACT(YEAR FROM d.new_lead_date_cdmx) IN (2025, 2026)
    AND NOT (d.hs_analytics_source = 'PAID_SOCIAL' AND LOWER(IFNULL(d.hs_analytics_source_data_1, '')) LIKE '%linkedin%'))
SELECT grupo, anio, COUNT(*) AS sql_fin, COUNTIF(won) AS ganados,
  COUNTIF(NOT won AND REGEXP_CONTAINS(LOWER(etapa), r'perdido|descalificado')) AS perdidos,
  COUNTIF(NOT won AND NOT REGEXP_CONTAINS(LOWER(IFNULL(etapa, '')), r'perdido|descalificado')) AS abiertos
FROM b GROUP BY 1, 2 ORDER BY 1, 2;
