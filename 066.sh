bash $T/corre.sh <<'J'
const ob=(await ofertas(bodega.id)).filter(o=>o.inventory_quantity>=10);const luis=await comprador("luis");console.log(ob.map(o=>o.sku+":"+o.inventory_quantity).join(" "));
const by=Object.fromEntries(ob.map(o=>[o.sku,o]));let cruz=0,n=0;
const prueba=async(a,b)=>{const r=await compra(luis,[[a,2],[b,1]],{envio:"pickup"});const id=r.grupo?.orders?.[0]?.id;if(!id)return console.log(JSON.stringify(r.error??r.fin).slice(0,200));
 const f=sql(`select oi.quantity-ri.quantity from order_item oi join reservation_item ri on ri.line_item_id=oi.item_id where oi.order_id='${id}'`).split("\n").map(Number);const c=f.some(x=>x!==0);n++;if(c)cruz++;console.log(r.grupo.orders[0].display_id,a.sku,"x2 +",b.sku,"x1",c?"CRUZADO":"bien");};
for(let i=0;i<4;i++)await prueba(ob[0],ob[1]);
for(let i=0;i<3;i++)await prueba(ob[1],ob[0]);
console.log("cruzados",cruz,"de",n);
J
