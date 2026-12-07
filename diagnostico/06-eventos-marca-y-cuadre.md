# 06 · Eventos y marca, cuadre con Cohorts y proyección del primer trimestre de 2027

Fuente: `sql/08_cuadre_cohorts.sql`, `sql/08b_cohorts_por_canal.ts`, `sql/09_eventos_webinars_marca.sql`,
`sql/10_proyeccion_q1_2027.sql`. Corte: 2026-12-06.

## Cifras al 6 de diciembre (cambian contra el 4 de diciembre)

HubSpot movió un negocio a «Ganado» después del 4 de diciembre: Gran Chapur ($22.5k de NMRR, lead del
14 de septiembre, origen no pagado). Con eso, en las cohortes de enero a septiembre:

| | Al 4 dic | Al 6 dic |
|---|---:|---:|
| Ganados no pagados 2026 | 5 | **6** |
| NMRR no pagado 2026 | $102.8k | **$125.3k** (−55% contra 2025) |
| SQL no pagado → ganado 2026 | 4.1% | **4.9%** (2025: 10.7%) |
| NMRR nuevo total 2025 → 2026 (con outbound) | $770k → $506k (−34%) | **$777.5k → $528.5k (−32%)** |

El total ya no resta el negocio de $7.5k que se contaba en dos canales: hoy ninguno está en los dos.
`04` y `05` ya tienen las cifras nuevas.

## ¿Cuadra con Cohorts «Demos a Ganado» de Growth Central?

Sí cuentan la misma historia, pero no son la misma métrica, así que los porcentajes no se pueden comparar directamente:

| | Repo (`04`, `08`) | Cohorts (Growth Central) |
|---|---|---|
| Cohorte | Mes en que entra el lead | Mes de la demo completada |
| Denominador | Todos los SQL, con o sin demo | Demos completadas (cada empresa cuenta una vez) |
| Ganado | Hoy en «Ganado» de Field Sales | Entró a «Ganado» en los 365 días siguientes a la demo |
| Canal | Pagado contra no pagado | Ninguno (aquí lo partimos con `08b`) |

1. **Cohorts no puede comparar 2025 contra 2026.** En 2025 casi no se registraban las demos:
   sólo 32 de 131 SQL no pagados y 55 de 389 pagados tienen una demo registrada, contra 96 de 123 y
   262 de 352 en 2026. Cohorts tiene 38 demos de cohort de enero a septiembre de 2025 y 439 de 2026.
   La caída de conversión entre años sólo se puede medir con la cohorte de lead del repo.
2. **Los totales de Cohorts se reproducen exactos.** Con su propio código (`08b`) salen los mismos
   KPIs que `validar:cohorts`: 629 demos de cohort, 320 SQL y 41 ganados desde enero de 2025.
3. **El reparto por canal confirma lo que dice el repo.** Demos completadas de enero a septiembre de 2026:

| Canal (regla del reporte semanal) | Demos | Ganados | Demo → ganado |
|---|---:|---:|---:|
| Google Ads | 170 | 15 | 8.8% |
| Microsoft Ads | 38 | 2 | 5.3% |
| Meta Ads | 36 | 2 | 5.6% |
| Organic (todo lo no pagado de Marketing) | 88 | 6 | 6.8% |
| Outbound | 34 | 1 | 2.9% |
| Sin negocio asociado | 73 | 0 | — |
| **Total** | **439** | **26** | **5.9%** |

   Los 6 ganados «Organic» de Cohorts son los mismos 6 no pagados del repo, aunque no todos: Cohorts
   cuenta a Biofleming (se ganó y hoy no está en «Ganado») y no cuenta a Total Cyber-Sec ni a Gran Chapur
   (no tienen demo registrada). Las diferencias son de definición, no de datos.
4. **Ojo con la palabra «SQL».** En Cohorts, «SQL» es un negocio con demo que llegó a Lead Calificado.
   En el repo es cualquier negocio que entró a SQL. Por eso SQL → ganado da 13% para Organic en Cohorts
   y 4.9% para no pagado en el repo. **Lo que cayó es la parte de SQL no pagados que llegan a demo y a cierre.**
