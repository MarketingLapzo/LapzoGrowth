-- Embudo por palanca y por mes: leads → demos completadas → SQL → ganados → NMRR.
-- Responde: ¿cómo se comparan Q1 2025 y Q1 2026, y qué tasas reales usa el plan integrado de Q1 2027?
-- Mismas reglas que 04 y 08: cohorte por fecha de lead (hora CDMX), ganado = hoy en «Ganado» de Field Sales,
-- NMRR = nmrr o amount / 12, sin LinkedIn de pago. Demo completada = reunión COMPLETED asociada al negocio
-- o demo completada del respaldo de Julio (igual que Cohorts). Outbound va aparte (11c), por fecha de
-- creación de la oportunidad, como en 06 y 10.
--
-- 11a. Q1 por mes (corte 2026-12-06)
--                     leads  demos  SQL  ganados  NMRR
-- Google Ads   2025-01   46     4    19     3    $54,216   | 2026-01  76  24  32  3  $31,792
--              2025-02   55     5    18     0         $0   | 2026-02  40  30  24  3  $37,327
--              2025-03   49     2    21     0         $0   | 2026-03  49  30  34  3  $39,134
-- Meta Ads     2025-01   40     1     9     0         $0   | 2026-01  27   9  10  1  $27,500
--              2025-02   25     2     7     2    $17,167   | 2026-02  28  12  11  1  $12,500
--              2025-03   36     3     9     1     $8,202   | 2026-03  18   5   5  0       $0
-- Microsoft    2025-01    6     0     1     0         $0   | 2026-01  20   6   7  0       $0
--              2025-02    7     0     2     0         $0   | 2026-02  16   6   8  2  $15,500
--              2025-03   20     0     9     0         $0   | 2026-03  13   8  11  0       $0
-- Orgánico y   2025-01   62     7    17     2    $14,250   | 2026-01  37  13  19  1  $35,242
--   offline    2025-02   49     4    12     2    $90,200   | 2026-02  21  12  13  1  $22,640
--              2025-03   28     6    14     1    $31,250   | 2026-03  27  15  14  1  $10,000
-- Totales Q1 de marketing: 2025 423 leads, 34 demos, 138 SQL, 11 ganados, $215,285
--                          2026 372 leads, 170 demos, 188 SQL, 16 ganados, $231,635 (cuadra con 10a: 142 + 46 SQL)
-- Ojo: en 2025 sólo 17% de los SQL tiene demo registrada (08); las demos de Q1 2025 no son comparables.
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
  SELECT d.deal_id, d.new_lead_date_cdmx AS f,
    CASE WHEN d.deal_source_channel = 'Google Ads' THEN '1 Google Ads'
         WHEN d.deal_source_channel = 'Microsoft Ads' THEN '3 Microsoft Ads'
         WHEN d.hs_analytics_source = 'PAID_SOCIAL' THEN '2 Meta Ads'
         ELSE '4 Organico y offline' END AS palanca,
    d.date_entered_sql IS NOT NULL AS es_sql, dm.deal_id IS NOT NULL AS con_demo, w.deal_id IS NOT NULL AS ganado,
    IF(w.deal_id IS NOT NULL, IFNULL(r.nmrr, IFNULL(r.amount, 0) / 12), 0) AS nmrr
  FROM `marketing-digital-499918.hubspot.v_deal_channel` d
  JOIN `marketing-digital-499918.hubspot.hs_deals_raw` r USING (deal_id)
  LEFT JOIN won w ON w.deal_id = d.deal_id
  LEFT JOIN demo dm ON dm.deal_id = d.deal_id
  WHERE NOT (d.hs_analytics_source = 'PAID_SOCIAL' AND LOWER(IFNULL(d.hs_analytics_source_data_1, '')) LIKE '%linkedin%'))
SELECT palanca, periodo,
  COUNT(*) AS leads, COUNTIF(con_demo) AS demos, COUNTIF(es_sql) AS sqls,
  COUNTIF(es_sql AND con_demo) AS sql_con_demo, COUNTIF(ganado) AS ganados, ROUND(SUM(nmrr)) AS nmrr
FROM b, UNNEST([
  IF(f BETWEEN '2025-01-01' AND '2025-03-31', FORMAT_DATE('%Y-%m', f), NULL),
  IF(f BETWEEN '2026-01-01' AND '2026-03-31', FORMAT_DATE('%Y-%m', f), NULL),
  -- 11b. Periodos de las tasas del plan (mismo resultado, filas «a», «b» y «c»):
  IF(f BETWEEN '2025-01-01' AND '2025-09-30', 'a 2025 ene-sep', NULL),
  IF(f BETWEEN '2026-01-01' AND '2026-09-30', 'b 2026 ene-sep', NULL),
  IF(f BETWEEN '2026-05-01' AND '2026-11-30', 'c base may-nov26', NULL)]) AS periodo
