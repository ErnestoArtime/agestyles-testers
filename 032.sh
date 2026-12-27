. $T/f.sh
q(){ db "select count(*) from \"order\""; db "select i.sku,l.stocked_quantity,l.reserved_quantity from inventory_level l join inventory_item i on i.id=l.inventory_item_id where i.sku like 'DEMO-JUGUETERIA-PELOTA%'"; }
red 0 503; tel tap "Confirmar pedido"; tel tap "Sí, registrar"; sleep 1; tel foto s1; sleep 3; tel foto s2; tel ui | grep -i "confirmar\|total"
finx; red 3000 0; tel tap "Confirmar pedido"; Y=$(tel ui | grep "Sí, reg"|head -1); adb shell "input tap 540 1345; input tap 540 1345; input tap 540 1345"; sleep 1; tel foto s3; sleep 14; tel foto s4; red 0 0; q; tail -5 $T/puerta.log | cut -c1-110; tel ui | head -12
hoja a.jpg s1.jpg s2.jpg s3.jpg s4.jpg
