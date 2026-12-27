. $T/f.sh
tel tap "S · Agotada"; sleep 1; tel tap "Avísame cuando vuelva"; sleep 4; tel foto a; tel ui | tail -12; grep restock $T/puerta.log | tail -2
tel cierra tienda; tel abre negocio; sleep 3; tel tap Más; sleep 1; tel tap "Agotados y avisos"; sleep 5; tel tap "Con interesados"; sleep 1; tel foto b; tel ui | sed -n 5,30p
bash $T/corre.sh <<'J'
const cam="prod_01MAV3Z7EPM8APH01EEB6VMAGA";const R="/vendor/agestyles/restock-alerts";
for(const [n,t] of [["bodega",bodega],["lectura",lectura],["gestor",gestor],["moda",moda]]){const r=await pide(N+R,{h:t.h});console.log(n,r.s,(r.d.products??[]).map(p=>p.title+":"+p.sold_out).join(", ")||JSON.stringify(r.d).slice(0,150));}
let r=await P(N+R,{product_id:cam,enabled:false},bodega.h);console.log("bodega cambia el de moda",r.s,JSON.stringify(r.d).slice(0,200));
r=await P(N+R,{product_id:cam,enabled:false},gestor.h);console.log("gestor pedidos cambia",r.s,JSON.stringify(r.d).slice(0,200));
const jl=(await pide(N+"/vendor/products?limit=1&fields=id,title",{h:lectura.h})).d.products?.[0];
r=await P(N+R,{product_id:jl?.id,enabled:true},lectura.h);console.log("solo lectura cambia el suyo",jl?.title,r.s,JSON.stringify(r.d).slice(0,200));
J
hoja h.jpg a.jpg b.jpg
