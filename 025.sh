. $T/f.sh
P=$LAB/agestyles/lab/procesos.mjs; n=$(grep -n "^let doble" $P | cut -d: -f1); head -$n $P > $T/base.mjs
cat $T/base.mjs - > $T/datos.mjs <<'E'
const jug = await tienda("jugueteria");
const pago = async (quien, g, t, ref) => { const m = pedidoDe(g, t); const total = (await pide(`${N}/vendor/orders/${m.id}?fields=id,total`, { h: t.h })).d.order.total; const r = await P(`${L}/store/orders/${m.id}/manual-payments`, { amount: total, currency_code: "usd", method: "transfer", reference: ref, notes: "Transferido desde BPA", seller_id: t.id }, quien.h); return [m.id, m.display_id, total, r.s]; };
const c1 = await compra(ana, [[vm, 1], [vb, 1]]); console.log("grupo", c1.grupo?.orders?.map((o) => [o.display_id, o.id]), c1.error);
console.log(await pago(ana, c1.grupo, moda, "TRF-001"), await pago(ana, c1.grupo, bodega, "TRF-002"));
const prod = async (t, i = 0) => (await pide(N + "/vendor/products?limit=20&fields=id,title", { h: t.h })).d.products[i];
for (const [t, i, tit] of [[bodega, 0, "Titulo nuevo bodega"], [belleza, 0, "Titulo nuevo belleza"], [moda, 0, "Vestido editado"]]) { const p = await prod(t, i); const r = await P(`${N}/vendor/agestyles/products/${p.id}/changes`, { title: tit, description: "Descripción cambiada para la revisión" }, t.h); console.log("cambio", p.title, "->", tit, r.s, r.d.status ?? r.d.message); }
for (const [t, b] of [[bodega, { name: "Congelados", description: "Helados y carnes", note: "Vendemos muchos" }], [belleza, { name: "Perfumes", note: "No hay sitio" }], [jug, { name: "Muñecas raras", note: "Prueba" }]]) { const r = await P(N + "/vendor/agestyles/category-requests", b, t.h); console.log("cat", b.name, r.s, r.d.message ?? ""); }
for (const [t, name] of [[bodega, "laesquina"], [belleza, "bella"], [jug, "bella"]]) { const r = await P(N + "/vendor/agestyles/subdomain", { name }, t.h); console.log("sub", name, r.s, r.d.message ?? JSON.stringify(r.d).slice(0, 200)); }
E
node $T/datos.mjs
entra.sh inexistente >/dev/null 2>&1; adb shell pm clear com.eavlabs.agestyles.businesslab >/dev/null; tel abre negocio; tel campo 0 "admin@lab.example"; tel campo 1 "Laboratorio-2026"; tel tap Continuar; sleep 9
tel foto r0; tel tap "Notificaciones"; sleep 4; tel foto r1; tel ui | head -8; tel atras; sleep 1; tel ui | sed -n 1,4p
sec "Avisos de Administración" r2; tel tap "Sin leer"; sleep 4; tel foto r3; tel ui | head -5
hoja h.jpg r0.jpg r1.jpg r2.jpg r3.jpg
