# 03 · Pauta: más cara y con menos inventario, pero sigue pagándose

Fuente: `sql/03_pauta_por_plataforma.sql`, `sql/04_funnel_a_nmrr.sql`, `sql/05_serie_mensual.sql`.
El ETL de pauta empieza en enero de 2025: no hay gasto de 2024 en BigQuery.

## Enero–noviembre, 2025 → 2026

| Plataforma | Gasto | Impresiones | Clics | CPC | Leads | SQL |
|---|---|---|---|---|---|---|
| Google Ads | $2.01M → $2.31M (+15%) | 924k → 639k (**−31%**) | 58.7k → 55.8k (−5%) | $34 → $41 (+21%) | 621 → 514 | 301 → 258 |
| Meta Ads | $382k → $419k (+10%) | 2.16M → 2.21M | 31.2k → 33.9k (+9%) | $12.2 → $12.3 | 370 → 262 (**−29%**) | 120 → 102 |
| Microsoft Ads | $304k → $282k (−7%) | 814k → 1.77M (×2.2) | 16.7k → 18.7k (+12%) | $18 → $15 | 192 → 141 (−27%) | 81 → 70 |
| **Total** | **$2.70M → $3.01M (+12%)** | | | | | **502 → 430 (−14%)** |

Costo por SQL pagado: **$5.4k → $7.0k MXN (+30%)**.

## Lectura por plataforma

- **Google Ads**: hay 31% menos impresiones con más presupuesto y el clic cuesta 21% más.
  Hay menos búsquedas de la categoría y más competencia por ellas, el mismo patrón que en orgánico.
- **Meta y Microsoft**: los clics suben, pero los leads caen entre 27% y 29%. El tráfico llega y no convierte.
  Ahí el problema es de **mensaje, creatividad y landing**, no de segmentación ni de puja.

## Lo que sí funciona: la pauta en ingresos

Cohortes maduras (leads de enero–septiembre):

| | 2025 | 2026 |
|---|---:|---:|
| Gasto de pauta | $2.12M | $2.47M |
| Negocios ganados de pauta | 20 | 21 |
| NMRR ganado de pauta | $207.7k | **$283.5k (+36%)** |
| Meses de NMRR para recuperar el gasto en medios | 10.2 | **8.7** |

Con menos SQL, la pauta genera **más NMRR que en 2025** y recupera su gasto más rápido. (Ganado = hoy en «Ganado» de Field Sales; ver `04`.)
La operación de pauta (presupuesto, ritmo de gasto, optimización con trazabilidad) ya está
instrumentada en `mkt-data-pipelines`.

## Implicación

El margen de mejora en pauta está en **conversión** (creatividad, ofertas, landings, pruebas A/B),
no en la gestión técnica de campañas. Subir presupuesto en Google rinde cada vez menos porque
el inventario se está reduciendo.
