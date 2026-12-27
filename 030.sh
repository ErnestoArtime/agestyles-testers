. $T/f.sh
tel tap "Vestido de lino"; sleep 1; u | head -3
tel tap Aprobar 0; sleep 4; tel foto r1; u | head -8
tel tap Rechazar 0; sleep 1; tel foto r2; u; tel tap Rechazar 0; sleep 1; tel foto r3; u | sed -n 2,3p; c 0 "Falta la foto de la etiqueta"; tel foto r4; tel tap Rechazar 0; sleep 4; tel foto r5; u
q "select title,status from product where title ilike '%vestido%' or title ilike '%crema hid%' or title ilike '%belleza%'"
cat $T/base.mjs - > $T/ve.mjs <<'E'
for (const [n, t] of [["belleza", belleza], ["moda", moda], ["bodega", bodega]]) { const r = await pide(N + "/vendor/agestyles/notifications?limit=6", { h: t.h }); console.log(n, (r.d.notifications ?? []).map((x) => [x.event_code, x.title, x.body, x.params].map((v) => typeof v === "string" ? v : JSON.stringify(v)).join(" | ")).join("\n  ") || JSON.stringify(r).slice(0, 300)); }
E
node $T/ve.mjs
hoja h.jpg r1.jpg r2.jpg r3.jpg r5.jpg
