-- Outbound y «Recovered» en el Field Sales Pipeline, por fecha de creación de la oportunidad.
-- Responde: ¿cuántas oportunidades outbound entran al año, cuántas se ganan y cuánto NMRR traen?
-- Outbound = channel_demand que empieza con «OUT» u «Outbound» (OUT / SDE, HT, Bdev, TTLG, AIRES...).
-- Recovered = leads viejos reactivados. Casi no tienen fecha de lead, por eso no aparecen en 04.
-- Ganado = hoy en una etapa is_closed_won de Field Sales. NMRR = nmrr o amount / 12.
-- Ganados y NMRR sólo de oportunidades creadas en enero–septiembre (cohortes maduras).
WITH d AS (
  SELECT
    CASE WHEN STARTS_WITH(UPPER(IFNULL(r.channel_demand, '')), 'OUT') THEN 'Outbound'
         WHEN r.channel_demand = 'Recovered' THEN 'Recovered' ELSE 'Resto' END AS grupo,
    EXTRACT(YEAR FROM DATE(r.createdate, 'America/Mexico_City')) AS anio,
    EXTRACT(MONTH FROM DATE(r.createdate, 'America/Mexico_City')) AS mes,
    COALESCE(SAFE_CAST(r.nmrr AS FLOAT64), SAFE_CAST(r.amount AS FLOAT64) / 12) AS nmrr,
    COALESCE(s.is_closed_won, FALSE) AS ganado
  FROM `marketing-digital-499918.hubspot.hs_deals_raw` r
  JOIN `marketing-digital-499918.hubspot.hs_pipelines_raw` p ON p.pipeline_id = r.pipeline
  LEFT JOIN `marketing-digital-499918.hubspot.hs_stages_raw` s ON s.stage_id = r.dealstage
  WHERE p.label = 'Field Sales Pipeline'
    AND DATE(r.createdate, 'America/Mexico_City') BETWEEN '2024-01-01' AND '2026-11-30'
)
SELECT grupo, anio,
  COUNTIF(mes <= 11) AS oportunidades_ene_nov,
  COUNTIF(mes <= 9) AS oportunidades_ene_sep,
  COUNTIF(mes <= 9 AND ganado) AS ganados_ene_sep,
  ROUND(SUM(IF(mes <= 9 AND ganado, nmrr, 0))) AS nmrr_ene_sep
FROM d
GROUP BY 1, 2
ORDER BY 1, 2;
-- Serie mensual: cambia el SELECT final por
-- SELECT FORMAT('%d-%02d', anio, mes) AS mes, COUNT(*) FROM d WHERE grupo = 'Outbound' GROUP BY 1 ORDER BY 1;
-- Motor outbound: hs_contacts_raw.outbound_sdr y semana_de_entrega sólo tienen datos de las
-- semanas 2026-W39 y W40 (1,196 contactos); las entregas semanales posteriores no se guardan.