5. **La tasa de 4.9% está algo subestimada, pero la caída es real** (`08c`). De los 123 SQL no pagados de
   2026, 39 siguen abiertos (en 2025 eran 11). Sólo 9 están en etapas avanzadas (5 en Negociación, 4 en Propuesta
   o Calificación); 19 siguen en «Demo agendado» meses después, y conviene limpiarlos. Sobre los SQL ya decididos,
   la tasa a ganado bajó de 11.7% (14 de 120) a 7.1% (6 de 84). El PR de avance de pendientes (rama
   `claude/cool-clarke-qe8qn5`) llega a la misma conclusión con su query de etapas.

## Hipótesis: ¿la palanca que falta son los eventos y la marca?

La pusimos a prueba con cuatro preguntas.

**1. ¿Cuánto negocio ha venido de eventos?** No se puede saber: HubSpot no registra eventos como origen.
Entre 2024 y 2026 ningún negocio tiene un evento, congreso o expo como origen (`09a`). Los ganados
no pagados de 2026 (6, $125.3k) son en su mayoría negocios creados a mano en el CRM (OFFLINE: CRM_UI,
IMPORT, INTEGRATION) sin campaña registrada (`09e`). Si alguno vino de un evento o de una relación,
no quedó escrito.

**2. ¿Qué dio el único webinar medido?** El webinar del 1 de diciembre (`09b`, `09c`):
199 registros en el pipeline `[MKT] Webinars` (134 de Meta), $3,849 MXN de pauta (unos $29 por registro
de Meta), 2 en «Calificado para ventas» al 6 de diciembre. 26 registros ya tenían un negocio en Field
Sales: el webinar también llega a clientes y pipeline abierto, lo que sirve para nutrir pero no es demanda nueva.
Es temprano para medir ganados (ciclo mediano de 40 a 85 días).

**3. ¿Se cayó la marca?** Poco, comparado con todo lo demás (`09d`, Search Console):

| Clics de búsqueda | ene 26 | nov 26 | Δ | nov 25 → nov 26 |
|---|---:|---:|---:|---:|
| Con «Lapzo» (marca) | 1,019 | 850 | −17% | −20% |
| Sin marca | 4,578 | 1,252 | **−73%** | — |

La búsqueda de marca baja de forma moderada. El desplome está en la búsqueda sin marca (blog y categoría),
que es un problema de SEO e IA, no de presencia de marca en eventos.

**4. ¿Dónde se perdió el NMRR?** (enero–septiembre, 2025 → 2026, `05`)

| Palanca | Pérdida de NMRR | ¿La atiende una función de eventos y PR? |
|---|---:|---|
| Outbound | −$174k | No: es cadencia y conversión de SDR |
| Orgánico (SEO) | −$107k | No: es posición, IA y captura de leads (ver hand-over de Organic) |
| Directo, offline, referidos y otros | −$44k | **En parte**: referidos, relaciones y marca |
| Meta y Microsoft | −$20k | No |
| Google Ads | +$96k | — |

**Veredicto: la hipótesis no está probada, y tampoco descartada.** No hay datos de eventos porque
nunca se registraron. Lo que sí dicen los datos:
- Lo que una función de eventos y marca puede mover es, como máximo, la parte de «directo, offline y
  referidos»: $44k de los $249k que se perdieron (18%).
- La marca bajó 17–20%, pero el hueco grande está en outbound, en el SEO sin marca y en la conversión de
  lo no pagado.
- La forma de probarla es medir antes de invertir: dos o tres eventos y webinars con origen registrado en
  HubSpot (campaña, etapa y negocio), medidos hasta ganado durante 90 días.

## Proyección conseguible: cohortes de enero a marzo de 2027

Se multiplica el volumen del plan de 90 días por el NMRR que generó cada SQL u oportunidad (`10`):

