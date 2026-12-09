# Handoff

Estado al 2026-12-09.

## Hecho
- [x] Diagnóstico de demanda por canal 2024–2026 (`diagnostico/01`)
- [x] Search Console: caída del blog informativo y de la búsqueda de marca (`diagnostico/02`)
- [x] Eficiencia de pauta por plataforma y recuperación en NMRR (`diagnostico/03`)
- [x] Del lead al NMRR, pagado contra no pagado (`diagnostico/04`)
- [x] Plan de 90 días con metas (`plan/plan-90-dias.md`)
- [x] Queries reproducibles en `diagnostico/sql/`
- [x] Decisiones por canal con outbound y «Recovered» (`diagnostico/05`, `sql/06`, `sql/07`)
- [x] Validación de ganados (2026-12-04): sólo «Ganado» actual de Field Sales, revisados uno por uno
- [x] Corte 2026-12-06: Gran Chapur entró a «Ganado»; `04`, `05` y README actualizados (NMRR −32%)
- [x] Cuadre con Cohorts «Demos a Ganado» de Growth Central y reparto por canal (`06`, `sql/08`, `sql/08b`)
- [x] Hipótesis de eventos y marca: sin datos de eventos en HubSpot; marca −17%, sin marca −73% (`06`, `sql/09`)
- [x] Proyección de NMRR de las cohortes ene–mar 2027: inercia $156k, plan $206k, plan + conversión $295k (`06`, `sql/10`)
- [x] Mapa de automatización de Growth Marketing (`assets/mapa-automatizacion/`): 70% promedio en 8 frentes.
      Los % son estimaciones de Gestión Growth Marketing, sin validar ni respaldo en una query (procesos de Cloud Scheduler y reportes
      de cada frente). Estrategia agregó a Medición del funnel el paso «Origen Evento y Webinar en el CRM»
      (0 negocios con evento como origen, `sql/09` 9a): Medición baja de 50% a 42% y el promedio de 71% a 70%.

- [x] Arquitectura de agentes (`assets/mapa-automatizacion/agentes.py` → `Arquitectura-agentes-Growth-Marketing.png`):
      fuentes → chat madre que orquesta 19 agentes de Claude Code (sesiones al 7 dic; hay más desde entonces) → servicios compartidos → salidas → validación
      humana, más infraestructura (`growth-marketing-os/infra.md`) y gobernanza. Toma los % de `mapa.py`.

- [x] ~~Plan integrado de Q1 2027 por palanca y por mes (`06`, `sql/11`): $221k de NMRR esperado contra $293k de
      Q1 2026 y $330k de Q1 2025; techo de $295k si el cierre se recupera desde enero.~~ Sustituido el 8 dic por la versión con el SQL de Finanzas.
- [x] **Meta oficial Q1 2027: $208k** (decisión de Diego, 9 dic): forecast con el SQL de Finanzas (`sql/16`, 16g), techo $240k,
      inercia $140k. El cuadro 1 del deck va por mes de cierre con Finanzas; el ajuste de registro HubSpot contra Finanzas
      (−$114k en el cambio 2025→2026) sigue sin explicar. `plan/plan-90-dias.md` ya está alineado a $208k.
- [x] Avance de pendientes: orgánico por página, Meta contra HubSpot y etapa de los SQL no pagados (`diagnostico/05`)

## Cómo regenerar el mapa de automatización
(Para la arquitectura de agentes, mismos pasos con `agentes.py`, `agentes.html`, `--window-size=1800,1500`
y salida `Arquitectura-agentes-Growth-Marketing.png`. Si se abre o cierra un subchat, actualiza la lista en
`agentes.py` y el número de agentes del subtítulo.)
1. Edita los pasos y su estado en `assets/mapa-automatizacion/mapa.py` (1 = corre solo, 0.5 = parcial o
   con un clic de aprobación, 0 = pendiente). El % de cada frente es el promedio de sus pasos.
2. Desde esa carpeta: `python3 mapa.py` (genera `mapa.html`, que no se sube al repo).
3. Toma la captura con Chrome sin ventana:
   `"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" --headless=new --disable-gpu --hide-scrollbars --force-device-scale-factor=2 --window-size=1800,1400 --virtual-time-budget=5000 --screenshot=raw.png "file://$PWD/mapa.html"`
4. Recorta `raw.png` al alto del contenido (más 80 px de margen) y guárdalo como
   `Mapa-automatizacion-Growth-Marketing.png` (3600 px de ancho). Con PIL: busca la última fila que no es del
   color de fondo `#F7F4FC`. Borra `raw.png`.

