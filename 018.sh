. $T/ay.sh
tel tap "Quitar Guayabera"; sleep 3; tel foto r1; tel ui | head -10
tel tap "Catálogo"; sleep 3; tel ui | head -3; tel tap "Guardar Mochila escolar"; sleep 3; tel tap "Favoritos"; sleep 5; tel foto r2; tel ui | head -20
Q "update inventory_level set stocked_quantity=reserved_quantity, raw_stocked_quantity=raw_reserved_quantity where inventory_item_id in (select id from inventory_item where sku ilike '%mochila%')"
sleep 65; tel cierra tienda; tel abre tienda; tel tap "Favoritos"; sleep 5; tel foto r3; tel ui | sed -n 1,20p
adb shell svc wifi disable; adb shell svc data disable; tel cierra tienda; tel abre tienda; sleep 6; tel foto r4; tel ui | head -12; tel tap "Favoritos"; sleep 5; tel foto r5; tel ui | head -12; tel tap "Carrito"; sleep 4; tel foto r6; tel ui | head; tel tap "Cuenta"; sleep 5; tel foto r7; tel ui | head -10
adb shell svc wifi enable; adb shell svc data enable; sleep 12
tel tap "Catálogo"; sleep 3; tel tap "Abrir men"; sleep 2; tel foto r8; tel ui; 
hoja h1.jpg r1.jpg r2.jpg r3.jpg r4.jpg r5.jpg r6.jpg r7.jpg r8.jpg; tel fallos
