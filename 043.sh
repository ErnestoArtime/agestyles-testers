tel tap "Preferencias de avisos" || { tel baja; tel tap "Preferencias de avisos"; }; sleep 4; tel foto p; tel ui; tel atras
tel tap Pedidos 0; sleep 3; tel tap "Recargar datos"; sleep 5; tel sube 6; tel ui | grep -E "pedidos|Todos|Pendientes"
cat "$T/base.mjs" - > "$T/p43.mjs" <<'J'
dir.first_name="Nueva";dir.last_name="Clienta";dir.phone="54445555";
const v2=om.filter(o=>o.inventory_quantity>=2); const r=await compra(ana,[[v2[0],1],[v2[1],2]]); console.log(JSON.stringify(r.grupo?.orders??r.fin?.d));
J
node "$T/p43.mjs"; sleep 5
tel tap Resumen 0; sleep 5; tel ui | grep -E "pedidos necesitan|sin leer"; tel tap Pedidos 1; sleep 6; tel foto a; tel ui | grep -E "pedidos|Pedido #" | head -5
tel tap Recargar || adb shell input swipe 540 700 540 1900 300; sleep 6; tel foto b; tel ui | grep -E "pedidos|Pedido #" | head -5
