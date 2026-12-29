cd $LAB; sed -n '1,/^let doble/p' agestyles/lab/procesos.mjs > /tmp/d.mjs
cat >> /tmp/d.mjs <<'J'
const maria = await comprador("maria-elena");
const vs = om.filter((o)=>o.inventory_quantity>=1);
const ids=[];
for (const [q,ls,ref] of [[maria,[[vs[0],1]],"TRF-1001"],[maria,[[vs[1],1],[vb,1]],"TRF-1002"],[ana,[[vb,2]],"TRF-1003"]]) {
  const c = await compra(q, ls); if(!c.grupo){console.log("compra falla",JSON.stringify(c.fin?.d??c.error).slice(0,300));continue;}
  for (const o of c.grupo.orders){ const t=sql(`select id from "order" where id='${o.id}'`); const s=o.seller.id; const tot=(await pide(`${A}/admin/orders/${o.id}?fields=id,total`,{h:admin})).d.order.total;
    const p=await P(`${L}/store/orders/${o.id}/manual-payments`,{amount:tot,currency_code:"usd",method:"transfer",reference:ref+"-"+o.display_id,seller_id:s},q.h); ids.push([o.id,o.display_id,tot,p.s]); }
}
console.log("pedidos",JSON.stringify(ids));
// tiendas pendientes
for (const n of ["Calzado Yusimi","Ropa Falsa SA"]) { const d=await comprador(n.split(" ")[0].toLowerCase()+n.split(" ")[1].toLowerCase()); const b={name:n,description:"Tienda de prueba con descripcion suficiente",public_email:d.email};
 const a=await P(L+"/store/agestyles/store-application",b,d.h); const s=await P(L+"/store/agestyles/store-application/submit",b,d.h); console.log(n,d.email,a.s,s.s,JSON.stringify(s.d).slice(0,250)); }
console.log("cat",(await P(N+"/vendor/agestyles/category-requests",{name:"Ropa de playa",reason:"Vendo trajes de bano"},moda.h)).s);
console.log("sub",JSON.stringify(await P(N+"/vendor/agestyles/subdomain",{name:"modamalecon"},moda.h)).slice(0,300));
const pl=(await pide(N+"/vendor/agestyles/plan",{h:moda.h})).d; console.log("planes",JSON.stringify(pl).slice(0,700));
const pg=pl.payable?.[0]; if(pg) console.log("pago plan",JSON.stringify(await P(N+"/vendor/agestyles/plan/payments",{plan_id:pg.id,period:"monthly",currency:"usd",reference:"PLAN-77"},moda.h)).slice(0,300));
const n=await P(N+"/vendor/agestyles/products",{title:"Camisa de lino nueva",description:"Camisa fresca",categories:[{id:sql("select id from product_category where deleted_at is null limit 1")}],variants:[{title:"Default"}]},moda.h); console.log("prod",n.s,n.d.product?.status,JSON.stringify(n.d).slice(0,200));
console.log(sql("select event_code, count(*) from agestyles_notification group by 1 order by 1"));
console.log(sql("select id,name,parent_category_id,is_active from product_category where deleted_at is null order by rank"));
J
cp /tmp/d.mjs agestyles/lab/d.mjs; node agestyles/lab/d.mjs
