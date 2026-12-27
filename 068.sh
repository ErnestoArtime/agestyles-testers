q "select column_name from information_schema.columns where table_name='member_invite'" | tr '\n' ' '
tk=$(q "select token_hash from member_invite limit 1" 2>/dev/null)
curl -s -o - -w ' %{http_code}\n' -XPOST "http://127.0.0.1:8787/negocio/vendor/members/invites/accept" -H 'content-type: application/json' -d '{"token":"x"}'
curl -s -w ' %{http_code}\n' -XPOST "http://127.0.0.1:8787/negocio/vendor/members/invites/accept?token=x" -H 'content-type: application/json' -d '{}'
# aceptar por la pantalla con el correo invitado
tel campo 0 Nueva; tel atras; tel campo 1 Persona; tel atras; tel campo 2 nueva@lab.example; tel atras; tel campo 3 Laboratorio-2026; tel atras; tel tap "Crear mi acceso"; sleep 5; tel foto a; tail -5 $T/puerta.log; tel ui | head -12
entra.sh moda-malecon; ir "Equipo y permisos"; tel tap "Jorge"; tel tap "Revocar"; sleep 1; tel foto b; tel tap "Quitar del equipo"; sleep 3; tel foto c; tail -2 $T/puerta.log | cut -c1-150;
hoja h.jpg a.jpg b.jpg c.jpg
