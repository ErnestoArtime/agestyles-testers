. $T/f.sh
q(){ db "select l.stocked_quantity from inventory_level l join inventory_item i on i.id=l.inventory_item_id where i.sku like 'DEMO-JUGUETERIA-PELOTA%'"; }
tel tap Reintentar; sleep 3; tel foto s0; finx; tel tap "Confirmar pedido"; sleep 1; tel tap "Sí, registrar"; sleep 5; tel foto s1; echo stock $(q); db "select id,total,created_at from agestyles_agent_sale order by created_at" || db "select * from agestyles_agent_sale" | cut -c1-200
ir n inventory 6; tel ui | grep -A8 "Pelota"; tel foto i0
red 3000 0; N=$(tel ui | grep "^\* Registrar alta" | wc -l); tel tap "Registrar alta" 2; adb shell "svc wifi disable; svc data disable"; sleep 12; tel foto i1; red 0 0; adb shell "svc wifi enable; svc data enable"; sleep 10; echo stock $(q); tail -3 $T/puerta.log | cut -c1-120
red 3000 0; tel tap "Reintentar"; sleep 4; for i in 1 2 3; do adb shell input tap 805 1628 & done; wait; sleep 10; tel foto i2; red 0 0;  tail -6 $T/puerta.log | cut -c1-120;echo stock $(q)
hoja a.jpg s0.jpg s1.jpg i0.jpg i1.jpg i2.jpg
