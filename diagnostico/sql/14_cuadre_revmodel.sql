-- Cuadre de HubSpot contra el RevModel de Finanzas (reports.finanzas_metricas, «Real» de finanzas.lapzo.com).
-- Responde: ¿por qué el cuadro 1 del reporte ($777.5k en 2025) no coincide con los Bookings de Finanzas ($1.41M)?
--
-- Finanzas cuenta NMRR por MES DE CIERRE y lo reparte en Marketing, Outbound y Partners.
-- El cuadro 1 (04, 07, 12) cuenta NMRR por COHORTE DE LEAD de ene–sep, sin Partners. Son preguntas distintas:
--   cohorte = «¿cuánto cerraron los leads que entraron en ene–sep?» (sirve para conversión y canal);
--   cierre  = «¿cuánto vendimos en el año?» (es el número de Finanzas y el que usa Dirección).
--
-- 14a. Finanzas por año (corte nov 2026; Finanzas cierra octubre, noviembre es preliminar):
--                       Bookings    Marketing   Outbound   Partners   SQL mkt  SQL out  Costo mkt+out   Clientes nuevos
--   2025 completo     $1,407,906    $895,475   $362,792   $149,639     574      191     $6,258,539        101
--   2025 ene–nov      $1,221,199    $741,277   $333,292   $146,630     539      183     $5,742,256         84
--   2026 ene–nov        $997,260    $623,290   $289,207    $84,763     296       89     $4,769,428 (ene–sep) 89
--   Cambio ene–nov         −18%        −16%       −13%       −42%     −45%     −51%
--   Costo por SQL: 2025 $8,181 ($6.26M / 765) · 2026 ene–sep $14,675 ($4.77M / 325).
--
-- 14b. HubSpot por mes de cierre (Field Sales, channel_demand = Marketing) contra Finanzas:
--   2025 completo $850,624 contra $895,475 (95%) · 2026 ene–nov $675,996 contra $623,290 (108%).
--   Mes a mes coinciden al peso en 13 de 23 meses; las diferencias son de mes de registro
--   (p. ej. un negocio de $120k: marzo 2025 en Finanzas, abril en HubSpot) o de etiqueta Marketing/Outbound.
--   Outbound 2026: Finanzas $289k incluye «Outbound / Otros» (Recovered, Referencia CEO y negocios sin canal);
--   en HubSpot los OUT… suman $163k y con esos otros $226.7k.
--
-- 14c. Marketing por canal y mes de cierre (HubSpot, Field Sales, sólo channel_demand = Marketing):
--                         2025 completo   2025 ene–nov   2026 ene–nov   cambio ene–nov
--   Google Ads               $338,763       $265,662       $367,398         +38%
--   Meta Ads                 $155,715       $146,715        $76,350         −48%
--   Microsoft Ads             $28,915        $13,875        $25,300         +82%
--   LinkedIn de pago               $0             $0        $10,000
--   Orgánico / SEO           $122,867       $111,867        $86,632         −23%
--   Directo, offline, ref.   $204,364       $141,370       $110,316         −22%
--   Total Marketing          $850,624       $679,489       $675,996          −1%
--   Pauta = 61% del NMRR de Marketing en 2025 (no 80%) y 71% en 2026.
--
-- 14d. Por qué Google 2025 da $131.8k en el cuadro 1 y $338.8k por cierre:
--   de los $338.8k cerrados en 2025, $131.8k son leads de ene–sep 2025, $117.5k de leads de oct–dic 2025,
--   $50.2k de leads de 2024 y $39.3k de negocios cuya fecha de lead HubSpot movió a 2026 (el contacto
--   volvió a convertir y new_lead_date se sobrescribió). Ese último caso también saca negocios de la cohorte 2025.
WITH w AS (
  SELECT DATE(r.closedate, 'America/Mexico_City') AS cd, IFNULL(r.nmrr, IFNULL(r.amount, 0) / 12) AS n, d.new_lead_date_cdmx AS ld,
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
  JOIN `marketing-digital-499918.hubspot.hs_stages_raw` s ON s.stage_id = r.dealstage
  JOIN `marketing-digital-499918.hubspot.hs_pipelines_raw` p ON p.pipeline_id = r.pipeline
  LEFT JOIN `marketing-digital-499918.hubspot.v_deal_channel` d ON d.deal_id = r.deal_id
  WHERE s.is_closed_won AND p.label = 'Field Sales Pipeline')
