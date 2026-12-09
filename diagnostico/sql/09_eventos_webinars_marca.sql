-- Hipótesis: ¿hace falta una persona de Marketing & PR para eventos BTL y presencia de marca?
-- Responde cuatro preguntas. Corrida el 2026-12-06.

-- 9a. ¿Cuántos negocios de 2024–2026 tienen un evento o webinar como origen?
-- Busca la palabra en el nombre del negocio, campaña y fuente. Resultado: fuera del pipeline
-- [MKT] Webinars sólo hay coincidencias falsas (empresas llamadas «Export…», «Networking…»),
-- ninguna con origen en un evento. HubSpot no registra eventos como origen.
SELECT
  REGEXP_EXTRACT(t, r'(webinar|evento|expo|congreso|feria|summit|foro|conferencia|desayuno|amedirh|networking|stand)') AS palabra,
  EXTRACT(YEAR FROM createdate) AS anio, pipeline, COUNT(*) AS negocios,
  COUNTIF(date_entered_sql IS NOT NULL) AS sqls, ARRAY_AGG(dealname LIMIT 3) AS ejemplos
FROM (
  SELECT *, LOWER(CONCAT(IFNULL(dealname, ''), ' | ', IFNULL(campana_del_lead, ''), ' | ',
             IFNULL(hs_analytics_source_data_1, ''), ' | ', IFNULL(hs_analytics_source_data_2, ''))) AS t
  FROM `marketing-digital-499918.hubspot.hs_deals_raw`
  WHERE createdate >= '2024-01-01')
WHERE REGEXP_CONTAINS(t, r'(webinar|evento|expo|congreso|feria|summit|foro|conferencia|desayuno|amedirh|networking|stand)')
GROUP BY 1, 2, 3 ORDER BY 2, 1;

-- 9b. Pipeline [MKT] Webinars (971461226): registros del webinar del 1 de diciembre por fuente y etapa.
-- Resultado: 199 registros (134 de Meta), 2 en «Calificado para ventas»; 26 ya tenían un negocio
-- con el mismo nombre de empresa en Field Sales (clientes o pipeline abierto).
SELECT IFNULL(r.hs_analytics_source, '(vacío)') AS fuente, s.label AS etapa, COUNT(*) AS registros,
  COUNTIF(EXISTS(
    SELECT 1 FROM `marketing-digital-499918.hubspot.hs_deals_raw` f
    WHERE f.pipeline = '113675439'
      AND LOWER(SPLIT(f.dealname, ' - ')[OFFSET(0)]) = LOWER(TRIM(REGEXP_REPLACE(r.dealname, r'(?i)\s*webinar\s*$', ''))))) AS ya_en_field_sales
FROM `marketing-digital-499918.hubspot.hs_deals_raw` r
LEFT JOIN `marketing-digital-499918.hubspot.hs_stages_raw` s ON s.stage_id = r.dealstage
WHERE r.pipeline = '971461226'
GROUP BY 1, 2 ORDER BY registros DESC;

-- 9c. Gasto de pauta en webinars o eventos. Resultado: una campaña,
-- RC_Webinar1dic_Leads_MX_CBO_Nov26 (Meta), 24 nov – 5 dic 2026, $3,849 MXN, 1,982 clics.
SELECT platform_ads, campaign_name, MIN(date) AS desde, MAX(date) AS hasta,
  ROUND(SUM(spend)) AS gasto_mxn, SUM(clicks) AS clics
FROM `marketing-digital-499918.ads_spend.ads_spend_by_ad`
WHERE REGEXP_CONTAINS(LOWER(campaign_name), r'webinar|evento|jornada')
GROUP BY 1, 2 ORDER BY desde;

-- 9d. Búsqueda de marca contra búsqueda sin marca en Search Console, por mes.
-- Marca = consulta que contiene «lapz». Resultado: clics de marca ene 26 1,019 → nov 26 850 (−17%);
-- sin marca 4,578 → 1,252 (−73%). Nov 25 → nov 26: marca 1,059 → 850 (−20%).
-- (La tabla por consulta omite las búsquedas anonimizadas; por eso suma menos que gsc_site_daily.)
SELECT FORMAT_DATE('%Y-%m', date) AS mes,
  SUM(IF(REGEXP_CONTAINS(LOWER(query), r'lapz'), clicks, 0)) AS clics_marca,
  SUM(IF(NOT REGEXP_CONTAINS(LOWER(query), r'lapz'), clicks, 0)) AS clics_sin_marca
FROM `marketing-digital-499918.searchconsole.gsc_page_query_daily`
WHERE date BETWEEN '2025-08-01' AND '2026-11-30'
GROUP BY 1 ORDER BY 1;

-- 9e. Origen de los ganados no pagados (cohortes ene–sep) y fuente de sus contactos.
-- Resultado 2026: 6 ganados, 5 creados a mano en HubSpot (OFFLINE: CRM_UI, IMPORT, INTEGRATION)
-- sin campaña ni evento registrado; uno (Refaccionaria Mario García) tiene contactos de Microsoft Ads.
WITH won AS (
  SELECT d.deal_id FROM `marketing-digital-499918.hubspot.v_deal_channel` d
  JOIN `marketing-digital-499918.hubspot.hs_stages_raw` s ON s.stage_id = d.dealstage
  JOIN `marketing-digital-499918.hubspot.hs_pipelines_raw` p ON p.pipeline_id = d.pipeline
  WHERE s.is_closed_won AND p.label = 'Field Sales Pipeline'),
c AS (
  SELECT a.from_id AS deal_id,
    STRING_AGG(CONCAT(IFNULL(ct.hs_analytics_source, ''), '/', IFNULL(ct.hs_analytics_source_data_1, '')), ' ; ' LIMIT 2) AS fuente_contactos
  FROM `marketing-digital-499918.hubspot.hs_associations_raw` a
  JOIN `marketing-digital-499918.hubspot.hs_contacts_raw` ct ON ct.contact_id = a.to_id
  WHERE a.from_object_type = 'deals' AND a.to_object_type = 'contacts' GROUP BY 1)
SELECT EXTRACT(YEAR FROM d.new_lead_date_cdmx) AS anio, d.deal_source_channel, d.hs_analytics_source_data_1,
  r.dealname, ROUND(IFNULL(r.nmrr, r.amount / 12)) AS nmrr, c.fuente_contactos
FROM `marketing-digital-499918.hubspot.v_deal_channel` d
JOIN `marketing-digital-499918.hubspot.hs_deals_raw` r USING (deal_id)
JOIN won USING (deal_id) LEFT JOIN c USING (deal_id)
WHERE EXTRACT(MONTH FROM d.new_lead_date_cdmx) <= 9 AND EXTRACT(YEAR FROM d.new_lead_date_cdmx) >= 2025
  AND NOT (d.deal_source_channel IN ('Google Ads', 'Microsoft Ads') OR d.hs_analytics_source = 'PAID_SOCIAL')
ORDER BY anio, nmrr DESC;
