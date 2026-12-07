// Cohorts «Demos a Ganado» de Growth Marketing Central, partido por canal del negocio.
// Responde: ¿de qué canal son las demos y los ganados de Cohorts? Usa el código de Growth Central
// (src/lib/cohorts) para que los totales sean idénticos a la app, y el canal con la regla
// canal_corto del reporte semanal (SDR → Outbound; Marketing → plataforma de pago u Organic).
// Correr desde la carpeta de growth-marketing-central (copiar como scripts/_tmp.mts):
//   GCP_ACCESS_TOKEN=$(bash scripts/sa-token.sh) npx tsx --conditions=react-server scripts/_tmp.mts
// Corte 2026-11-30 (fecha de validación de Cohorts), corrido el 2026-12-06:
//   KPIs desde ene 25 iguales a validar:cohorts (629 demos de cohort, 320 SQL, 41 ganados).
//   Demos completadas ene–sep 2026 → ganados: Google 170 → 15 · Microsoft 38 → 2 · Meta 36 → 2 ·
//   Organic 88 → 6 · Outbound 34 → 1 · Sin negocio 73 → 0. Total 439 → 26 (5.9%).
import { getCohortDataset } from "../src/lib/cohorts/data";
import { buildCohorts, buildDemos, addDays, esInterno, empresaKey, empresaDe, STAGE_GANADO } from "../src/lib/cohorts/compute";
import { query } from "../src/lib/bq";
import { writeFileSync } from "fs";

const ds = await getCohortDataset();
const asOf = "2026-11-30"; ds.asOf = asOf;
const demos = buildDemos(ds);
const r = buildCohorts(demos, asOf, ds.loadedAt, { from: "2025-01", src: "all", tipos: [] });
// principal deal (misma regla que compute.ts)
const byDeal = new Map<string, any[]>();
for (const s of ds.stages) { if (!byDeal.has(s.deal_id)) byDeal.set(s.deal_id, []); byDeal.get(s.deal_id)!.push(s); }
const rows: any[] = [];
const raw = ds.demos.filter((x) => x.d >= "2025-01-01" && x.d <= asOf);
// buildDemos ordena; recalculamos principal por demo cruda y empatamos por (s,d,t,o)
const prin = new Map<string, string | null>();
for (const x of raw) {
  const deals = x.deals.filter((id) => !esInterno(ds.dealNames[id]));
  let q: string | null = null, w: string | null = null, wd: string | null = null, qd: string | null = null;
  for (const id of deals) for (const e of byDeal.get(id) ?? []) {
    if (e.date > asOf) continue;
    if (e.date >= addDays(x.d, -30) && e.date <= addDays(x.d, 365) && (!q || e.date < q)) { q = e.date; qd = id; }
    if (e.stage_id === STAGE_GANADO && e.date >= x.d && e.date <= addDays(x.d, 365) && (!w || e.date < w)) { w = e.date; wd = id; }
  }
  const p = wd ?? qd ?? [...deals].sort((a, b) => (BigInt(b) > BigInt(a) ? 1 : -1))[0] ?? null;
  rows.push({ s: x.s, d: x.d, o: x.o, t: x.t, p });
}
const ids = [...new Set([...rows.map((x) => x.p), ...demos.map((d) => d.wd)].filter(Boolean))];
const ch = await query<any>(`
  SELECT deal_id,
    CASE WHEN nombre_del_sdr IN ('Miguel Luna','Keyla Del Castillo','Ricardo Garza') THEN 'Outbound'
         WHEN IFNULL(channel_demand,'') IN ('','Marketing') THEN
           CASE WHEN hs_analytics_source='PAID_SEARCH' AND STARTS_WITH(IFNULL(hs_analytics_source_data_1,''),'ma_') THEN 'Microsoft Ads'
                WHEN hs_analytics_source='PAID_SEARCH' THEN 'Google Ads'
                WHEN hs_analytics_source='PAID_SOCIAL' AND LOWER(IFNULL(hs_analytics_source_data_1,'')) LIKE '%linkedin%' THEN 'Organic'
                WHEN hs_analytics_source='PAID_SOCIAL' THEN 'Meta Ads'
                ELSE 'Organic' END
         ELSE 'Outbound' END AS canal,
    IFNULL(channel_demand,'') cd, IFNULL(hs_analytics_source,'') src, IFNULL(nmrr, IFNULL(amount,0)/12) nmrr
  FROM \`marketing-digital-499918\`.hubspot.hs_deals_raw WHERE deal_id IN UNNEST(@ids)`, { ids });
const cmap = new Map(ch.map((c: any) => [String(c.deal_id), c]));
// Mismo orden que buildDemos (orden estable por fecha y fuente) para emparejar por índice.
rows.sort((a, b) => (a.d < b.d ? -1 : a.d > b.d ? 1 : a.s < b.s ? 1 : -1));
if (rows.length !== demos.length) throw new Error(`no empata ${rows.length} vs ${demos.length}`);
const out = demos.map((d, i) => { const m = rows[i]; if (m.d !== d.d || m.s !== d.s || m.t !== d.t) throw new Error("orden"); const id = d.wd ?? m.p; const c = id ? cmap.get(String(id)) : null; return { ...d, deal_id: id ?? null, canal: c?.canal ?? "Sin negocio", cd: c?.cd ?? "", src: c?.src ?? "", nmrr: c?.nmrr ?? null }; });
writeFileSync("cohorts_demos.json", JSON.stringify(out));
console.log("kpis", JSON.stringify(r.kpis));
const per: Record<string, number> = {};
for (const d of out) if (d.o === "C" && !d.rep) per[d.d.slice(0, 7)] = (per[d.d.slice(0, 7)] ?? 0) + 1;
console.log("cohort demos por mes", JSON.stringify(per));
// Demos completadas de cohort (sin repetidas) de ene–sep 2026 por canal: demos, SQL, ganados y NMRR.
const agg: Record<string, { demos: number; sql: number; ganados: number; nmrr: number }> = {};
for (const d of out) {
  if (d.o !== "C" || d.rep || d.d < "2026-01-01" || d.d > "2026-09-30") continue;
  const x = (agg[d.canal] ??= { demos: 0, sql: 0, ganados: 0, nmrr: 0 });
  x.demos++; if (d.q) x.sql++; if (d.w) { x.ganados++; x.nmrr += d.nmrr ?? 0; }
}
console.table(agg);
