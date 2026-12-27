q() { docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
q "update seller set status='suspended', status_reason='Faltan los datos de contacto' where name like '%Belleza%'"
tel abre negocio; sleep 2; tel tap Continuar; sleep 7; tel foto a; tel tap "Cerrar sesión"; sleep 4; tel foto b; q "update seller set status='open', status_reason=null where name like '%Belleza%'"
K=$(curl -s -X POST http://127.0.0.1:19081/auth/user/emailpass -H 'content-type: application/json' -d '{"email":"admin@lab.example","password":"Laboratorio-2026"}' | sed 's/.*"token":"\([^"]*\)".*/\1/')
curl -s -X POST http://127.0.0.1:19081/admin/agestyles/maintenance -H "authorization: Bearer $K" -H 'content-type: application/json' -d '{"enabled":true,"title":"Volvemos pronto","message":"Estamos mejorando la tienda.","back_at":null}' | cut -c1-200; echo
tel cierra tienda; tel abre tienda; sleep 9; tel foto c; tel ui | head -20
hoja h.jpg a.jpg b.jpg c.jpg; tel fallos
