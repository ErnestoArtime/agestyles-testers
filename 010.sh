q() { docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
q "update seller set status='pending_approval' where name like '%ElectroHogar%'"
entra.sh electrohogar | tail -1; sleep 3; tel foto a; q "update seller set status='open' where name like '%ElectroHogar%'"
tel tap Más; sleep 2; tel tap "Cuenta"; tel baja 3; tel tap "Cerrar sesión"; sleep 4
grep -n "admin@lab" $(which entra.sh) | head -3
tel campo 0 admin@lab.example; tel campo 1 Laboratorio-2026; tel tap Continuar; sleep 8; tel tap "Abrir menú"; sleep 2; tel tap Tiendas; sleep 5; tel tap "Belleza Vedado"; sleep 4; tel tap "Cerrar definitivamente"; sleep 2; tel ui | grep "F\|Confirmar"; tel campo 0 "Datos de contacto falsos"; tel foto b; adb shell input keyevent 111; tel tap Confirmar; sleep 6; tel foto c; q "select name,status,status_reason from seller"
hoja h.jpg a.jpg b.jpg c.jpg
