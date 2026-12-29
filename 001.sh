sed '/^let doble;/q' "$LAB/agestyles/lab/procesos.mjs" > "$T/base.mjs"
cat "$T/base.mjs" - > "$T/siembra.mjs" <<'J'
const nombres=["Yanelis Pérez","Dayron Gómez","Marta Díaz","Lázaro Ruiz","Odalys Cruz","Kevin Sosa"];
const v=om.filter(o=>o.inventory_quantity>=1).sort((a,b)=>b.inventory_quantity-a.inventory_quantity);
console.log(v.map(o=>[o.sku,o.inventory_quantity,o.calculated_price?.calculated_amount].join(":")).join(" "));
const ids=[];
for(let i=0;i<24;i++){ const [f,l]=nombres[i%6].split(" "); dir.first_name=f;dir.last_name=l;dir.phone="5"+String(1000000+(i%6)*111111);
 const r=await compra(i%2?luis:ana,[[v[i%4],1]],{envio:i%3?"delivery":"pickup"}); const o=r.grupo?.orders?.[0]; ids.push(o?.id); if(!o) console.log(i,JSON.stringify(r.error?.d??r.fin?.d).slice(0,200)); }
console.log("pedidos",ids.filter(Boolean).length);
ids.forEach((id,i)=>id&&sql(`update "order" set created_at=now()-interval '${(23-i)*7} hours' where id='${id}'`));
console.log(sql(`select display_id,id,created_at from "order" order by created_at desc limit 5`));
J
timeout 330 node "$T/siembra.mjs"
cat "$T/cuentas.txt" | cut -c1-200
entra.sh moda-malecon; tel foto a; tel ui
