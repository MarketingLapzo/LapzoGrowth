# Arquitectura de agentes de Growth Marketing: fuentes → orquestación → agentes → servicios → salidas →
# validación humana, más infraestructura y gobernanza. Genera agentes.html en esta carpeta.
# Los % de automatización salen de mapa.py (misma fuente que el mapa de automatización).
# Los agentes son las sesiones de Claude Code del proyecto (chat madre y subchats) al 7 dic 2026.
# La infraestructura sale de growth-marketing-os/infra.md y de los repos de pipelines.
# Regenerar: ver HANDOFF.md («Cómo regenerar el mapa de automatización»), con agentes.html.
import html
import os

import mapa

P = mapa.pcts
HERE = os.path.dirname(os.path.abspath(__file__))
e = html.escape


def color(p):
    return mapa.color(p)


BOT = ('<svg class="bot" viewBox="0 0 24 24"><rect x="4" y="7" width="16" height="12" rx="4" fill="#8B55FE"/>'
       '<rect x="7" y="10.5" width="10" height="5" rx="2.5" fill="#240C50"/>'
       '<circle cx="9.5" cy="13" r="1.2" fill="#9EF0D0"/><circle cx="14.5" cy="13" r="1.2" fill="#9EF0D0"/>'
       '<rect x="11.2" y="3" width="1.6" height="4" fill="#8B55FE"/><circle cx="12" cy="3" r="1.6" fill="#C5A9FF"/></svg>')


def badge(k):
    if k is None:
        return '<span class="pb an">análisis</span>'
    p = P[k]
    return f'<span class="pb" style="color:{color(p)};border-color:{color(p)}">{p}%</span>'


def agent(title, bullets, k=None, cls=""):
    lis = "".join(f"<li>{e(b)}</li>" for b in bullets)
    return (f'<div class="ag {cls}"><div class="agh">{BOT}<div class="agt">{e(title)}</div>{badge(k) if k != "-" else ""}</div>'
            f'<ul>{lis}</ul></div>')


def mini(title):
    return f'<div class="mini">{BOT}<span>{e(title)}</span></div>'


def src(tag, bg, name, sub=""):
    s = f'<div class="ss">{e(sub)}</div>' if sub else ""
    return f'<div class="src"><span class="lg" style="background:{bg}">{tag}</span><div><div class="sn">{e(name)}</div>{s}</div></div>'


def svc(name, sub):
    return f'<div class="svc"><div class="sn">{e(name)}</div><div class="ss">{e(sub)}</div></div>'


def out(name, sub):
    return f'<div class="out"><div class="sn">{e(name)}</div><div class="ss">{e(sub)}</div></div>'


fuentes = "".join([
    src("G", "#4285F4", "Google Ads"),
    src("M", "#0866FF", "Meta Ads"),
    src("Ms", "#00A4EF", "Microsoft Ads"),
    src("in", "#0A66C2", "LinkedIn Ads"),
    src("HS", "#FF7A59", "HubSpot", "CRM y ventas"),
    src("GA", "#F9AB00", "GA4", "Analítica web"),
    src("SC", "#34A853", "Search Console", "Búsqueda orgánica"),
    src("Ap", "#04949D", "Apollo y Lusha", "Prospección outbound"),
    src("IA", "#8B55FE", "ChatGPT, Gemini y otras IA", "Visibilidad de marca"),
])

paid = f'''<div class="grp g2">
  <div class="gl">{BOT}Paid Media · agente líder</div>
  <div class="lane">{agent("Optimización de pauta", ["Diagnóstico por canal", "Propuestas con datos", "Cambios por API con aprobación"], "pm1")}
    <div class="minis">{mini("Google Ads")}{mini("Meta Ads")}{mini("Microsoft Ads")}{mini("LinkedIn Ads")}</div></div>
  <div class="lane">{agent("Tracking del funnel", ["Lead → demo → SQL → cierre", "Conversiones offline del CRM", "Eventos del sitio"], "pm2")}
    <div class="minis">{mini("Medición Google")}{mini("Medición Meta")}{mini("Medición Microsoft")}{mini("Medición LinkedIn")}</div></div>
</div>'''