SELECT canal,
  ROUND(SUM(IF(cd BETWEEN '2025-01-01' AND '2025-12-31', n, 0))) AS cierre_2025,
  ROUND(SUM(IF(cd BETWEEN '2025-01-01' AND '2025-11-30', n, 0))) AS cierre_2025_ene_nov,
  ROUND(SUM(IF(cd BETWEEN '2026-01-01' AND '2026-11-30', n, 0))) AS cierre_2026_ene_nov,
  ROUND(SUM(IF(cd BETWEEN '2025-01-01' AND '2025-12-31' AND ld < '2025-01-01', n, 0))) AS cierre_2025_de_leads_2024
FROM w GROUP BY 1 ORDER BY 1;
-- Finanzas (14a): SELECT mes, metrica, valor FROM `marketing-digital-499918.reports.finanzas_metricas`
--   WHERE metrica IN ('Bookings','Marketing NMRR','Outbound NMRR','Partners NMRR','Marketing SQLs Plataforma',
--   'Outbound SQLs Plataforma','Costo Mkt+outbound','New Clients') ORDER BY mes;

-- 14e. Qué vende Lapzo (Field Sales, ganados con cierre ene 2025 – nov 2026; SQL desde 2025), por producto_lapzo:
--   Aprendizaje 103 ganados $1,465,340 (66% del NMRR) · Oferta de Valor 12 $267,732 · Capacitación y Desarrollo
--   Competencias 8 $164,578 · Aprendizaje Capacitación (Passdown) 12 $145,088 · TaaS 8 $94,500 ·
--   Evaluaciones y competencias 2 $39,083 · Aprendizaje Desarrollo (Passdown) 2 $32,923 · Objetivos 2 $14,250 ·
--   AI Course Builder 0. Reclutamiento aparece como módulo en 3 ganados.
--   Por segmento: Enterprise (+1000) 17 ganados $442,570 ($26k c/u) · Large (501–1000) 37 $783,461 ($21k) ·
--   Mid Market (151–500) 56 $674,643 ($12k) · Small Business (0–150) 38 $301,681 ($8k).
--   SELECT producto_lapzo, segmento, COUNT(*), SUM(IFNULL(nmrr, amount/12)) … misma base que 14c, agrupada por campo.

-- 14f. Corroboración con la API de Finanzas en vivo (finanzas.lapzo.com/api/v1, 7 dic 2026, 23:33 UTC).
--   Los tres conjuntos de la API: revenue/mensual (73 métricas «Real»), inicio/metricas (tablero) y planeacion/budget (plan 2027).
--   La API reparte NMRR sólo en Marketing, Outbound y Partners, y SQL/pipeline en Marketing y Outbound por producto
--   (Plataforma, AI Course Builder). No tiene Google, Meta, Microsoft, orgánico ni directo.
--   Las cifras en vivo coinciden al peso con reports.finanzas_metricas (14a).
--   Ene–sep (la base del cuadro 1), por mes de cierre:
--     Bookings $886,426 → $803,864 (−9%) · Marketing $551,380 → $492,782 (−11%) · Outbound $212,032 → $242,264 (+14%)
--     Partners $123,014 → $68,818 (−44%) · SQL Marketing 433 → 254 (−41%) · SQL Outbound 148 → 71 (−52%).
--
-- 14g. Definición de SQL. Finanzas cuenta date_entered_field_sales_sql por mes y channel_demand
--   (2026: 47/26/31/34/18/18/21/28/29/22/19 en HubSpot contra 49/27/31/32/17/19/23/28/28/23/19 en Finanzas).
--   El repo (04, 07, 11, 12, 13) usa date_entered_sql de v_deal_channel, una etapa anterior:
--   cohorte ene–sep 2025: 520 con date_entered_sql y 384 con Field Sales SQL; ene–sep 2026: 475 contra 231.
--   Además, el 2026-09-28 HubSpot llenó date_entered_sql en bloque a ~280 negocios viejos de Marketing.
SELECT EXTRACT(YEAR FROM d.new_lead_date_cdmx) AS anio, COUNT(*) AS leads,
  COUNTIF(d.date_entered_sql IS NOT NULL) AS sql_repo,
  COUNTIF(r.date_entered_field_sales_sql IS NOT NULL) AS sql_finanzas
