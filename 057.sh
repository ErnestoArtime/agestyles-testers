# u: texto compacto de la pantalla sin repetidos
u(){ tel ui | awk '{l=$0; sub(/ \[[^][]*\]$/,"",l); t=l; sub(/^[*F!+ ]+/,"",t); if(!(t in v)){v[t]=1; m=l; sub(t".*","",m); printf "%s | ", l}} END{print ""}' | sed 's/  */ /g'; }
sql(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
f(){ tel foto $1; }
# vend TIENDA METODO RUTA [json]: API como propietario
vend(){ local e="agestylesdevelop+demo-$1@gmail.com" p=$(grep "demo-$1@" $T/cuentas.txt | grep -oE '"password":"[^"]+' | cut -d'"' -f4) B=http://127.0.0.1:8787; [ -n "$BASE" ] && B=$BASE
 local k=$(curl -s $B/auth/member/emailpass -H 'content-type: application/json' -d "{\"email\":\"$e\",\"password\":\"$p\"}" | jq -r .token)
 local s=$(sql "select id from seller where handle='demo-$1'")
 curl -s -X $2 "$B$3" -H "authorization: Bearer $k" -H "x-seller-id: $s" -H 'content-type: application/json' ${4:+-d "$4"}; echo; }
eval "$(declare -f vend | sed 's#"$B$3"#"$B/negocio$3"#; s#$B/auth#http://127.0.0.1:19081/auth#')"
# pon N texto: sustituye el campo visible N
pon(){ tel campo $1 ""; tel borra ${3:-30}; tel escribe "$2"; tel atras; sleep .7; }
# busca TEXTO: en Catálogo, busca de cero
busca(){ tel tap "Catálogo" >/dev/null; tel tap "Borrar búsqueda" >/dev/null; tel campo 0 "$1"; adb shell input keyevent 66; sleep 4; }
# adm METODO RUTA [json]
adm(){ local k=$(curl -s http://127.0.0.1:19081/auth/user/emailpass -H 'content-type: application/json' -d '{"email":"admin@lab.example","password":"Laboratorio-2026"}' | jq -r .token); curl -s -X $1 "http://127.0.0.1:8787/admin-app$2" -H "authorization: Bearer $k" -H 'content-type: application/json' ${3:+-d "$3"}; echo; }
tel tap "Enviar otro"; sleep 1; tel baja; tel tap Efectivo; sleep 1; tel campo 0 "EF-1"; tel atras; tel tap "Elegir imagen"; sleep 4; tel tap "Photo taken"; sleep 3; tel tap "Enviar comprobante"; sleep 5; u | grep -o "Pago del.*Caf"
P=$(sql "select id from agestyles_manual_payment order by created_at desc limit 1"); adm POST /admin/manual-payments/$P/verify '{}' | cut -c1-200
tel tap "Actualizar estado"; sleep 3;  u | grep -o "Pago del.*Caf"; f c1
O=$(sql "select id from \"order\" where display_id=4"); R=$(adm GET /admin/agestyles/orders/$O/returns); echo "$R" | cut -c1-400; I=$(echo "$R" | jq -r '.lines[0].id'); adm POST /admin/agestyles/orders/$O/returns "{\"item_id\":\"$I\",\"quantity\":1,\"remaining\":1,\"reason\":\"Dañado\"}" | cut -c1-300
tel atras; sleep 3; u; f c2; tel tap "Compra 3"; sleep 4; tel ui; f c3; tel atras; sleep 1; tel tap Cuenta; sleep 3; u; f c4
hoja h.jpg c1.jpg c2.jpg c3.jpg c4.jpg
