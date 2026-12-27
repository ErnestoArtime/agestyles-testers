cat $T/compras.js - <<'J' | bash $T/corre.sh
const s=(x)=>om.find(o=>o.sku.endsWith(x));
// repetición: 6 pedidos con dos líneas de cantidades distintas (sombrero x2 + guayabera M x1)
let cruz=0;
for(let i=0;i<4;i++){ const r=await compra(anaL,[[s("SOMBRERO-YAREY-1"),2],[s("GUAYABERA-2"),1]],{envio:"pickup"}); const id=r.grupo?.orders?.[0]?.id; if(!id){console.log(JSON.stringify(r.error??r.fin).slice(0,300));break;}
 const f=sql(`select li.title, oi.quantity, ii.sku, ri.quantity from order_item oi join order_line_item li on li.id=oi.item_id join reservation_item ri on ri.line_item_id=li.id join inventory_item ii on ii.id=ri.inventory_item_id where oi.order_id='${id}'`);
 console.log(r.grupo.orders[0].display_id,f.replaceAll("\n"," || ")); }
console.log("sombrero",stock("DEMO-MODA-MALECON-SOMBRERO-YAREY-1"),"guayabera",stock("DEMO-MODA-MALECON-GUAYABERA-2"));
J
