# Mapa de automatización de Growth Marketing. Genera mapa.html en esta carpeta.
# Regenerar la imagen (ver HANDOFF.md):
#   python3 mapa.py
#   "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" --headless=new --disable-gpu \
#     --hide-scrollbars --force-device-scale-factor=2 --window-size=1800,1400 \
#     --screenshot=raw.png "file://$PWD/mapa.html"
#   y recortar raw.png al alto del contenido (ver HANDOFF.md).
# Los % son estimaciones de Gestión Growth Marketing (31 procesos de Cloud Scheduler y reportes
# de cada frente), sin validar. Estrategia agregó el paso «Origen Evento y Webinar en el CRM»:
# 0 negocios con evento como origen en 2024–2026 (diagnostico/sql/09_eventos_webinars_marca.sql, 9a).
import html

# Estado: 1 = corre solo, 0.5 = parcial / con un clic humano, 0 = pendiente
RAMAS = [
    ("base", "Datos de marketing", "La base que alimenta todo", [
        ("Gasto diario de Google, Meta y Microsoft", 1),
        ("CRM (HubSpot) 3 veces al día", 1),
        ("Web y búsqueda: GA4 y Search Console", 1),
        ("Vista única por canal: gasto, leads y SQLs", 1),
        ("Alertas si un proceso falla", 1),
        ("Gasto de LinkedIn (falta conexión directa)", 0.5),
    ]),
    ("rep", "Reportes Growth", "Reportes que llegan solos", [
        ("Reporte diario", 1),
        ("Reporte semanal", 1),
        ("Reporte mensual", 1),
        ("Trimestral y semestral", 1),
        ("Descargables: leads y oportunidades", 1),
        ("Visibilidad de Lapzo en IA", 0),
    ]),
    ("pm1", "Optimización de pauta", "Google, Meta, Microsoft y LinkedIn", [
        ("Ritmo de gasto en vivo por canal", 1),
        ("Revisiones programadas de campañas", 1),
        ("Bitácora de cada cambio", 1),
        ("Propuestas con datos (a pedido)", 0.5),
        ("Aplicar cambios: 1 clic tras aprobación", 0.5),
        ("Alertas automáticas de sobregasto", 0),
    ]),
    ("pm2", "Medición del funnel", "Qué campaña trae ventas", [
        ("Ventas y SQLs de vuelta a Google Ads", 1),
        ("Eventos del funnel en el sitio", 1),
        ("Conversiones de vuelta a LinkedIn", 0.5),
        ("Conversiones de vuelta a Meta", 0),
        ("Unir visita web con contacto en CRM", 0),
        ("Origen «Evento» y «Webinar» en el CRM", 0),
    ]),
    ("out", "Outbound", "Motor semanal de prospección", [
        ("Búsqueda semanal en 3 fuentes de datos", 1),
        ("Filtros: clientes, duplicados y calidad", 1),
        ("Carga al CRM y reparto a los SDRs", 1),
        ("Verificación de dueños", 1),
        ("Aviso al equipo y reporte", 1),
        ("Medición lote → reunión → venta", 0),
    ]),
    ("org1", "Contenidos", "Descargables que generan leads", [
        ("Propuesta mensual de contenidos", 1),
        ("Producción de piezas (IA + revisión)", 0.5),
        ("Publicación en el sitio", 0.5),
        ("Formulario → CRM → SDR (listo, por encender)", 0),
        ("Correos de seguimiento (listos, por publicar)", 0),
        ("Pauta del descargable", 0),
        ("Seguimiento de cada lead", 0),
    ]),
    ("org2", "SEO y LLMs", "Que nos encuentren en Google y en IA", [
        ("Datos orgánicos diarios", 1),
        ("Posiciones vs competencia, cada semana", 1),
        ("Visibilidad en ChatGPT, Gemini y otras IA", 1),
        ("Monitoreo de la competencia, cada semana", 1),
        ("Plan de contenido para IA", 0.5),
        ("Correcciones técnicas del sitio", 0),
    ]),
    ("app", "Growth Marketing Central", "App interna con todos los datos", [
        ("App en línea para el equipo", 1),
        ("Datos que se actualizan solos cada día", 1),
        ("Negocio, canales y cohortes", 1),
        ("Reportes y descargables", 1),
        ("Metas y proyecciones", 0.5),
    ]),
]

def pct(steps):
    return round(100 * sum(s for _, s in steps) / len(steps))

pcts = {k: pct(st) for k, _, _, st in RAMAS}
total = round(sum(pcts.values()) / len(pcts))

def color(p):
    if p >= 80: return "#1f9d6b"
    if p >= 60: return "#7d4de5"
    if p >= 40: return "#d98a00"
    return "#d4485b"

ICON = {1: ("●", "#1f9d6b"), 0.5: ("◐", "#d98a00"), 0: ("○", "#b3a9c4")}

