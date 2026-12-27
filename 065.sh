. $T/f.sh
bash $T/corre.sh <<'J'
const ob=(await ofertas(bodega.id)).filter(o=>o.inventory_quantity>=3);const luis=await comprador("luis");
const r=await compra(luis,[[ob[0],2],[ob[1],1]],{envio:"pickup"});const id=r.grupo?.orders?.[0]?.id;
console.log(ob[0].sku,"x2",ob[1].sku,"x1");
console.log(id?sql(`select li.title, oi.quantity, ii.sku, ri.quantity from order_item oi join order_line_item li on li.id=oi.item_id join reservation_item ri on ri.line_item_id=li.id join inventory_item ii on ii.id=ri.inventory_item_id where oi.order_id='${id}'`):JSON.stringify(r.error??r.fin).slice(0,300));
J
adb shell cmd uimode night yes; adb shell settings put system font_scale 1.3
entra.sh bodega; sleep 4; tel foto a; tel tap Pedidos 1; sleep 4; tel xy 756 2250; sleep 4; tel foto b; tel tap "Ver Pedido"; sleep 4; tel foto c; tel tap Cerrar; tel tap Inventario; sleep 5; tel foto d; tel tap Más; tel tap Comisiones; sleep 5; tel foto e; tel atras; tel tap Productos; sleep 4; tel tap "Nuevo producto"; sleep 4; tel baja; tel foto f
hoja h1.jpg a.jpg b.jpg c.jpg; hoja h2.jpg d.jpg e.jpg f.jpg; tel fallos | tail -5
adb shell cmd uimode night no; adb shell settings put system font_scale 1.0
