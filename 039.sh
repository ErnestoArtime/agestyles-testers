adb shell cmd connectivity airplane-mode enable; sleep 4
tel tap Volver; sleep 1; tel tap Pedidos 0; sleep 6; tel foto a; tel ui | sed -n 3,20p; tel sube 6; tel tap "Nuevo pedido manual"; sleep 5; tel tap "DEMOMODA"; tel tap "Añadir Vestido" 0; sleep 1; tel baja 2; tel foto b; tel ui | tail -16; tel tap "Confirmar pedido cobrado"; sleep 2; tel tap "Sí, registrar"; sleep 5; tel sube 5; tel foto c; tel ui | head -14
adb shell cmd connectivity airplane-mode disable; sleep 25; tel foto d; tel ui | head -12
hoja s.jpg a.jpg b.jpg c.jpg d.jpg
docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "select id,agent_id,total,status,note,created_at from agestyles_agent_sale order by created_at desc limit 3"
