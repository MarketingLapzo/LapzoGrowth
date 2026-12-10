# LapzoGrowth

Diagnóstico de la caída en generación de demanda de Lapzo (2024–2026) y plan para revertirla,
con el objetivo de negocio de **crecer con caja**.

## Contenido

| Carpeta | Qué hay |
|---|---|
| `diagnostico/` | Hallazgos por tema: demanda por canal, búsqueda orgánica e IA, eficiencia de pauta, del lead al NMRR y avance de pendientes |
| `diagnostico/sql/` | Queries reproducibles contra BigQuery (`marketing-digital-499918`) que respaldan cada cifra |
| `plan/` | Plan de 90 días con metas medibles |
| `CLAUDE.md` | Contexto para que Claude retome el trabajo |
| `HANDOFF.md` | Estado, pendientes y cómo abrir el proyecto desde otra cuenta de Claude |

## Hallazgos en una línea

La caída es transversal, pero el hueco en ingresos está en la **demanda no pagada**
(NMRR −55% contra 2025, cohortes enero–septiembre, corte 2026-12-06). La pauta, aunque más cara, sigue recuperando su inversión en 8.7 meses.
La búsqueda orgánica cayó sobre todo en el blog informativo, con un patrón compatible con que la
búsqueda se está moviendo a respuestas de IA.

## Fuentes de datos

Los datos se cargan a BigQuery con los jobs del repo `diegocuauhtemoc-lapzo/mkt-data-pipelines`
(HubSpot, Google Ads, Meta Ads, Microsoft Ads, Search Console y GA4).
