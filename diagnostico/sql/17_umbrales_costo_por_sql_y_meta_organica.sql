-- 17. Umbrales de costo por SQL y meta de SQL orgánicos con la definición de Finanzas (corte 9 dic 2026).
-- Responde: ¿cuánto cuesta un SQL de Field Sales por canal y por campaña?, ¿qué umbral se puede proyectar con
-- optimizaciones? y ¿con qué definición sale cada meta de SQL orgánicos (1.3, 2, 4, 6)?
-- SQL = hs_deals_raw.date_entered_field_sales_sql (hora CDMX), contado por mes de esa fecha.
-- Gasto = ads_spend.ads_spend_daily (canal) y ads_spend_by_ad (campaña), MXN.
--
-- Resultados
-- 17a. Costo por SQL por canal (gasto / SQL de Field Sales del mismo periodo):
--   Google     2025 ene–nov $9.3k (217) · 2026 ene–nov $15.3k (151) · may–nov 2026 $18.6k (81) · mejor trimestre 2026 $12.0k
--   Meta       2025 $4.4k (86) · 2026 $13.5k (31) · may–nov 2026 $17.6k (16) · mejor trimestre 2026 $8.5k
--   Microsoft  2025 $5.7k (53) · 2026 $8.6k (33) · may–nov 2026 $9.3k (18) · mejor trimestre 2026 $6.5k
--   Pauta      2025 $7.6k (356) · 2026 $14.0k (215) · may–nov 2026 $17.0k (115)
-- 17b. Por campaña, jun–nov 2026 (campaña de HubSpot hs_analytics_source_data_1 ↔ campaña de la plataforma):
--   Google: A_Marca $109k / 14 = $7.8k · A_V1/P1 Capacitación $91k / 9 = $10.1k (pausada desde el 30-sep)
--           · Evaluaciones $131k / 8 = $16.4k (pausada desde el 30-sep) · A_Aprendizaje 2.0 $489k / 22 = $22.2k
--           · 03 $228k / 9 = $25.3k · 02 $243k / 6 = $40.4k · total Google ≈ $1,344k / 70 = $19.2k
--   Microsoft: A_Lapzo_Evaluaciones $36k / 7 = $5.2k · A_Aprendizaje 2.0 $82k / 7 = $11.7k · total $148k / 15 = $9.9k
-- 17c. SQL orgánicos (deal_source_channel = ORGANIC_SEARCH) por definición:
--   Finanzas, canal Marketing: 2025 ene–nov 48 (4.4 al mes) · may–nov 2025 35 (5.0) · 2026 ene–nov 21 (1.9)
--                              · may–nov 2026 10 (1.4) · sep–nov 2026 6 (2.0)
--   Cohorts (v_deal_channel.date_entered_sql): may–nov 2026 105 (15 al mes) · 2025 ene–nov 55
--   El deck usa 1.3 al mes (16b); 17c da 1.4 (un negocio de diferencia, causa sin revisar).
--   «Hoy 4» (JD y plan viejo) no coincide con ninguna medida de 2026; se parece al nivel de 2025 con la definición de Finanzas (4.4).

-- 17a
WITH s AS (
  SELECT FORMAT_DATE('%Y-%m', DATE(r.date_entered_field_sales_sql, 'America/Mexico_City')) m,
    CASE WHEN d.deal_source_channel = 'Google Ads' THEN 'google'
         WHEN d.hs_analytics_source = 'PAID_SOCIAL' AND LOWER(IFNULL(d.hs_analytics_source_data_1,'')) LIKE '%linkedin%' THEN 'linkedin'
         WHEN d.hs_analytics_source = 'PAID_SOCIAL' THEN 'meta'
         WHEN d.deal_source_channel = 'Microsoft Ads' THEN 'microsoft' END c,
    IFNULL(r.nmrr, IFNULL(r.amount,0)/12) n
  FROM `marketing-digital-499918.hubspot.hs_deals_raw` r
  JOIN `marketing-digital-499918.hubspot.v_deal_channel` d ON d.deal_id = r.deal_id
  WHERE r.date_entered_field_sales_sql IS NOT NULL AND r.channel_demand = 'Marketing'
    AND DATE(r.date_entered_field_sales_sql, 'America/Mexico_City') BETWEEN '2025-01-01' AND '2026-11-30'),
