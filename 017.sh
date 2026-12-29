. $T/ay.sh
cat > $T/dir.mjs <<'J'
const u=N+"/vendor/agestyles/store-info"; const {info}=(await pide(u,{h:moda.h})).d;
const r=await P(u,{...info,address:{line:"San Rafael 210",area:"Centro",city:"Centro Habana",reference:"al lado de la farmacia"},fulfillment:{pickup:true,delivery:true,delivery_note:"Entregamos en 24-48 h"},hours:{mon:[["09:00","17:00"]]}},moda.h); console.log(r.s,JSON.stringify(r.d).slice(0,500));
const r2=r.s<300?0:await P(u,{...info,address:{line:"San Rafael 210",area:"Centro",city:"Centro Habana",reference:"al lado de la farmacia"},fulfillment:{pickup:true,delivery:true,delivery_note:"Entregamos en 24-48 h"}},moda.h); if(r2)console.log(r2.s,JSON.stringify(r2.d).slice(0,300));
J
cat $T/pre.mjs $T/dir.mjs > $T/uno.mjs; node $T/uno.mjs 2>&1 | tail -3
tel cierra tienda; tel abre tienda; tel tap "Buscar productos"; tel escribe "guayabera"; sleep 3; k; tel tap "Guayabera cl"; sleep 3; tel ui | grep -iE "talla|queda|^\*.* (S|M|L|XL) "; tel tap "M"; sleep 2; tel tap "Agregar al carrito"; sleep 4
tel tap "Carrito"; sleep 2; tel tap "Ir a pagar"; sleep 5; tel tap "Lo recojo"; sleep 1; pon "Número de tel" "51234567"; tel tap "Continuar"; sleep 6; tel foto q1; tel ui | grep -iE "recog|San Raf|Gratis"
Q "select i.sku,l.stocked_quantity,l.reserved_quantity from inventory_item i join inventory_level l on l.inventory_item_id=i.id where i.sku ilike '%guayab%'"
Q "update inventory_level set stocked_quantity=reserved_quantity, raw_stocked_quantity=raw_reserved_quantity where inventory_item_id in (select id from inventory_item where sku ilike '%guayab%')"
tel tap "Ir al pago"; sleep 5; tel foto q2; tel ui | tail -12 | head -8; tel tap "Realizar pedido"; sleep 8; tel foto q3; tel ui | tail -14
tel cierra tienda; tel abre tienda; tel tap "Carrito"; sleep 3; tel foto q4; tel ui | head -20
hoja h1.jpg q1.jpg q2.jpg q3.jpg q4.jpg; tel fallos
