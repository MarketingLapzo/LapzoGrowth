# 04 · Del lead al NMRR: el hueco está en lo no pagado

Fuente: `sql/04_funnel_a_nmrr.sql` · NMRR = propiedad `nmrr` de HubSpot (o `amount / 12` si
viene vacía), la misma regla que el reporte semanal · cohortes de lead de enero–septiembre,
para que las cohortes ya hayan tenido tiempo de cerrar (el ciclo mediano va de 33 a 85 días).
Corte: 2026-12-06 (el 4 de diciembre había 5 ganados no pagados en 2026; ver `06`).

| | 2025 | 2026 | Δ |
|---|---:|---:|---:|
| **Pagado** · SQL | 389 | 352 | −10% |
| Pagado · ganados | 20 | 21 | +5% |
| Pagado · NMRR | $207.7k | $283.5k | **+36%** |
| **No pagado** · SQL | 131 | 123 | −6% |
| No pagado · ganados | 14 | **6** | −57% |
| No pagado · NMRR | $276.4k | **$125.3k** | **−55%** |
| **Total NMRR** | $484.1k | $408.9k | −16% |

**Ganado (versión validada, 2026-12-04):** el negocio está hoy en «Ganado» del Field Sales Pipeline.
Se excluyen los que se ganaron y luego se perdieron (1 en 2026), los One Shots (1 en 2026) y 2024,
porque ese año los negocios vivían en otros pipelines (Opportunity, Customer Success) y no es comparable.
Los 60 negocios del 4 de diciembre se revisaron uno por uno (el 61, Gran Chapur, entró a «Ganado» después); todos tienen NMRR capturado en HubSpot, ninguno estimado.
Sensibilidad: sin el negocio no pagado más grande de 2025 ($75.2k), la caída de lo no pagado es de −38%.
Ruido de atribución detectado: 3 negocios cuyo nombre sugiere un origen distinto al registrado en HubSpot;
no cambian la conclusión.

"No pagado" incluye orgánico (SEO), directo, offline y manual, referidos, email y social orgánico.

## Lectura

1. **La pauta se sostiene en ingresos**; el NMRR que se perdió viene de los canales no pagados.
2. **Ojo con la conversión de lo no pagado.** Sus SQL caen sólo 6%, pero los ganados caen 57%:
   la tasa de SQL a ganado bajó de 10.7% a 4.9%. Las muestras son chicas (14 contra 6), pero vale
   revisarlo con Ventas: tipo de cuenta, tamaño, seguimiento y en qué etapas se pierden.
3. Lo no pagado depende de que el mercado conozca y busque a Lapzo: la marca, el boca a boca,
   los eventos, los referidos y el contenido que se comparte. Eso es lo que se debilitó.
4. Para **crecer con caja**, cada peso invertido debe recuperarse rápido. La pauta ya lo hace
   (8.7 meses). Lo siguiente es reconstruir la demanda no pagada con poco gasto en medios:
   contenido distribuido, LinkedIn orgánico, webinars, partners y referidos de clientes.

## Ticket y velocidad

- NMRR promedio por negocio ganado (enero–septiembre 2026): ~$15.1k.
- Tasa de SQL a ganado en 2026: 6.0% en pagado y 4.9% en no pagado.
- Para recuperar en 12 meses un costo de $55k/mes hacen falta de 4 a 6 negocios ganados
  adicionales al año, es decir de 65 a 100 SQL más al año (6 a 8 al mes).
