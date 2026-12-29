q(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
men(){ tel tap "Abrir menú"; sleep 1; tel tap "$1" 2>/dev/null | grep -q "NO ENC" && { tel tap "$2"; sleep 1; tel tap "$1" ; }; sleep 3; }
cd $LAB; { sed -n '1,/^const moda = /p' agestyles/lab/procesos.mjs; cat <<'J'
const ped=async()=>(await pide(N+"/vendor/orders?limit=5&fields=id,display_id",{h:moda.h}));
console.log("antes",(await ped()).s);
await P(`${A}/admin/sellers/${moda.id}/suspend`,{reason:"prueba"},admin);
let r=await ped(); console.log("suspendida: pedidos",r.s,JSON.stringify(r.d).slice(0,200));
const oid=sql(`select id from "order" where display_id=1`);
r=await P(`${N}/vendor/agestyles/orders/${oid}/cancel`,{reason:"x"},moda.h); console.log("suspendida: cancelar",r.s,JSON.stringify(r.d).slice(0,200));
r=await P(`${A}/admin/agestyles/orders/${oid}/advance`,{},admin); console.log("admin avanza",r.s,JSON.stringify(r.d).slice(0,150));
await P(`${A}/admin/sellers/${moda.id}/unsuspend`,{},admin); await espera(6);
console.log(sql("select event_code,count(*) from agestyles_notification where event_code like 'seller_store%' group by 1"));
const at=(await pide(A+"/admin/product-attributes?limit=50&fields=id,name,*values",{h:admin})).d.product_attributes.find(a=>/pullover/.test(a.name));
const vs=at.values.sort((a,b)=>a.rank-b.rank); r=await P(`${A}/admin/product-attributes/${at.id}/values`,{values:[...vs.map(v=>({id:v.id})),{name:"XXS",rank:vs.length}]},admin);
console.log("tallas",r.s,sql(`select string_agg(name,' ' order by rank) from product_attribute_value where attribute_id='${at.id}' and deleted_at is null`));
J
} > agestyles/lab/e.mjs; node agestyles/lab/e.mjs; cd - >/dev/null
tel tap Descartar; men Planes "Planes y avisos"; tel tap Descartar; sleep 2; tel foto z1; tel ui | cut -c1-110 | sed -n 6,40p
tel tap "Pago de" || tel tap "Demo · Moda"; sleep 2; tel foto z2; tel tap Aprobar; sleep 1; tel tap "Sí, aprobar"; sleep 4; tel foto z3; tel tap "Tiendas ("; sleep 1; tel foto z4; tel tap "Demo · Moda"; sleep 2; tel foto z5; tel baja 4; tel foto z6; tel ui | tail -30 | cut -c1-120
tel fallos
