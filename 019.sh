. $T/ay.sh
tel ui | head -8; tel atras; tel tap "Reintentar"; sleep 6; tel tap "Buscar productos"; tel escribe "champu"; sleep 3; k; tel tap "Champú de coco, "; sleep 3; tel tap "Agregar al carrito"; sleep 2; tel foto s1; sleep 2; tel tap "Carrito"; sleep 2; tel ui | grep art
adb shell svc wifi disable; adb shell svc data disable; tel cierra tienda; tel abre tienda; sleep 4; tel tap "Carrito"; sleep 4; tel foto s2; tel ui | head -8
adb shell svc wifi enable; adb shell svc data enable; sleep 25; tel foto s3; tel ui | head -8; tel tap "Catálogo"; sleep 3; tel foto s4; tel ui | head -8
tel tap "Reintentar"; sleep 6; tel tap "Carrito"; sleep 3; tel foto s5; tel ui | head -8
Q "update inventory_level set stocked_quantity=reserved_quantity, raw_stocked_quantity=raw_reserved_quantity where inventory_item_id in (select id from inventory_item where sku ilike '%champu%')"
tel tap "Ir a pagar"; sleep 5; tel tap "Lo recojo"; pon "Número de tel" "51234567"; tel tap "Continuar"; sleep 6; tel foto s6; tel ui | grep -iE "exist|recog|dispon"; tel tap "Ir al pago"; sleep 5; tel tap "Realizar pedido"; sleep 1; tel foto s7; tel ui | tail -5; sleep 1; tel foto s8
hoja h1.jpg s1.jpg s2.jpg s3.jpg s4.jpg s5.jpg s6.jpg s7.jpg s8.jpg; tel fallos
