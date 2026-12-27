bash $T/corre.sh <<'J'
const todas=[...(await ofertas(bodega.id)),...(await ofertas(moda.id)),...(await ofertas(belleza.id))].filter(o=>o.inventory_quantity>=3);const s=(x)=>todas.find(o=>o.sku.includes(x));const luis=await comprador("luis");
const prueba=async(a,b)=>{const r=await compra(luis,[[a,2],[b,1]],{envio:"pickup"});const id=r.grupo?.orders?.[0]?.id;if(!id)return console.log(a.sku,b.sku,JSON.stringify(r.error??r.fin).slice(0,200));
 const ci=sql(`select string_agg(v.title||' '||l.quantity, ' ; ' order by l.created_at, l.id) from cart_line_item l join product_variant v on v.id=l.variant_id where l.cart_id='${r.cart.id}'`);
 const f=sql(`select li.product_title||' x'||oi.quantity||' reserva '||ri.quantity||' '||ii.sku from order_item oi join order_line_item li on li.id=oi.item_id join reservation_item ri on ri.line_item_id=oi.item_id join inventory_item ii on ii.id=ri.inventory_item_id where oi.order_id='${id}'`).replaceAll("\n"," || ");console.log(r.grupo.orders[0].display_id,"carrito:",a.sku.slice(5),"x2 +",b.sku.slice(5),"x1 =>",f);};
await prueba(s("CAFE-MOLIDO-1"),s("GALLETAS"));await prueba(s("GALLETAS"),s("CAFE-MOLIDO-1"));await prueba(s("GALLETAS"),s("CAFE-MOLIDO-2"));await prueba(s("CAFE-MOLIDO-2"),s("GALLETAS"));
await prueba(s("PANTALON-CHINO-3"),s("BLUSA-ALGODON-2"));await prueba(s("BLUSA-ALGODON-2"),s("PANTALON-CHINO-3"));await prueba(s("SOMBRERO"),s("BLUSA-ALGODON-4"));
J
