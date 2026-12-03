# 02 · Búsqueda orgánica: menos visibilidad, sobre todo en el blog

Fuente: `sql/02_search_console.sql` · Search Console de https://www.lapzo.com/ ·
hay datos desde el 2025-08-02.

## Mismo periodo año contra año (2 ago – 30 nov)

| | 2025 | 2026 | Δ |
|---|---:|---:|---:|
| Clics | 62,358 | 30,461 | −51% |
| Impresiones | 4.09 M | 2.25 M | −45% |
| CTR | 1.52% | 1.35% | −11% |
| Posición promedio | 10.2 | 9.0 | mejora |

## Serie mensual (impresiones · clics)

| Mes | Impresiones | Clics |
|---|---:|---:|
| 2025-11 | 1,136,252 | 15,652 |
| 2026-01 | 1,261,751 | 15,912 |
| 2026-03 | **1,482,669** (máximo) | 16,464 |
| 2026-05 | 1,095,537 | 13,343 |
| 2026-07 | 730,908 | 9,922 |
| 2026-09 | 710,271 | 9,698 |
| 2026-11 | **382,467** | **5,228** |

De marzo a noviembre de 2026: impresiones −74%, clics −68%. Noviembre 2026 contra noviembre 2025:
impresiones −66%, clics −67%. **Hasta marzo de 2026 el orgánico crecía.** La caída empieza
en abril y se acelera desde octubre.

## ¿Dónde se pierde? (consultas con detalle, marzo → noviembre 2026)

| Segmento | Clics mar | Clics nov | Δ | Posición mar → nov | Páginas con tráfico |
|---|---:|---:|---:|---|---|
| Blog, consultas sin marca | 4,229 | 1,128 | **−73%** | 9.0 → 12.8 | 251 → 374 |
| Sitio, consultas sin marca | 212 | 125 | −41% | 14.9 → 11.9 | 45 → 45 |
| Sitio, consultas de marca ("lapzo") | 1,188 | 844 | −29% | 5.7 → 6.1 | 36 → 39 |

(La tabla de consultas omite las búsquedas anonimizadas, por eso suma menos que el total del sitio.)

## Lectura

1. **El golpe está en el blog informativo.** Publicamos más (de 251 a 374 páginas con tráfico),
   pero recibimos 73% menos clics y bajamos de posición 9 a 12.8. Este tipo de consulta
   ("qué es", "cómo hacer", plantillas) es la que más contestan directamente los resúmenes con IA
   de los buscadores y los asistentes, así que la gente ya no da clic.
2. **También caen las búsquedas de marca** (−29% en clics y −26% en impresiones desde marzo).
   Menos gente busca "Lapzo" por nombre. Eso es conocimiento de marca, no SEO técnico.
3. **Hay que descartar una causa técnica** (indexación, cambios de plantilla o migración en el
   sitio, actualizaciones de algoritmo) antes de atribuirlo todo a la IA. Ver pendientes en `HANDOFF.md`.

## Implicación

Más contenido de blog para buscadores tradicionales no revierte esto. Lo que sí ayuda:
- Visibilidad en respuestas de IA (GEO/AEO): contenido citado por ChatGPT, Gemini y los resúmenes
  con IA de Google, datos propios, comparativas y páginas de producto claras.
- Una auditoría técnica puntual para descartar o corregir la pérdida de posiciones.
- Construir búsqueda de marca: hacer que más gente busque "Lapzo".