organic = f'''<div class="grp g2">
  <div class="gl">{BOT}Organic · agente líder</div>
  <div class="lane">{agent("Contenidos", ["Un descargable por semana", "Pieza, landing y CRM", "Pauta mid funnel"], "org1")}</div>
  <div class="lane">{agent("SEO y LLMs", ["Posiciones vs competencia", "Visibilidad en IA", "Plan de recuperación"], "org2")}
    <div class="minis">{mini("Monitoreo semanal de competencia")}</div></div>
</div>'''

solos = f'''<div class="solos">
  {agent("Outbound", ["Leads semanales al CRM", "Filtros de clientes y duplicados", "Reparto a SDRs"], "out")}
  {agent("Reportes Growth", ["Diario, semanal y mensual", "Trimestral y semestral", "Pacing de gasto"], "rep")}
  {agent("Growth Marketing Central", ["App con login y roles", "Negocio, canales y cohorts", "API y MCP"], "app")}
  {agent("Estrategia Growth", ["Diagnóstico del negocio", "Plan de 90 días y metas", "Cuadre de cifras"], None)}
</div>'''

servicios = "".join([
    svc("BigQuery", "Un dataset por fuente y vistas por canal"),
    svc("Conector de BigQuery", "SQL de solo lectura para cada agente"),
    svc("MCP de Growth Central", "Datos con permisos por rol"),
    svc("GitHub", "Un repo por frente, cambios por PR"),
    svc("BRIEF y HANDOFF", "Memoria de cada frente"),
    svc("Mensajes entre sesiones", "Coordinación entre agentes"),
])

salidas = "".join([
    out("Pendientes del día", "9:00, desde el chat madre"),
    out("Reportes automáticos", "Discord, correo y app"),
    out("Propuestas de pauta", "Acciones priorizadas por canal"),
    out("Descargables y landings", "Contenido que genera leads"),
    out("Leads outbound en el CRM", "Cada semana, ya repartidos"),
    out("Diagnóstico y plan", "Metas por trimestre"),
])

infra = "".join([
    svc("Cloud Run", "Un job por fuente de datos"),
    svc("Cloud Scheduler", "Corridas diarias y semanales"),
    svc("BigQuery", "marketing-digital-499918"),
    svc("Cloud Build", "Despliegue de los jobs"),
    svc("Secret Manager", "Tokens y webhooks"),
    svc("Monitoring y Logging", "Alerta si un job falla"),
    svc("Firestore", "Estado del motor outbound"),
    svc("Railway", "App Growth Central y Postgres"),
])