## Pendientes
- [ ] **Instrumentar el motor outbound**: guardar cada lote semanal (semana y SDR) en BigQuery y medir lote → reunión → oportunidad → ganado.
- [ ] **Causa técnica del orgánico**: la diagnosticó el frente Organic (repo organic-content, 6 dic):
      se perdieron las posiciones 1–3 de abril a agosto, los recursos se descargan sin formulario desde
      el 25 de septiembre (contactos orgánicos de 75 a 25 al mes) y 122 redirecciones dan 404.
      Aquí sólo falta medir el efecto de sus correcciones en SQL orgánicos.
      Avance previo (`diagnostico/05`): no es indexación. Las mismas 167 páginas del blog pierden 76% de
      impresiones y bajan de posición 8.7 a 15.6. Falta ubicar la semana en que empieza y cruzarla con las
      actualizaciones de Google y con los cambios del sitio.
- [ ] **Búsquedas de la categoría en México** (Google Trends o Semrush): ¿cae la demanda total
      de "LMS", "plataforma de capacitación", "evaluación de desempeño"?
- [ ] **Línea base de visibilidad en IA**: la arma el subchat «SEO y LLMs» (Apify y el AEO de HubSpot).
      Aquí sólo se usa su tabla para la meta de +30% de menciones.
      Alcance: 30 preguntas de compra en ChatGPT, Gemini, Perplexity y los resúmenes de Google;
      registrar si citan a Lapzo y a qué competidores.
- [ ] **SQL no pagados perdidos en 2026**: revisarlos con Ventas (Diego con Ventas, 20 dic). Con el SQL de Finanzas la tasa
      a ganado de orgánico y offline va de 13.5% a 10.0% (antes se leía 10.7% → 4.9% por la definición vieja); la palanca
      vale +$2.3k en Q1 (`sql/16`, 16f y 16g), no +$50k.
      Avance previo con la definición anterior de SQL (`diagnostico/05`): 34 de 123 siguen abiertos,
      19 de ellos en "Demo agendado". Revisar si están activos y por qué subieron los descalificados (20 → 35).
- [ ] **Meta contra HubSpot** (avance en `diagnostico/05`): en oct–nov 2026 sólo 19% de los leads que
      reporta Meta llegan a HubSpot. Revisar el evento de conversión y los formularios antes de
      cambiar la creatividad.
- [ ] **Umbrales de costo por SQL por canal** con la definición de Finanzas: propuesta en revisión con Diego.
- [ ] **Explicar con Finanzas los −$114k** de ajuste de registro HubSpot contra Finanzas (mes o etiqueta distinta).
- [ ] **Conversión por landing** en Meta y Microsoft: cruzar `ads_spend_by_ad` con los leads de HubSpot
      (los negocios no traen el ID del anuncio; hace falta UTM o `campana_del_lead` consistente).
- [ ] **Registrar el origen «Evento» y «Webinar» en HubSpot** (CRM, 15 dic; campaña y negocio) antes de cualquier evento,
      para poder medir la palanca hasta ganado. Medir el webinar del 1 de diciembre a 90 días (199 registros, 2 calificados).
- [ ] **Registrar siempre la demo** en HubSpot: en 2025 sólo 17% de los SQL (87 de 520) tienen una demo registrada.
- [ ] **Cuadrar cifras** contra el reporte semanal (`mkt-data-pipelines/reports`), que excluye
      pruebas, clientes y duplicados de empresa.

## Cómo abrir este proyecto desde otra cuenta de Claude
1. En la otra cuenta, entra a claude.ai → Settings → Connectors y conecta GitHub con un usuario
   que tenga acceso a la organización `MarketingLapzo`.
2. Si Claude no ve el repo, instala la Claude GitHub App en `MarketingLapzo/LapzoGrowth`:
   https://github.com/apps/claude/installations/select_target (lo hace un owner de la organización).
3. Abre claude.ai/code, crea una sesión nueva y selecciona `MarketingLapzo/LapzoGrowth`.
4. Primer mensaje: «Lee CLAUDE.md y HANDOFF.md y continúa con los pendientes».
5. Para volver a consultar datos, conecta en esa cuenta el conector de BigQuery con un usuario
   que tenga lectura en `marketing-digital-499918`. Sin él, Claude puede trabajar con lo que
   ya está en el repo.
6. Cada cuenta trabaja en su propia rama y los cambios se juntan con pull requests hacia `main`.
