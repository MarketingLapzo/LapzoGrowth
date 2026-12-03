# 01 · Demanda por canal, 2024–2026

Fuente: `sql/01_sql_por_canal_anual.sql` · enero–noviembre de cada año · cohorte por fecha de lead.
Corte: 2026-12-03.

## SQL por canal (enero–noviembre)

| Canal | 2024 | 2025 | 2026 | Δ 2024→2026 |
|---|---:|---:|---:|---:|
| Google Ads | 344 | 301 | 258 | −25% |
| Meta Ads | 125 | 120 | 102 | −18% |
| Microsoft Ads | n/d¹ | 81 | 70 | −14% (vs 2025) |
| Orgánico (SEO) | 89 | 61 | 49 | **−45%** |
| Directo | 58 | 34 | 37 | −36% |
| Offline / manual | 89 | 57 | 47 | −47% |
| **Total²** | **~750** | **~655** | **~563** | **−25%** |

¹ En 2024 Microsoft Ads no aparece como canal propio en `deal_source_channel`.
² Sin LinkedIn 2024: 2,245 leads y sólo 25 SQL (formularios de lead-gen de baja calidad).

## Leads por canal (enero–noviembre)

| Canal | 2024 | 2025 | 2026 |
|---|---:|---:|---:|
| Google Ads | 755 | 621 | 514 |
| Meta Ads | 474 | 370 | 262 |
| Microsoft Ads | n/d | 192 | 141 |
| Orgánico (SEO) | 263 | 171 | 105 |
| Directo | 132 | 99 | 98 |
| Offline / manual | 146 | 74 | 101 |

## Lectura

1. **La caída es en todos los canales**, pagados y no pagados. No es un canal mal operado,
   es una contracción general de la demanda que entra por el sitio.
2. **Lo que más cae es lo no pagado**: orgánico, directo y offline. Ver `02-seo-busqueda-ia.md`
   y `04-funnel-a-ingresos.md`.
3. **La calidad se sostiene**: la tasa de lead a SQL de Google Ads pasó de 46% (2024) a 50% (2026).
   Caen los volúmenes, no la calidad del lead.