page = f'''<!DOCTYPE html><html><head><meta charset="utf-8">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700;800&family=Space+Grotesk:wght@700&display=swap" rel="stylesheet">
<style>
*{{box-sizing:border-box;margin:0;padding:0}}
body{{width:1800px;font-family:Poppins,Arial,sans-serif;background:#F7F4FC;color:#211435;padding:40px 48px 36px}}
header{{display:flex;justify-content:space-between;align-items:flex-end;margin-bottom:22px}}
h1{{font:700 42px/1.05 "Space Grotesk",Poppins,sans-serif;letter-spacing:-.5px}}
.sub{{font-size:18px;color:#5d5170;margin-top:6px}}
.logo{{height:42px}}
.main{{display:grid;grid-template-columns:250px 1fr 270px;gap:0 34px;position:relative}}
.box{{background:#fff;border:2px solid #E2DAF3;border-radius:20px;overflow:hidden;position:relative}}
.hd{{background:#5029A3;color:#fff;font-size:14px;font-weight:700;letter-spacing:1px;text-transform:uppercase;padding:10px 16px}}
.hd.t{{background:#04949D}}.hd.o{{background:#F9912A}}.hd.p{{background:#8B55FE}}.hd.d{{background:#240C50}}
.bd{{padding:14px}}
.src{{display:flex;gap:10px;align-items:center;border:1px solid #ECE6F7;border-radius:12px;padding:8px 10px;margin-bottom:8px}}
.lg{{width:34px;height:34px;border-radius:9px;color:#fff;font-weight:700;font-size:13px;display:grid;place-items:center;flex:none}}
.sn{{font-size:14.5px;font-weight:600;line-height:1.2}}
.ss{{font-size:12px;color:#7a6e8c;line-height:1.3;margin-top:2px}}
.orch{{display:grid;grid-template-columns:1.15fr 1fr;gap:16px;margin-bottom:16px}}
.pm{{background:#211435;color:#fff;border-radius:16px;padding:16px 20px;display:flex;gap:16px}}
.pm .bot{{width:58px;height:58px;flex:none}}
.pm .t{{font-size:20px;font-weight:700}}
.pm .big{{font:700 34px/1 "Space Grotesk",sans-serif;color:#C5A9FF;margin-left:auto}}
.pm ul{{margin-top:6px;padding-left:16px;font-size:13.5px;color:#E3D9F7;line-height:1.5}}
.cc{{border:1px solid #ECE6F7;border-radius:16px;padding:14px 18px}}
.cc .t{{font-size:18px;font-weight:700}}.cc .s{{font-size:13px;color:#7a6e8c}}
.cc ul{{list-style:none;margin-top:8px;font-size:13.5px;line-height:1.75}}
.cc li::before{{content:"✓";color:#01B574;font-weight:700;margin-right:8px}}
.agents{{display:grid;grid-template-columns:1.35fr 1fr;gap:14px}}
.grp{{background:#F1EBFD;border-radius:16px;padding:10px;display:grid;gap:10px}}
.g2{{grid-template-columns:1fr 1fr}}
.gl .bot{{width:20px;height:20px;vertical-align:-5px;margin-right:6px}}
.gl{{grid-column:1/-1;font-size:13px;font-weight:700;color:#7d4de5;letter-spacing:1.4px;text-transform:uppercase;padding:2px 4px 0}}
.lane{{display:flex;flex-direction:column;gap:6px}}
.ag{{background:#fff;border:1px solid #E2DAF3;border-radius:14px;padding:10px 12px}}
.agh{{display:flex;align-items:center;gap:8px}}
.ag .bot{{width:26px;height:26px;flex:none}}
.agt{{font-size:15px;font-weight:700;line-height:1.15}}
.pb{{margin-left:auto;font-size:12.5px;font-weight:700;border:1.5px solid;border-radius:999px;padding:1px 8px;white-space:nowrap}}
.pb.an{{color:#7a6e8c;border-color:#C9BEDC;font-weight:600}}
.ag ul{{margin:6px 0 0 18px;font-size:12.5px;color:#4b4060;line-height:1.5}}
.minis{{display:grid;grid-template-columns:1fr 1fr;gap:6px}}
.mini{{display:flex;align-items:center;gap:6px;background:#fff;border:1px dashed #C5A9FF;border-radius:10px;padding:5px 8px;font-size:12px;font-weight:600;line-height:1.2}}
.mini .bot{{width:18px;height:18px;flex:none}}
.solos{{grid-column:1/-1;display:grid;grid-template-columns:repeat(4,1fr);gap:10px}}
.row2{{display:grid;grid-template-columns:repeat(6,1fr);gap:10px}}
.svc{{border:1px solid #ECE6F7;border-radius:12px;padding:9px 11px;background:#fff}}
.out{{border:1px solid #ECE6F7;border-radius:12px;padding:9px 11px;margin-bottom:8px}}
.right{{display:flex;flex-direction:column;gap:16px}}
.hum ul{{margin:4px 0 0 18px;font-size:13.5px;line-height:1.6}}
.hum .who{{font-size:16px;font-weight:700;margin-bottom:4px}}
.arr{{position:absolute;top:240px;width:34px;height:34px;border-radius:50%;background:#8B55FE;color:#fff;font-size:20px;display:grid;place-items:center;z-index:2}}
.bottom{{display:grid;grid-template-columns:1fr 470px;gap:20px;margin-top:20px}}
.infra{{display:grid;grid-template-columns:repeat(4,1fr);gap:10px}}
.gov ul{{list-style:none;font-size:13.5px;line-height:1.7}}
.gov li::before{{content:"✓";color:#F9912A;font-weight:700;margin-right:8px}}
.loop{{margin-top:16px;border-top:2px dashed #8B55FE;padding-top:10px;text-align:center;font-size:14px;font-weight:600;color:#7d4de5;letter-spacing:.5px}}
footer{{display:flex;gap:26px;align-items:center;margin-top:14px;font-size:13.5px;color:#5d5170}}
footer .bot{{width:20px;height:20px;vertical-align:-5px}}
</style></head><body>
<header><div><h1>Growth Marketing · Arquitectura de agentes</h1>
<div class="sub">Un chat madre que orquesta 19 agentes de Claude Code, con datos en Google Cloud y validación humana · diciembre 2026</div></div>
<img class="logo" src="lapzo-logo.png"></header>

<div class="main">
  <div class="box"><div class="hd">1 · Fuentes de datos</div><div class="bd">{fuentes}</div></div>

  <div style="display:flex;flex-direction:column;gap:16px">
    <div class="box"><div class="hd">2 · Orquestación de agentes con Claude Code</div><div class="bd">
      <div class="orch">
        <div class="pm">{BOT}<div><div class="t">Gestión Growth Marketing</div><div style="font-size:13px;color:#C5A9FF">Chat madre · orquestador</div>
          <ul><li>Abre cada frente con un brief</li><li>Recibe reportes y destraba pendientes</li><li>Pendientes del día a las 9:00</li><li>Manual del sistema cada semana</li></ul></div>
          <div class="big">{mapa.total}%<div style="font:500 12px Poppins;color:#E3D9F7;margin-top:4px">automatizado</div></div></div>
        <div class="cc"><div class="t">Claude Code</div><div class="s">Sesiones locales con acceso a gcloud y repos</div>
          <ul><li>Subchats que abren sus propios subchats</li><li>Mensajes entre sesiones</li><li>Un BRIEF.md por frente</li><li>Cada cambio en un pull request</li></ul></div>
      </div>
      <div class="agents">{paid}{organic}{solos}</div>
    </div></div>

    <div class="box"><div class="hd t">3 · Servicios compartidos</div><div class="bd"><div class="row2">{servicios}</div></div></div>
  </div>

  <div class="right">
    <div class="box"><div class="hd p">4 · Salidas y entregables</div><div class="bd">{salidas}</div></div>
    <div class="box hum"><div class="hd d">5 · Validación humana</div><div class="bd">
      <div class="who">Growth Marketing Manager y equipo</div>
      <ul><li>Revisa reportes y hallazgos</li><li>Aprueba cambios de pauta con un clic</li><li>Revisa piezas antes de publicar</li><li>Aprueba cada pull request</li><li>Da feedback a los agentes</li></ul></div></div>
  </div>
  <div class="arr" style="left:250px">→</div>
  <div class="arr" style="right:270px">→</div>
</div>

<div class="bottom">
  <div class="box"><div class="hd t">6 · Infraestructura en Google Cloud y Railway</div><div class="bd"><div class="infra">{infra}</div></div></div>
  <div class="box gov"><div class="hd o">7 · Seguridad y gobernanza</div><div class="bd"><ul>
    <li>Tokens sólo en Secret Manager, nunca en repos ni chats</li>
    <li>App con login del dominio de Lapzo y roles por sección</li>
    <li>Cambios en pauta sólo con aprobación</li>
    <li>SQL de solo lectura; cada cifra sale de una query</li>
    <li>Repos compartidos sin evaluaciones de personas</li></ul></div></div>
</div>

<div class="loop">FEEDBACK DEL EQUIPO → MEJORA CONTINUA DE AGENTES, BRIEFS Y REGLAS</div>
<footer><span>{BOT} Agente de Claude Code</span><span style="border:1px dashed #8B55FE;border-radius:8px;padding:1px 8px">Agente por plataforma</span>
<span>% = pasos del proceso ideal que ya corren solos (mapa de automatización, estimación sin validar)</span></footer>
</body></html>'''

open(os.path.join(HERE, "agentes.html"), "w").write(page)
print("ok")