| Escenario | Supuesto | Pauta | No pagado | Outbound | **NMRR** |
|---|---|---:|---:|---:|---:|
| Inercia | Volumen base de may–nov 2026 y tasas ene–sep 2026 | 106 SQL · $85k | 38 SQL · $38k | 20 opp · $32k | **$156k** |
| Plan | Volúmenes del plan (126 · 46 · 36) y tasas ene–sep 2026 | $101k | $47k | $57k | **$206k** |
| Plan + conversión | Plan, con el valor por SQL del 1T 2026 (pauta y outbound) y de 2025 (no pagado) | $145k | $97k | $53k | **$295k** |
| *Referencia real* | *Cohortes ene–mar 2026* | *142 SQL · $164k* | *46 SQL · $68k* | *42 opp · $61k* | ***$293k*** |

Valor por SQL usado: pauta $805 (ene–sep 2026) o $1,153 (1T 2026); no pagado $1,019 (ene–sep 2026)
o $2,110 (ene–sep 2025); outbound $1,595 (ene–sep 2026) o $1,460 (1T 2026) por oportunidad.

Lectura:
- **Meta conseguible: $206k de NMRR** en las cohortes del primer trimestre de 2027, con el gasto actual en
  medios. Sale de volumen: hacer lo que dice el plan.
- **Meta de arrastre: volver a ~$290k**, que es lo que hizo el primer trimestre de 2026. Para llegar ahí
  hace falta recuperar la conversión del lead no pagado y de la pauta, no sólo el volumen.
- Lo que más separa al plan de la meta de arrastre es lo no pagado: +$50k sólo con que sus SQL cierren como en 2025.
  Por eso revisar con Ventas los SQL no pagados perdidos es el pendiente con más retorno.

## Plan integrado de Q1 2027: por palanca y por mes

Fuente: `sql/11_embudo_q1_por_palanca.sql`. Toma los volúmenes del plan de 90 días y los reparte por canal y
por mes; cada paso usa la tasa real de ene–sep 2026 de su canal (cohortes maduras), no una meta.

| Paso del embudo | Q1 2025 | Q1 2026 | Q1 2027 (plan) |
|---|---:|---:|---:|
| Leads de marketing | 423 | 372 | 363 |
| Demos completadas | no comparable¹ | 190 | 183 |
| SQL de marketing | 138 | 188 | 172 |
| Oportunidades outbound | 45 | 42 | 36 |
| Ganados | 14 | 20 | 14.2 (esperados) |
| **NMRR nuevo** | **$330.3k** | **$293.0k** | **$221k** |

¹ En 2025 sólo 17% de los SQL tiene demo registrada (`08`); HubSpot muestra 39 en Q1 2025, que no es el dato real.
Q1 2025 incluye un negocio outbound de $100k (marzo).

Por canal (Q1 2027, `11d` y `11e`): Google 81 SQL → $84.3k · Meta 36 → $20.6k · Microsoft 9 → $2.2k ·
LinkedIn $0 (gasto desde el 24 nov 2026, sin histórico: queda como prueba) · orgánico / SEO 15 → $11.5k ·
directo, offline y referidos 25 → $29.3k · piloto de eventos 6 → $6.1k · outbound 36 oportunidades → $57.4k ·
cierre de orgánico y offline en la cohorte de marzo → +$9.8k. Por mes: $60k (ene), $70k (feb), $91k (mar).
Outbound: el motor semanal entrega hoy unos 110 contactos por semana (meta de 300 con más créditos de datos);
la conversión de contacto a oportunidad todavía no se mide, así que el forecast usa las oportunidades del plan.

**Por qué $221k y no $206k (escenario Plan de `10`):** +$5.6k porque los SQL de Microsoft pasan a Google, donde
cada SQL vale $1,041 contra $246; y +$9.8k si el cierre de los SQL de orgánico y offline de la cohorte de marzo
llega a la mitad del camino entre 2026 y 2025 ($1,564 por SQL), con la revisión con Ventas y las reglas de CRM.
«Plan + conversión» ($295k) sigue siendo el techo: exige recuperar el cierre desde enero.
