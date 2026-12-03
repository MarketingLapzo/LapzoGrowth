# 04 · Del lead al NMRR: el hueco está en lo no pagado

Fuente: `sql/04_funnel_a_nmrr.sql` · NMRR = propiedad `nmrr` de HubSpot (o `amount / 12` si
viene vacía), la misma regla que el reporte semanal · cohortes de lead de enero–septiembre,
para que las cohortes ya hayan tenido tiempo de cerrar (el ciclo mediano va de 33 a 85 días).

| | 2024 | 2025 | 2026 | Δ 2025→2026 |
|---|---:|---:|---:|---:|
| **Pagado** · SQL | 412 | 389 | 352 | −10% |
| Pagado · ganados | 24 | 20 | 22 | +10% |
| Pagado · NMRR | $289.0k | $207.7k | $288.7k | **+39%** |
| **No pagado** · SQL | 246 | 131 | 123 | −6% |
| No pagado · ganados | 21 | 14 | **6** | −57% |
| No pagado · NMRR | $304.8k | $276.4k | **$121.6k** | **−56%** |
| **Total NMRR** | $593.9k | $484.1k | $410.3k | −15% |

"No pagado" incluye orgánico (SEO), directo, offline y manual, referidos, email y social orgánico.

## NMRR ganado por canal no pagado (enero–noviembre)

| Canal | 2024 | 2025 | 2026 |
|---|---:|---:|---:|
| Offline / manual | $207.8k (12) | $145.5k (9) | $67.6k (4) |
| Orgánico (SEO) | $45.6k (4) | $171.8k (7) | $54.0k (2) |
| Directo | $33.9k (3) | $21.8k (3) | $0 (0) |
| Otros | $17.5k (2) | $0 | $0 |

## Lectura

1. **La pauta se sostiene en ingresos**; el NMRR que se perdió viene de los canales no pagados.
2. **Ojo con la conversión de lo no pagado.** Sus SQL caen sólo 6%, pero los ganados caen 57%:
   la tasa de SQL a ganado bajó de 10.7% a 4.9%. Las muestras son chicas (14 contra 6), pero vale
   revisarlo con Ventas: tipo de cuenta, tamaño, seguimiento y en qué etapas se pierden.
3. Lo no pagado depende de que el mercado conozca y busque a Lapzo: la marca, el boca a boca,
   los eventos, los referidos y el contenido que se comparte. Eso es lo que se debilitó.
4. Para **crecer con caja**, cada peso invertido debe recuperarse rápido. La pauta ya lo hace
   (8.6 meses). Lo siguiente es reconstruir la demanda no pagada con poco gasto en medios:
   contenido distribuido, LinkedIn orgánico, webinars, partners y referidos de clientes.

## Ticket y velocidad

- NMRR promedio por negocio ganado (enero–septiembre 2026): ~$14.7k.
- Tasa de SQL a ganado en 2026: 6.3% en pagado y 4.9% en no pagado.
- Para recuperar en 12 meses un costo de $55k/mes hacen falta de 4 a 6 negocios ganados
  adicionales al año, es decir de 65 a 100 SQL más al año (6 a 8 al mes).