g AS (
  SELECT FORMAT_DATE('%Y-%m', date) m,
    CASE WHEN platform_ads LIKE '%google%' THEN 'google' WHEN platform_ads LIKE '%meta%' OR platform_ads LIKE '%facebook%' THEN 'meta'
         WHEN platform_ads LIKE '%microsoft%' OR platform_ads LIKE '%bing%' THEN 'microsoft' WHEN platform_ads LIKE '%linkedin%' THEN 'linkedin' ELSE platform_ads END c,
    SUM(spend) sp
  FROM `marketing-digital-499918.ads_spend.ads_spend_daily` WHERE date BETWEEN '2025-01-01' AND '2026-11-30' GROUP BY 1,2)
SELECT g.c, g.m, ROUND(g.sp) gasto, COUNT(s.c) sql_fin, ROUND(SUM(s.n)) valor
FROM g LEFT JOIN s ON s.m = g.m AND s.c = g.c
GROUP BY 1,2,3 ORDER BY 1,2;

-- 17b (SQL por campaña de HubSpot)
SELECT d.deal_source_channel ch, LOWER(d.hs_analytics_source_data_1) campana, COUNT(*) sql_fin,
  ROUND(SUM(IFNULL(r.nmrr, IFNULL(r.amount,0)/12))) valor
FROM `marketing-digital-499918.hubspot.hs_deals_raw` r JOIN `marketing-digital-499918.hubspot.v_deal_channel` d ON d.deal_id = r.deal_id
WHERE r.channel_demand = 'Marketing' AND d.deal_source_channel IN ('Google Ads','Microsoft Ads')
  AND DATE(r.date_entered_field_sales_sql,'America/Mexico_City') BETWEEN '2026-06-01' AND '2026-11-30'
GROUP BY 1,2 ORDER BY 1, sql_fin DESC;

-- 17b (gasto por campaña de la plataforma)
SELECT platform_ads, campaign_name, ROUND(SUM(spend)) gasto, MIN(date) desde, MAX(date) hasta
FROM `marketing-digital-499918.ads_spend.ads_spend_by_ad`
WHERE date BETWEEN '2026-06-01' AND '2026-11-30' AND (platform_ads LIKE '%google%' OR platform_ads LIKE '%microsoft%')
GROUP BY 1,2 ORDER BY 1, gasto DESC;

-- 17c
WITH b AS (
 SELECT d.deal_source_channel ch, r.channel_demand cd,
   DATE(r.date_entered_field_sales_sql,'America/Mexico_City') fs, DATE(d.date_entered_sql,'America/Mexico_City') old
 FROM `marketing-digital-499918.hubspot.v_deal_channel` d LEFT JOIN `marketing-digital-499918.hubspot.hs_deals_raw` r ON r.deal_id = d.deal_id),
per AS (SELECT * FROM UNNEST([STRUCT('2025 ene-nov' AS p, DATE '2025-01-01' AS d0, DATE '2025-11-30' AS d1),
  STRUCT('2025 may-nov', DATE '2025-05-01', DATE '2025-11-30'), STRUCT('2026 ene-nov', DATE '2026-01-01', DATE '2026-11-30'),
  STRUCT('2026 may-nov', DATE '2026-05-01', DATE '2026-11-30'), STRUCT('2026 sep-nov', DATE '2026-09-01', DATE '2026-11-30'),
  STRUCT('2024 ene-dic', DATE '2024-01-01', DATE '2024-12-31')]))
SELECT p, DATE_DIFF(d1,d0,MONTH)+1 meses,
 COUNTIF(ch='ORGANIC_SEARCH' AND fs BETWEEN d0 AND d1) org_fin,
 COUNTIF(ch='ORGANIC_SEARCH' AND cd='Marketing' AND fs BETWEEN d0 AND d1) org_fin_mkt,
 COUNTIF(ch='ORGANIC_SEARCH' AND old BETWEEN d0 AND d1) org_cohorts
FROM b CROSS JOIN per GROUP BY p, d0, d1 ORDER BY p;
