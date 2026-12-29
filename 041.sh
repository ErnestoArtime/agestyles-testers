tel tap Volver; sleep 1; tel tap Pedidos 0; sleep 5; tel ui | sed -n 5,8p; tel tap "Nuevo pedido manual"; sleep 6
adb shell cmd connectivity airplane-mode enable; sleep 8
tel tap "agestylesdevelop+demo-moda-gestor" || tel tap DEMOMODA; tel tap "Añadir Vestido" 0; sleep 1; tel sube 3; tel foto a; tel ui | head -20; tel baja 3; tel foto b; tel tap "Confirmar pedido cobrado"; sleep 2; tel tap "Sí, registrar"; sleep 6; tel sube 5; tel foto c; tel ui | head -14; tel ui | tail -6
adb shell cmd connectivity airplane-mode disable; sleep 30; tel foto d; tel ui | head -12
hoja s.jpg a.jpg b.jpg c.jpg d.jpg
docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "select id,agent_id,total,status,note,created_at from agestyles_agent_sale order by created_at desc limit 3"
node "$T/p40.mjs"
