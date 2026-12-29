tel tap "Registrar 99"; sleep 5; tel baja 5; tel foto a; tel ui | tail -14
cat "$T/base.mjs" - > "$T/p45.mjs" <<'J'
const id=sql(`select id from "order" where display_id=24`);
const r=await P(`${N}/vendor/agestyles/orders/${id}/cancel`,{},moda.h);console.log("tienda",r.s,JSON.stringify(r.d));
const v=await P(`${N}/vendor/orders/${id}`,{shipping_address:{address_1:"x"}},moda.h);console.log("editar",v.s,JSON.stringify(v.d).slice(0,200));
const a=await pide(`${A}/admin/agestyles/orders/${id}/returns`,{h:admin});console.log("devol",a.s,JSON.stringify(a.d).slice(0,300));
const c=await P(`${A}/admin/orders/${id}/cancel`,{},admin);console.log("admin cancel",c.s,JSON.stringify(c.d).slice(0,200));
console.log("estado",sql(`select status from "order" where display_id=24`));
const an=(await pide(`${N}/vendor/agestyles/analytics`,{h:moda.h})).d;console.log(JSON.stringify(an.cup),an.sales.amount);
J
node "$T/p45.mjs"
tel tap Cerrar; tel tap Más 0; sleep 2; tel baja; tel tap "Equipo y cuenta, "; sleep 1; tel ui | grep -i prefer; adb shell input swipe 540 1700 540 1000 400; sleep 1; tel tap "Preferencias de avisos, "; sleep 4; tel foto b; tel ui