FROM `marketing-digital-499918.hubspot.v_deal_channel` d
JOIN `marketing-digital-499918.hubspot.hs_deals_raw` r USING (deal_id)
WHERE EXTRACT(MONTH FROM d.new_lead_date_cdmx) <= 9 AND EXTRACT(YEAR FROM d.new_lead_date_cdmx) IN (2025, 2026)
  AND NOT (d.hs_analytics_source = 'PAID_SOCIAL' AND LOWER(IFNULL(d.hs_analytics_source_data_1, '')) LIKE '%linkedin%')
GROUP BY 1 ORDER BY 1;

-- 14h. ¿De dónde salen los números de la hoja «OKRs vs Resultados» (histórico 2025 y 2026)?
-- Totales anuales de Finanzas para SQL, demos, pipeline nuevo y costo. Resultado (corte 2026-12-07):
--   2025: Total SQLs 765 (Marketing 574 + Outbound 191) = hoja. Demos completados 633 (hoja: 960).
--         Pipeline nuevo $9,988,073 (hoja: $9,945,000 = 765 × $13,000). Costo Mkt+outbound $6,258,539
--         (hoja: $5,410,000, que excluye Dirección) → costo por SQL $8,181 vs $7,072 de la hoja.
--   2026 ene–nov: Total SQLs 389 (hoja: 420, año completo). Demos completados 108 (registro incompleto).
--         Pipeline nuevo $4,670,365 → $12,006 por SQL (hoja usa $13,000).
SELECT metrica,
  SUM(IF(mes BETWEEN '2025-01' AND '2025-12', valor, NULL)) AS y2025,
  SUM(IF(mes BETWEEN '2026-01' AND '2026-12', valor, NULL)) AS y2026
FROM `marketing-digital-499918.reports.finanzas_metricas`
WHERE fuente = 'revenue/mensual'
  AND metrica IN ('Total SQLs','Marketing SQLs Plataforma','Outbound SQLs Plataforma',
                  'Total demos completados Plataforma','Total demos completados AI Course Builder',
                  'Total new pipeline','Costo Mkt+outbound','Bookings')
GROUP BY metrica ORDER BY metrica;

-- 14i. Puente del cierre 2025 del cuadro 1 ($777.5k) a los Bookings 2025 de Finanzas ($1,407,906). Corte 2026-12-08.
--   Cuadro 1 2025: Marketing $484.1k (cohorte de leads ene–sep 2025, cerrada cuando sea) + Outbound $293.5k.
--   Marketing (channel_demand = Marketing, Field Sales, por año de cierre y cubeta de fecha de lead):
--     cohorte ene–sep 2025 cerrada en 2025 $421.6k · cerrada en 2026 $54.4k (sale) · etiqueta «Otro» $8.2k (sale)
--     + leads oct–dic 2025 cerrados en 2025 $218.3k + leads de 2024 o antes $154.7k + sin fecha de lead $56.1k
--     = HubSpot por cierre 2025 $850.6k; + $44.9k de diferencia de registro HubSpot vs Finanzas = $895.5k.
--   Outbound: $293.5k → $362.8k de Finanzas (+$69.3k: oportunidades creadas fuera de ene–sep y «Outbound / Otros»).
--   Partners: +$149.6k (no está en el cuadro 1).
--   Total: 777.5 + 411.4 + 69.3 + 149.6 = $1,407.9k.
--   2026: Marketing por cierre ene–nov $688.5k, de los cuales $194.3k vienen de leads de 2025 o antes.
--   Pipeline nuevo de Finanzas (equivalente a «NMRR de SQL»), ene–sep: $7.86M → $3.90M (−50%);
--   Marketing $5.40M → $3.06M (−43%), Outbound / Otros $2.47M → $0.84M (−66%).
WITH w AS (
  SELECT DATE(r.closedate, 'America/Mexico_City') AS cd, IFNULL(r.nmrr, IFNULL(r.amount, 0) / 12) AS n, d.new_lead_date_cdmx AS ld,
    CASE WHEN STARTS_WITH(UPPER(IFNULL(r.channel_demand, '')), 'OUT') OR r.channel_demand = 'Outbound' THEN 'Outbound'
         WHEN r.channel_demand = 'Partner' THEN 'Partner'
         WHEN r.channel_demand IS NULL OR r.channel_demand <> 'Marketing' THEN 'Otro'
         WHEN d.hs_analytics_source = 'PAID_SOCIAL' AND LOWER(IFNULL(d.hs_analytics_source_data_1, '')) LIKE '%linkedin%' THEN 'LinkedIn'
         ELSE 'Marketing' END AS g
  FROM `marketing-digital-499918.hubspot.hs_deals_raw` r
  JOIN `marketing-digital-499918.hubspot.hs_stages_raw` s ON s.stage_id = r.dealstage
  JOIN `marketing-digital-499918.hubspot.hs_pipelines_raw` p ON p.pipeline_id = r.pipeline
  LEFT JOIN `marketing-digital-499918.hubspot.v_deal_channel` d ON d.deal_id = r.deal_id
  WHERE s.is_closed_won AND p.label = 'Field Sales Pipeline')
