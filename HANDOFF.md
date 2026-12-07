# Handoff

Estado al 2026-12-06.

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

## Pendientes
- [ ] **Instrumentar el motor outbound**: guardar cada lote semanal (semana y SDR) en BigQuery y medir lote → reunión → oportunidad → ganado.
- [ ] **Causa técnica del orgánico**: la diagnosticó el frente Organic (repo organic-content, 6 dic):
      se perdieron las posiciones 1–3 de abril a agosto, los recursos se descargan sin formulario desde
      el 25 de septiembre (contactos orgánicos de 75 a 25 al mes) y 122 redirecciones dan 404.
      Aquí sólo falta medir el efecto de sus correcciones en SQL orgánicos.
- [ ] **Búsquedas de la categoría en México** (Google Trends o Semrush): ¿cae la demanda total
      de "LMS", "plataforma de capacitación", "evaluación de desempeño"?
- [ ] **Línea base de visibilidad en IA**: la arma el subchat «SEO y LLMs» (Apify y el AEO de HubSpot).
      Aquí sólo se usa su tabla para la meta de +30% de menciones.
- [ ] **SQL no pagados perdidos en 2026**: revisarlos con Ventas (la tasa a ganado bajó de 10.7% a 4.9%).
      Es la palanca con más retorno de la proyección: +$50k de NMRR por trimestre si vuelve al nivel de 2025.
- [ ] **Conversión por landing** en Meta y Microsoft: cruzar `ads_spend_by_ad` con los leads de HubSpot.
- [ ] **Registrar el origen «Evento» y «Webinar» en HubSpot** (campaña y negocio) antes de cualquier evento,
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
