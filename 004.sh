q() { docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
q "select count(*) from agestyles_agent_sale"; tel tap "Añadir Vestido de lino · M"; sleep 1; tel baja 3; tel foto a; tel ui | grep "^\*" | tail -12; tel tap "Registrar" || tel tap "Cobrar" || tel tap "Guardar"; sleep 5; tel foto b; tel ui | tail -22; q "select count(*) from agestyles_agent_sale"
tel cierra negocio; tel abre negocio; sleep 6; tel foto c; tel ui | tail -22
adb shell cmd connectivity airplane-mode disable; sleep 25; tel foto d; q "select count(*), max(created_at) from agestyles_agent_sale"; q "select reason, created_at, quantity_after from agestyles_inventory_movement order by created_at desc limit 1"; tel ui | tail -10; hoja h.jpg a.jpg b.jpg c.jpg d.jpg; tel fallos
