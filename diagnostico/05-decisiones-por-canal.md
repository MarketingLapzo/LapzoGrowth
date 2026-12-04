# 05 · Decisiones por canal: pauta, orgánico y outbound

Fuente: `sql/03`, `sql/05`, `sql/06_outbound_y_recovered.sql`, `sql/07_nmrr_por_plataforma.sql`.
Ganados y NMRR: cohortes enero–septiembre, ganado = hoy en «Ganado» de Field Sales.

## Dónde se perdió el NMRR (enero–septiembre, 2025 → 2026)

| Canal | 2025 | 2026 | Δ |
|---|---:|---:|---:|
| Google Ads | $131.8k | $228.0k | +$96k |
| Meta Ads | $53.9k | $40.0k | −$14k |
| Microsoft Ads | $22.0k | $15.5k | −$7k |
| Orgánico (SEO) | $142.0k | $35.2k | −$107k |
| Directo, offline, referidos y otros | $134.4k | $67.6k | −$67k |
| Outbound (por fecha de oportunidad) | $293.5k | $119.6k | −$174k |
| **Total** (un negocio de $7.5k cuenta en dos canales) | **$770k** | **$506k** | **−34%** |

Outbound 2025 incluye un negocio de $100k; sin él, outbound cae 38%.

## Pauta

| Plataforma | SQL ene–nov 2024 · 25 · 26 | Gasto ene–nov 25 → 26 | Costo por SQL | Ganados ene–sep | NMRR ene–sep | Meses para recuperar |
|---|---|---|---|---|---|---|
| Google Ads | 344 · 301 · 258 | $2.01M → $2.31M | $6.7k → $9.0k | 11 → 17 | $132k → $228k | 12.1 → 8.3 |
| Meta Ads | 125 · 120 · 103 | $382k → $419k | $3.2k → $4.1k | 6 → 2 | $54k → $40k | 5.2 → 8.6 |
| Microsoft Ads | — · 81 · 70 | $304k → $282k | $3.8k → $4.0k | 3 → 2 | $22k → $16k | 11.3 → 14.6 |

- Google genera 80% del NMRR de pauta. Desde mayo: mismo gasto (+3%), SQL 224 → 144 (−36%),
  costo por SQL $6.6k → $10.5k.
- Meta: de SQL a ganado pasó de 6.4% a 2.9%. Microsoft es la que más tarda en recuperar dos años seguidos.
- El costo por SQL premia a Meta y Microsoft, pero sus SQL cierran poco: medir también la recuperación en NMRR.
- Muestras chicas (2 a 17 ganados por plataforma).

**Decisión:** mismo gasto total. Microsoft a la mitad (~$13k/mes) hacia las mejores campañas de Google;
Meta con oferta y creatividad nuevas, medido hasta ganado; subir 15% sólo si la recuperación baja de 8 meses.

## Orgánico

- SQL orgánicos ene–nov: 89 (2024) → 61 → 49. Jun–nov: 38 (2025) → 16 (2026).
- Clics de Search Console ago–nov: 62.4k → 30.6k (−51%). Ganados ene–sep 5 → 1.
- Directo 58 → 37 SQL y offline 89 → 47 entre 2024 y 2026.

**Decisión:** proyecto SEO/IA de 90 días con salida (6 SQL orgánicos al mes y +30% de menciones en IA en marzo).

## Outbound

- Oportunidades ene–nov: 417 (2024) → 211 → 94. NMRR ene–sep $293k → $120k.
- De oportunidad a ganado: 6.6% → 10.7%.
- «Recovered»: 200 oportunidades en 2026; de 184 en ene–sep, 1 ganada.
- Motor semanal desde fin de septiembre: oct–nov 19 oportunidades (9.5/mes) contra ~5/mes en may–ago.
  Las entregas semanales no se guardan en BigQuery (sólo W39–W40), así que todavía no se mide su embudo.

**Decisión:** mantener el motor, registrar cada lote y medirlo hasta ganado; reportar «Recovered» aparte.
Meta: 15 oportunidades outbound al mes en marzo (2025: 19; may–nov 2026: 7).
