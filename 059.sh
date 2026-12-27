. $T/f.sh; adb shell cmd uimode night no
cat $T/base.mjs - > $T/oc.mjs <<'E'
const jug = await tienda("jugueteria"); const p = (await pide(N + "/vendor/agestyles/plan", { h: belleza.h })).d; console.log("ocultos ahora", JSON.stringify(p.hidden_products)?.slice(0, 300), JSON.stringify(p.access)?.slice(0, 300));
console.log("ofertas belleza en tienda", (await ofertas(belleza.id)).length);
const pr = (await pide(N + "/vendor/products?limit=20&fields=id,title,status", { h: belleza.h })).d.products; console.log(pr.map((x) => x.title + ":" + x.status)); const c = pr.find((x) => /hidrat/.test(x.title)); console.log("cambio rechazado visto por la tienda:", JSON.stringify((await pide(`${N}/vendor/agestyles/products/${c.id}/changes`, { h: belleza.h })).d).slice(0, 500));
for (const [n, t] of [["belleza", belleza], ["jug", jug], ["moda", moda]]) { const r = await pide(N + "/vendor/agestyles/notifications?limit=50", { h: t.h }); console.log(n, r.d.notifications.filter((x) => !/low_stock/.test(x.event_code)).map((x) => x.event_code + " | " + x.body)); }
E
node $T/oc.mjs
q "select status,internal_note,external_note,declined_reason,canceled_by from product_change order by created_at" 2>&1 | head; q "select column_name from information_schema.columns where table_name='product_change'" | tr '\n' ' '
adb shell pm clear com.eavlabs.agestyles.businesslab >/dev/null; tel abre negocio; tel campo 0 "admin@lab.example"; tel campo 1 "Laboratorio-2026"; tel tap Continuar; sleep 9
sec Usuarios x >/dev/null; c 0 "marta"; sleep 1; tel tap "Ver permisos de Marta"; sleep 2; tel tap "Quitar administración"; sleep 1; tel foto qa; tel ui | sed -n 2,8p; tel tap "Quitar administración" 0; sleep 5; tel foto qb; tel ui | sed -n 3,9p; q "select email from \"user\" where deleted_at is null"
entra.sh moda-malecon; tel tap "Abrir menú"; sleep 2; tel ui | sed -n 3,12p; tel foto qc
hoja h.jpg qa.jpg qb.jpg qc.jpg