WHERE periodo IS NOT NULL
GROUP BY 1, 2 ORDER BY 1, 2;
-- 11b. Tasas ene–sep 2026 (corte 2026-12-06), las que usa el plan:
--   Google Ads    419 leads, 212 demos, 219 SQL, 17 ganados, $228,046 → 52.3% lead→SQL, 7.8% SQL→ganado, $1,041 por SQL
--   Meta Ads      209 leads,  55 demos,  70 SQL,  2 ganados,  $40,000 → 33.5%, 2.9%, $571 por SQL
--   Microsoft Ads 118 leads,  53 demos,  63 SQL,  2 ganados,  $15,500 → 53.4%, 3.2%, $246 por SQL
--   Orgánico y offline 257 leads, 132 demos, 123 SQL, 6 ganados, $125,338 → 47.9%, 4.9%, $1,019 por SQL
--   Orgánico y offline 2025 (ene–sep): 131 SQL, 14 ganados, $276,354 → $2,110 por SQL
--   Base may–nov 2026 (SQL al mes): Google 20.6, Meta 9.6, Microsoft 5.3, orgánico y offline 12.6

-- 11c. Outbound por mes de creación de la oportunidad (Field Sales Pipeline, channel_demand «OUT…»).
-- Resultado: 2025-01 17 oportunidades, 2 demos, 1 ganado, $7,500 · 2025-02 19, 2, 1, $7,500 ·
-- 2025-03 9, 1, 1, $100,000 (un solo negocio) · 2026-01 8, 4, 1, $21,823 · 2026-02 13, 6, 1, $8,000 ·
-- 2026-03 21, 10, 2, $31,500. Ene–sep 2026: 75 oportunidades, 41 demos, 8 ganados, $119,638
-- ($1,595 por oportunidad). Leads del motor: no se guardan las entregas semanales (ver 06).
-- Totales Q1 con outbound: 2025 $330,285 (14 ganados) · 2026 $292,958 (20 ganados, cuadra con 10a).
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
  SELECT r.deal_id, DATE(r.createdate, 'America/Mexico_City') AS f, COALESCE(s.is_closed_won, FALSE) AS g,
    IF(COALESCE(s.is_closed_won, FALSE), IFNULL(r.nmrr, r.amount / 12), 0) AS n, dm.deal_id IS NOT NULL AS dem
  FROM `marketing-digital-499918.hubspot.hs_deals_raw` r
  LEFT JOIN `marketing-digital-499918.hubspot.hs_stages_raw` s ON s.stage_id = r.dealstage
  LEFT JOIN demo dm ON dm.deal_id = r.deal_id
  WHERE r.pipeline = '113675439' AND STARTS_WITH(UPPER(IFNULL(r.channel_demand, '')), 'OUT'))
SELECT periodo, COUNT(*) AS oportunidades, COUNTIF(dem) AS demos, COUNTIF(g) AS ganados, ROUND(SUM(n)) AS nmrr
FROM o, UNNEST([
  IF(f BETWEEN '2025-01-01' AND '2025-03-31', FORMAT_DATE('%Y-%m', f), NULL),
  IF(f BETWEEN '2026-01-01' AND '2026-03-31', FORMAT_DATE('%Y-%m', f), NULL),
  IF(f BETWEEN '2026-01-01' AND '2026-09-30', 'b 2026 ene-sep', NULL)]) AS periodo
WHERE periodo IS NOT NULL
GROUP BY 1 ORDER BY 1;

-- 11d. Plan integrado Q1 2027 (cálculo, no query): SQL del plan de 90 días por canal × tasas de 11b.
--   Pauta 38/42/46 SQL = Google 25/27/29, Meta 10/12/14, Microsoft 3/3/3 (Microsoft a la mitad, a Google).
--   Orgánico y offline 13/13/14 + piloto de eventos 0/2/4 (= 13/15/18 del plan). Outbound 9/12/15.
--   Leads = SQL / lead→SQL; demos = SQL × demos/SQL; ganados = SQL × SQL→ganado; NMRR = SQL × valor por SQL.
--   Cierre de orgánico y offline en la cohorte de marzo a medio camino entre 2026 y 2025 ($1,564 por SQL): +$9.8k.
--   Resultado: 363 leads, 183 demos, 172 SQL + 36 oportunidades, 14.2 ganados, $221k de NMRR.
--   Contra el escenario «Plan» de 10 ($206k): +$5.6k por pasar SQL de Microsoft a Google (más valor por SQL)
--   y +$9.8k por el cierre de marzo. «Plan + conversión» ($295k) sigue siendo el techo si el cierre vuelve desde enero.

