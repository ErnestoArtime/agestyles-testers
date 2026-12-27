. $T/f.sh
q(){ db "select count(*) from \"order\""; db "select i.sku,l.stocked_quantity,l.reserved_quantity from inventory_level l join inventory_item i on i.id=l.inventory_item_id where i.sku like 'DEMO-JUGUETERIA-PELOTA%'"; }
q; red 0 503; adb shell input tap 540 2189; sleep 1; tel foto s1; sleep 3; tel foto s2; tel ui | tail -4
red 3000 0; finx; Y=$(tel ui | grep "^\* Confirmar" ); echo "$Y"; tel tap "Confirmar pedido"; adb shell "input tap 540 2189; input tap 540 2189"; tel foto s3; sleep 12; tel foto s4; red 0 0; q; tail -5 $T/puerta.log | cut -c1-110; tel ui | head -30
hoja a.jpg s1.jpg s2.jpg s3.jpg s4.jpg
