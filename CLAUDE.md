# Contexto para Claude

Proyecto del área de Marketing de Lapzo: diagnóstico de la caída en generación de demanda y
plan para revertirla. Objetivo de negocio: **crecer con caja** (cada peso invertido se recupera rápido).

## Antes de empezar
1. Lee `HANDOFF.md` (estado y pendientes) y `README.md`.
2. Lee los cuatro archivos de `diagnostico/` en orden.

## Datos
- BigQuery, proyecto `marketing-digital-499918` (us-central1). Datasets:
  - `hubspot`: `v_deal_channel`, `hs_deals_raw`, `hs_deal_stage_history_raw`, `hs_stages_raw`, `hs_pipelines_raw`
  - `ads_spend`: `ads_spend_daily`, `ads_spend_by_ad`, `ads_keyword_daily`, `ads_search_term_daily`, `meta_adset_daily`
  - `searchconsole`: `gsc_site_daily`, `gsc_page_query_daily` (desde 2025-08-02)
  - `seo`: `ga4_organic_daily` (desde 2026-01)
  - `marketing_digital`: `v_channel_performance_daily` y `v_channel_performance_monthly`
- Consulta sólo con SQL de lectura (por ejemplo, el conector de BigQuery con `execute_sql_readonly`).
- Guarda cada query nueva en `diagnostico/sql/` con un comentario que diga qué responde.

## Reglas de los números
- Leads y SQL se cuentan **por cohorte de fecha de lead** (hora CDMX).
- NMRR = propiedad `nmrr` de HubSpot o `amount / 12` si viene vacía (igual que el reporte semanal).
- Para comparar ganados entre años, usa cohortes maduras (enero–septiembre): las de los últimos
  dos meses todavía no cierran.
- Excluye LinkedIn 2024 de las comparaciones (lead-gen de baja calidad, 25 SQL de 2,245 leads).
- El gasto de pauta en BigQuery empieza en enero de 2025.
- Nunca inventes cifras ni clientes. Cada número del repo debe salir de una query.

## Qué NO va en este repo
Este repo es compartido con el equipo. No incluyas evaluaciones de personas, decisiones de
contratación ni material preparado para reuniones con Dirección.

## Git
- Trabaja en una rama y abre un pull request hacia `main`; no hagas push directo a `main`.
- Mensajes de commit en español, describiendo qué cambia.