def card(k, title, sub, steps):
    p = pcts[k]
    c = color(p)
    rows = "".join(
        f'<li><span class="ic" style="color:{ICON[s][1]}">{ICON[s][0]}</span>'
        f'<span class="{ "" if s else "pend"}">{html.escape(t)}</span></li>' for t, s in steps)
    return f'''<div class="card">
  <div class="top"><div><div class="ct">{html.escape(title)}</div><div class="cs">{html.escape(sub)}</div></div>
  <div class="pct" style="color:{c}">{p}%</div></div>
  <div class="bar"><div style="width:{p}%;background:{c}"></div></div>
  <ul>{rows}</ul></div>'''

cards = {k: card(k, t, s, st) for k, t, s, st in RAMAS}

page = f'''<!DOCTYPE html><html><head><meta charset="utf-8">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700;800&display=swap" rel="stylesheet">
<style>
*{{box-sizing:border-box;margin:0;padding:0}}
body{{width:1800px;font-family:Poppins,Arial,sans-serif;background:#f7f4fc;color:#211435;padding:48px 56px 40px}}
header{{display:flex;justify-content:space-between;align-items:flex-end;margin-bottom:28px}}
h1{{font-size:44px;font-weight:800;letter-spacing:-.5px}}
.sub{{font-size:19px;color:#5d5170;margin-top:6px}}
.logo{{height:46px}}
.root{{display:flex;align-items:center;gap:28px;background:#211435;color:#fff;border-radius:22px;padding:22px 32px;margin-bottom:26px}}
.root .big{{font-size:72px;font-weight:800;color:#c7a4ff;line-height:1}}
.root .rt{{font-size:26px;font-weight:700}}
.root .rs{{font-size:16px;color:#d9cdef;margin-top:4px}}
.root .gest{{margin-left:auto;display:flex;gap:12px}}
.chip{{background:#3a2a55;border-radius:12px;padding:10px 16px;font-size:15px;color:#efe8fb}}
.chip b{{color:#7ee2b8}}
.grid{{display:grid;grid-template-columns:repeat(4,1fr);gap:20px}}
.group{{grid-column:span 2;background:#ece4fa;border-radius:22px;padding:14px;display:grid;grid-template-columns:1fr 1fr;gap:14px}}
.gl{{grid-column:span 2;font-size:15px;font-weight:700;color:#7d4de5;text-transform:uppercase;letter-spacing:1.5px;padding:2px 6px 0}}
.card{{background:#fff;border-radius:18px;padding:20px 22px;box-shadow:0 2px 0 rgba(33,20,53,.06)}}
.top{{display:flex;justify-content:space-between;align-items:flex-start;gap:10px}}
.ct{{font-size:20px;font-weight:700;line-height:1.2}}
.cs{{font-size:14px;color:#7a6e8c;margin-top:3px}}
.pct{{font-size:38px;font-weight:800;line-height:1}}
.bar{{height:10px;background:#efeaf6;border-radius:6px;margin:14px 0 12px;overflow:hidden}}
.bar div{{height:100%;border-radius:6px}}
ul{{list-style:none}}
li{{font-size:15px;line-height:1.35;padding:4px 0;display:flex;gap:9px}}
.ic{{font-size:15px;width:16px;flex:none}}
.pend{{color:#8f84a1}}
.single{{display:flex;flex-direction:column;gap:20px}}
.strat{{background:#fff;border:2px dashed #c7a4ff;border-radius:18px;padding:18px 22px}}
footer{{display:flex;justify-content:space-between;align-items:center;margin-top:24px;font-size:15px;color:#5d5170}}
.leg span{{margin-right:22px}}
</style></head><body>
<header><div><h1>Growth Marketing · Mapa de automatización</h1>
<div class="sub">Qué ya corre solo en cada frente y qué tan cerca estamos de lo buscado · diciembre 2026</div></div>
<img class="logo" src="lapzo-logo.png"></header>

<div class="root"><div class="big">{total}%</div>
<div><div class="rt">Gestión Growth Marketing</div><div class="rs">Promedio de automatización de los 8 frentes</div></div>
<div class="gest"><div class="chip"><b>●</b> Pendientes del día a las 9:00</div><div class="chip"><b>●</b> Manual del sistema, cada semana</div></div></div>

<div class="grid">
  {cards["base"]}
  {cards["rep"]}
  <div class="group"><div class="gl">Paid Media</div>{cards["pm1"]}{cards["pm2"]}</div>
  {cards["out"]}
  <div class="group"><div class="gl">Organic</div>{cards["org1"]}{cards["org2"]}</div>
  <div class="single">{cards["app"]}
    <div class="strat"><div class="ct">Estrategia Growth</div><div class="cs" style="margin-top:6px">Diagnóstico del negocio, plan de 90 días y metas. Es análisis: usa los datos de arriba y no se mide en %.</div></div>
  </div>
</div>

<footer><div class="leg"><span style="color:#1f9d6b">● Corre solo</span><span style="color:#d98a00">◐ Parcial o con un clic de aprobación</span><span style="color:#8f84a1">○ Pendiente</span></div>
<div>% = pasos del proceso ideal que ya corren solos (parcial = medio paso)</div></footer>
</body></html>'''

import os
open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "mapa.html"), "w").write(page)
print(pcts, total)
