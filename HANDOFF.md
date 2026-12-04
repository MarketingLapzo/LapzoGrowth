# Handoff

Estado al 2026-12-04.

## Hecho
- [x] Diagnóstico de demanda por canal 2024–2026 (`diagnostico/01`)
- [x] Search Console: caída del blog informativo y de la búsqueda de marca (`diagnostico/02`)
- [x] Eficiencia de pauta por plataforma y recuperación en NMRR (`diagnostico/03`)
- [x] Del lead al NMRR, pagado contra no pagado (`diagnostico/04`)
- [x] Plan de 90 días con metas (`plan/plan-90-dias.md`)
- [x] Queries reproducibles en `diagnostico/sql/`
- [x] Avance de pendientes: orgánico por página, Meta contra HubSpot y etapa de los SQL no pagados (`diagnostico/05`)

## Pendientes
- [ ] **Causa técnica del orgánico** (avance en `diagnostico/05`): no es indexación. Las mismas
      167 páginas del blog pierden 76% de impresiones y bajan de posición 8.7 a 15.6. Falta ubicar
      la semana en que empieza y cruzarla con las actualizaciones de Google y con los cambios del sitio.
- [ ] **Búsquedas de la categoría en México** (Google Trends o Semrush): ¿cae la demanda total
      de "LMS", "plataforma de capacitación", "evaluación de desempeño"?
- [ ] **Línea base de visibilidad en IA**: 30 preguntas de compra en ChatGPT, Gemini, Perplexity
      y los resúmenes de Google; registrar si citan a Lapzo y a qué competidores.
- [ ] **SQL no pagados de 2026 con Ventas** (avance en `diagnostico/05`): 34 de 123 siguen abiertos,
      19 de ellos en "Demo agendado". Revisar si están activos y por qué subieron los descalificados (20 → 35).
- [ ] **Meta contra HubSpot** (avance en `diagnostico/05`): en oct–nov 2026 sólo 19% de los leads que
      reporta Meta llegan a HubSpot. Revisar el evento de conversión y los formularios antes de
      cambiar la creatividad.
- [ ] **Conversión por landing** en Meta y Microsoft: cruzar `ads_spend_by_ad` con los leads de HubSpot
      (los negocios no traen el ID del anuncio; hace falta UTM o `campana_del_lead` consistente).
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