SELECT g, yr,
  ROUND(SUM(IF(cy = yr AND ld BETWEEN DATE(yr, 1, 1) AND DATE(yr, 9, 30), n, 0))) AS lead_ene_sep_cierra_mismo_anio,
  ROUND(SUM(IF(cy > yr AND ld BETWEEN DATE(yr, 1, 1) AND DATE(yr, 9, 30), n, 0))) AS lead_ene_sep_cierra_despues,
  ROUND(SUM(IF(cy = yr AND ld BETWEEN DATE(yr, 10, 1) AND DATE(yr, 12, 31), n, 0))) AS lead_oct_dic,
  ROUND(SUM(IF(cy = yr AND ld < DATE(yr, 1, 1), n, 0))) AS lead_anios_previos,
  ROUND(SUM(IF(cy = yr AND ld IS NULL, n, 0))) AS sin_fecha_de_lead,
  ROUND(SUM(IF(cy = yr, n, 0))) AS cierre_del_anio
FROM (SELECT *, EXTRACT(YEAR FROM cd) AS cy FROM w), UNNEST([2025, 2026]) AS yr
GROUP BY 1, 2 ORDER BY 1, 2;
-- Pipeline: SELECT metrica, SUM(valor) FROM `marketing-digital-499918.reports.finanzas_metricas`
--   WHERE fuente = 'revenue/mensual' AND (metrica LIKE 'Pipeline %' OR metrica = 'Total new pipeline') … por rango de meses.

-- 14j. SQL con la definición de Finanzas (decisión del 2026-12-08), por canal, ene–sep, por mes en que entró a SQL de Field Sales.
--   Por qué el repo contaba casi el doble: de los 475 «SQL» de la cohorte ene–sep 2026 con date_entered_sql,
--   244 nunca entraron a SQL de Field Sales: 161 siguen en el pipeline «Leads Inbound» (54 descalificados, 53 con demo
--   agendada, 28 no show, 26 nurture) y 82 se descalificaron en Field Sales sin pasar por SQL.
--   Resultado (SQL · valor NMRR de esos SQL), 2025 → 2026:
--     Google Ads 173 → 133 (−23%) · $2.12M → $1.45M (−32%)     Meta Ads 64 → 24 (−63%) · $719k → $272k (−62%)
--     Microsoft Ads 44 → 28 (−36%) · $555k → $337k (−39%)       Orgánico 39 → 18 (−54%) · $598k → $279k (−53%)
--     Directo/offline/referidos 67 → 48 (−28%) · $1.14M → $738k  Outbound 150 → 61 (−59%) · $2.33M → $720k (−69%)
--   Marketing (suma de canales) 389 → 252; Finanzas 433 → 254 (2026 cuadra; 2025 HubSpot queda 10% abajo por etiqueta de canal).
WITH x AS (
  SELECT DATE(r.date_entered_field_sales_sql, 'America/Mexico_City') AS sd, IFNULL(r.nmrr, IFNULL(r.amount, 0) / 12) AS n,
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
  COUNTIF(sd BETWEEN '2025-01-01' AND '2025-09-30') AS sql_2025, COUNTIF(sd BETWEEN '2026-01-01' AND '2026-09-30') AS sql_2026,
  ROUND(SUM(IF(sd BETWEEN '2025-01-01' AND '2025-09-30', n, 0))) AS nmrr_sql_2025,
  ROUND(SUM(IF(sd BETWEEN '2026-01-01' AND '2026-09-30', n, 0))) AS nmrr_sql_2026
FROM x GROUP BY 1 ORDER BY 1;
