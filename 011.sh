q() { docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
tel tap "Cerrar definitivamente"; sleep 2; tel campo 0 "Datos de contacto falsos"; tel tap Confirmar; sleep 6; tel foto a; q "select name,status,status_reason from seller where name like '%Belleza%'"
tel tap "Abrir menú"; sleep 2; tel tap "Cerrar sesión"; sleep 5; entra.sh belleza | tail -1; sleep 3; tel foto b; tel ui | grep "^\*"; tel tap "Cerrar sesión"; sleep 4; tel foto c
q "update seller set status='open', status_reason=null where name like '%Belleza%'"
hoja h.jpg a.jpg b.jpg c.jpg
