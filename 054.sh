. $T/f.sh
c 1 "Cuenta 9200 lab"; tel tap "Guardar instrucciones"; sleep 3; u | sed -n 2,3p
cat $T/base.mjs - > $T/pl.mjs <<'E'
const jug = await tienda("jugueteria"); const p = (await pide(N + "/vendor/agestyles/plan", { h: jug.h })).d; const id = (p.plans ?? p.available_plans ?? []).at(-1)?.id; console.log(Object.keys(p), id);
for (const [t, ref] of [[jug, "PL-1"], [bodega, "PL-2"]]) { const r = await P(N + "/vendor/agestyles/plan/payments", { plan_id: id, period: "month", currency: "usd", reference: ref, note: "nota lab" }, t.h); console.log(ref, r.s, r.d.message ?? ""); }
E
node $T/pl.mjs; q "select id,name from store_plan" 2>/dev/null | head
sec Planes p >/dev/null; tel tap "Pagos por revisar"; sleep 1; tel foto a1; u
