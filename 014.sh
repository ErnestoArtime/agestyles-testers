sq() { docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
inv() { tel campo 0 "$1"; tel atras; tel tap "$2"; tel tap "Crear invitación"; sleep 5; }
tel borra 1; f=0; tel xy 500 1105; tel borra 8; inv nuevo1@lab.example "Gestor de pedidos"; tel foto e3; $T/u.sh 14
tel tap Invitar; sleep 1; inv nuevo1@lab.example "Contabilidad"; tel foto e4; $T/u.sh 8
tel tap Recargar >/dev/null; sleep 3; tel xy 500 1105 ; tel foto e5; $T/u.sh 12
sq "select table_name from information_schema.tables where table_name ~ 'invite'"; sq "select email,token,role_id,expires_at,accepted from member_invite where email like 'nuevo%'"
hoja h.jpg e2.jpg e3.jpg e4.jpg e5.jpg
