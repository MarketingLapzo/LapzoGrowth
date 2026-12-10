# 05 · Avance de pendientes (diciembre 2026)

Avance sobre los pendientes de `HANDOFF.md` con datos de BigQuery. Corte: 2026-12-04.
Queries: `sql/06_meta_plataforma_vs_hubspot.sql`, `sql/07_gsc_paginas_mar_nov.sql`,
`sql/08_sql_no_pagados_etapa.sql`.

## 1. Orgánico: las mismas páginas bajan de posición; no es indexación

Páginas con impresiones en marzo y en noviembre de 2026 (`sql/07`):

| Sección | Grupo | Páginas | Impresiones mar | Impresiones nov | Posición mar → nov |
|---|---|---:|---:|---:|---|
| Blog | En ambos meses | 167 | 641,237 | 153,426 | **8.7 → 15.6** |
| Blog | Sólo en marzo | 85 | 18,291 | 0 | 19.3 → — |
| Blog | Nuevas en noviembre | 222 | 0 | 68,465 | — → 6.6 |
| Sitio | En ambos meses | 28 | 15,401 | 14,919 | 9.9 → 7.8 |
| Sitio | Sólo en marzo | 23 | 8,539 | 0 | 6.5 → — |
| Sitio | Nuevas en noviembre | 28 | 0 | 4,028 | — → 10.0 |

**Lectura.**
- La caída está en las **167 páginas del blog que siguen apareciendo**: pierden 76% de sus
  impresiones y bajan de posición 8.7 a 15.6. Las URLs que desaparecieron aportaban sólo 18k
  impresiones. **No es un problema de indexación ni de URLs perdidas**: es pérdida de ranking de
  las mismas páginas.
- Las páginas del sitio (producto, marca) se mantienen: impresiones estables y la posición mejora (9.9 → 7.8).
- Eso apunta a una pérdida de ranking del contenido informativo (actualizaciones del algoritmo,
  competencia o respuestas con IA), no a una falla técnica general del sitio. Falta confirmar
  en Search Console (cobertura, Core Web Vitals) y con las fechas de actualizaciones de Google
  qué semana empieza la caída.

## 2. Meta: parte de la caída de leads ocurre entre Meta y HubSpot

Por trimestre (`sql/06`). "Leads Meta" es lo que reporta la plataforma; "Leads HubSpot" son
los negocios de social pagado (sin LinkedIn) en HubSpot.

| Trimestre | Clics al enlace | Leads Meta | Leads HubSpot | Lead por clic (Meta) | HubSpot / Meta |
|---|---:|---:|---:|---:|---:|
| 2025-T1 | 2,278 | 124 | 101 | 5.44% | 81% |
| 2025-T2 | 3,131 | 131 | 107 | 4.18% | 82% |
| 2025-T3 | 11,100 | 371 | 102 | 3.34% | 27% |
| 2025-T4 | 7,059 | 96 | 90 | 1.36% | 94% |
| 2026-T1 | 7,272 | 72 | 73 | 0.99% | 101% |
| 2026-T2 | 7,188 | 113 | 80 | 1.57% | 71% |
| 2026-T3 | 4,184 | 152 | 56 | 3.63% | 37% |
| 2026-T4 (oct–nov) | 5,042 | 296 | 56 | 5.87% | **19%** |

Todas las campañas con gasto optimizan a `OFFSITE_CONVERSIONS`.

**Lectura.**
- La proporción de leads de Meta que llegan a HubSpot cambia mucho por trimestre (de 19% a 101%).
  Desde el tercer trimestre de 2026, Meta reporta cada vez más leads y HubSpot no los recibe.
  Puede ser que el evento de conversión cuente algo distinto a un formulario enviado, que haya
  formularios nativos sin sincronizar o duplicados. **Hay que revisarlo antes de cambiar la
  creatividad**, porque la plataforma está optimizando hacia ese evento.
- La caída de 29% en leads de Meta en HubSpot (2025 → 2026) mezcla dos cosas: la conversión
  del tráfico y lo que se pierde entre Meta y HubSpot. Con estos datos no se pueden separar del todo.

## 3. SQL no pagados: muchos siguen abiertos

Cohortes de enero–septiembre, etapa actual (`sql/08`):

| Etapa actual | 2025 | 2026 |
|---|---:|---:|
| Ganado | 14 | 6 |
| Perdido | 86 | 42 |
| Descalificado (dos etapas) | 20 | 35 |
| Nurture / Nurturing | 10 | 6 |
| Abiertos: Demo agendado | 1 | 19 |
| Abiertos: Negociación, Propuesta enviada, Cierre | 0 | 10 |
| Abiertos: No show/Reagendar, Calificación | 0 | 5 |

**Lectura.**
- En 2026, **34 de los 123 SQL no pagados siguen abiertos** (en 2025, sólo 1). Hay 10 en
  negociación, propuesta o cierre. La tasa de cierre de 4.9% está subestimada: la cohorte
  2026 no ha terminado de cerrar, aunque tenga la misma antigüedad que se usó para considerarla madura.
- Hay 19 negocios en "Demo agendado" con leads de enero a septiembre: o la etapa no se actualiza
  o el seguimiento se detuvo. Es lo primero que hay que revisar con Ventas.
- Los descalificados suben de 20 a 35: más SQL no pagados que no tienen el perfil. Conviene
  revisar los criterios de SQL con Ventas.

## Pendientes que siguen abiertos

- Búsquedas de la categoría en México (Google Trends o Semrush): no hay fuente en BigQuery.
- Línea base de visibilidad en IA: requiere hacer las 30 preguntas en cada asistente.
- Cuadrar cifras contra el reporte semanal: requiere acceso a `mkt-data-pipelines`.
