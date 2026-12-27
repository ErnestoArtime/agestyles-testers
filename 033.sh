. $T/f.sh
q(){ db "select l.stocked_quantity from inventory_level l join inventory_item i on i.id=l.inventory_item_id where i.sku like 'DEMO-JUGUETERIA-PELOTA%'"; }
db "\dt *sale*"
ir n agent-sale 5; tel tap "Añadir Pelota"; finx; q
red 3000 0; tel tap "Confirmar pedido"; adb shell "input tap 540 1345; sleep 1; svc wifi disable; svc data disable"; sleep 6; tel foto s1; sleep 10; tel foto s2; q; tail -2 $T/puerta.log | cut -c1-110
red 0 0; adb shell "svc wifi enable; svc data enable"; sleep 12; tel foto s3; tel ui | tail -8
tel tap "Confirmar pedido"; sleep 1; tel tap "Sí, registrar"; sleep 5; tel foto s4; q; tail -4 $T/puerta.log | cut -c1-110
hoja a.jpg s1.jpg s2.jpg s3.jpg s4.jpg
