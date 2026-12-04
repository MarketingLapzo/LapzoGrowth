# Plan de 90 días · enero a marzo de 2027

**Objetivo:** recuperar primero la conversión de la pauta y después la demanda no pagada,
sin aumentar el gasto en medios (crecer con caja). Las metas se miden con las queries de
`diagnostico/sql/` y con el reporte semanal. Revisión con Dirección al cierre de cada mes.

## Metas por mes

Base: promedio mensual de mayo a noviembre de 2026 (`sql/05_serie_mensual.sql`).

| Métrica | Base | Enero | Febrero | Marzo |
|---|---:|---:|---:|---:|
| SQL de pauta al mes | 35 | 38 | 42 | **46** |
| SQL no pagados al mes | 13 | 13 | 15 | **18** |
| Leads de pauta al mes | 78 | 84 | 92 | **100** |
| Costo por SQL de pauta | $7.9k | ≤ $7.2k | ≤ $6.5k | **≤ $6.0k** |
| Oportunidades outbound al mes | 7 | 9 | 12 | **15** |
| SQL orgánicos al mes | 4 | 4 | 5 | **6** |
| Menciones de Lapzo en respuestas de IA (30 preguntas fijas) | por medir | línea base | +10% | **+30%** |

Las metas de SQL y costo por SQL asumen el mismo gasto mensual en pauta (~$275k MXN):
más SQL con el mismo gasto es lo que baja el costo por SQL.

Decisiones por canal y su respaldo: `diagnostico/05-decisiones-por-canal.md`.

## Diciembre 2026 · preparar el arranque

- Definir las capacidades que se suman en enero: conversión y creatividad, y SEO técnico/IA por proyecto.
- Definir las 30 preguntas de compra para medir la visibilidad en IA (ChatGPT, Gemini, Perplexity y Google).
- Revisar con Ventas los SQL no pagados perdidos en 2026 y acordar qué cuenta como SQL.

## Enero · arreglar la conversión

| Semana | Acción | Responsable |
|---|---|---|
| 1 | Mapa de conversión por campaña y landing (clic → lead → SQL) con BigQuery | Head de Marketing |
| 1 | Mover presupuesto de las campañas de Google con costo por SQL mayor a $9k a las mejores, sin cambiar el total (`ads-optimiza`, en dry-run y con registro) | Head de Marketing |
| 2 | 2 landings nuevas para Meta y Microsoft: diagnóstico gratuito y demo de 15 minutos | Head + Content Manager |
| 2 | Arranca la auditoría técnica SEO: indexación, cambios en el sitio desde abril de 2026 y canibalización del blog | SEO/IA |
| 3 | 3 creatividades nuevas por buyer persona en Meta | Content Manager |
| 3–4 | Pruebas A/B de landing y oferta | Conversión |
| Todo el mes | Contactar cada lead nuevo en menos de 5 minutos y medirlo; el motor outbound sigue cada viernes | Inbound SDR |
| Cierre | Revisión con Dirección contra las metas de enero | Head de Marketing |

## Febrero · escalar lo que convierte

- Apagar las landings y anuncios perdedores y pasar el presupuesto a los ganadores. *Conversión*
- Dos pruebas A/B nuevas por semana en Meta y Microsoft (oferta, formulario, creatividad). *Conversión*
- Corregir lo que encuentre la auditoría y publicar las primeras 4 páginas pensadas para la IA:
  comparativas, casos con cifras verificadas y preguntas de compradores. *SEO/IA + Content Manager*
- Primer webinar con un cliente o partner, conectado al pipeline `[MKT] Webinars`. *Content Manager*
- LinkedIn orgánico: 3 publicaciones por semana entre Dirección, clientes y marca. *Content Manager*
- Arranca el programa de referidos con Customer Success. *Head de Marketing*

## Marzo · demanda no pagada y decisión

- 4 páginas más pensadas para la IA y segunda medición de las 30 preguntas. *SEO/IA + Content Manager*
- Segundo webinar y primeros referidos en pipeline. *Content Manager + Head*
- Regla de caja: si el costo por SQL estuvo por debajo de $6.5k en febrero y marzo, subir la pauta 15% en abril. *Head de Marketing*
- Renovar o cortar el proyecto SEO/IA según sus metas. *Head de Marketing*
- Presentar a Dirección el resultado del trimestre y el plan de abril a junio. *Head de Marketing*

## Si algo se atrasa

| Riesgo | Plan B |
|---|---|
| La capacidad de conversión no está lista el 1 de febrero | Sprint creativo de 4 semanas con freelance, con el mismo presupuesto |
| Enero cierra debajo de 35 SQL de pauta | Regresar el presupuesto a las 5 campañas con mejor costo por SQL de 2026 |
| La auditoría encuentra una falla técnica grave | Corregirla antes de producir contenido nuevo |