-- 11e. Orgánico / SEO contra directo, offline y referidos, y LinkedIn de pago (mismo esqueleto que 11a).
-- Responde: ¿cómo se reparte «orgánico y offline» y cuánto aporta LinkedIn, para el forecast único por canal?
-- Orgánico / SEO = deal_source_channel 'ORGANIC_SEARCH' (igual que 07); directo, offline y referidos = el resto no pagado.
-- Resultado (corte 2026-12-06):
--   Orgánico / SEO   Q1 2025: 61 leads, 7 demos, 14 SQL, 2 ganados, $81,867 · Q1 2026: 36, 15, 16, 1, $35,242
--                    ene–sep 2026: 87 leads, 48 demos, 46 SQL, 1 ganado, $35,242 → $766 por SQL
--   Directo, offline Q1 2025: 78 leads, 10 demos, 29 SQL, 3 ganados, $53,833 · Q1 2026: 49, 25, 30, 2, $32,640
--                    ene–sep 2026: 170 leads, 84 demos, 77 SQL, 5 ganados, $90,096 → $1,170 por SQL
--   LinkedIn de pago: 2 leads en 2026 (1 SQL, 0 ganados); el gasto empieza el 2026-11-24 (ads_spend_daily).
--   Forecast Q1 2027: SEO 4/5/6 SQL → $11.5k; directo 9/8/8 → $29.3k; eventos 0/2/4 (a $1,019) → $6.1k;
--   suma igual a la de 11d ($46.9k), así que el total sigue en $221k.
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
    CASE WHEN d.hs_analytics_source = 'PAID_SOCIAL' AND LOWER(IFNULL(d.hs_analytics_source_data_1, '')) LIKE '%linkedin%' THEN 'LinkedIn Ads'
         WHEN d.deal_source_channel IN ('Google Ads', 'Microsoft Ads') OR d.hs_analytics_source = 'PAID_SOCIAL' THEN 'resto de pauta'
         WHEN d.deal_source_channel = 'ORGANIC_SEARCH' THEN 'Orgánico / SEO'
         ELSE 'Directo, offline y referidos' END AS palanca,
    d.date_entered_sql IS NOT NULL AS es_sql, dm.deal_id IS NOT NULL AS con_demo, w.deal_id IS NOT NULL AS ganado,
    IF(w.deal_id IS NOT NULL, IFNULL(r.nmrr, IFNULL(r.amount, 0) / 12), 0) AS nmrr
  FROM `marketing-digital-499918.hubspot.v_deal_channel` d
  JOIN `marketing-digital-499918.hubspot.hs_deals_raw` r USING (deal_id)
  LEFT JOIN won w ON w.deal_id = d.deal_id
  LEFT JOIN demo dm ON dm.deal_id = d.deal_id)
SELECT palanca, periodo, COUNT(*) AS leads, COUNTIF(con_demo) AS demos, COUNTIF(es_sql) AS sqls,
  COUNTIF(ganado) AS ganados, ROUND(SUM(nmrr)) AS nmrr
FROM b, UNNEST([
  IF(f BETWEEN '2025-01-01' AND '2025-03-31', 'Q1 2025', NULL),
  IF(f BETWEEN '2026-01-01' AND '2026-03-31', 'Q1 2026', NULL),
  IF(f BETWEEN '2026-01-01' AND '2026-09-30', '2026 ene-sep', NULL)]) AS periodo
WHERE periodo IS NOT NULL AND palanca != 'resto de pauta'
GROUP BY 1, 2 ORDER BY 1, 2;

-- 11f. Gasto de pauta por plataforma (Q1 2025, Q1 2026 y promedio mensual may–nov 2026).
-- Resultado: Google $404,572 · $657,840 · $215,207/mes; Meta $72,258 · $110,303 · $40,252/mes;
-- Microsoft $74,270 · $94,503 · $24,040/mes; LinkedIn sin gasto hasta el 2026-11-24 ($389/mes en el promedio).
SELECT platform_ads,
  ROUND(SUM(IF(date BETWEEN '2025-01-01' AND '2025-03-31', spend, 0))) AS q1_2025,
  ROUND(SUM(IF(date BETWEEN '2026-01-01' AND '2026-03-31', spend, 0))) AS q1_2026,
  ROUND(SUM(IF(date BETWEEN '2026-05-01' AND '2026-11-30', spend, 0)) / 7) AS mes_may_nov_2026,
  MIN(date) AS desde
FROM `marketing-digital-499918.ads_spend.ads_spend_daily`
GROUP BY 1;
