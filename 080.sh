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
# cli METODO RUTA [json] como ana
cli(){ local k=$(curl -s http://127.0.0.1:19081/auth/customer/emailpass -H 'content-type: application/json' -d '{"email":"ana@lab.example","password":"Larga-2026"}' | jq -r .token); curl -s -X $1 "http://127.0.0.1:8787$2" -H "authorization: Bearer $k" -H "x-publishable-api-key: pk_1ab0000000000000000000000000000000000000000000000000000000000001" -H 'content-type: application/json' ${3:+-d "$3"}; echo; }
O=$(sql 'select id from "order" where display_id=7'); k=$(curl -s http://127.0.0.1:19081/auth/member/emailpass -H 'content-type: application/json' -d "$(grep demo-moda-malecon@ $T/cuentas.txt | sed 's/.*DEMO_CREDENTIAL //' | jq -c '{email,password}')" | jq -r .token); s=$(sql "select id from seller where handle='demo-moda-malecon'")
for m in POST PATCH; do curl -s -X $m "http://127.0.0.1:8787/negocio/vendor/agestyles/orders/$O/cancel" -H "authorization: Bearer $k" -H "x-seller-id: $s" -H 'content-type: application/json' | cut -c1-200; echo; done
curl -s -X POST "http://127.0.0.1:19081/vendor/agestyles/orders/$O/cancel" -H "authorization: Bearer $k" -H "x-seller-id: $s" -H 'content-type: application/json' -d '{}' | cut -c1-300
sleep 6; tel tap "Navigate up"; sleep 1; tel cierra tienda; tel abre tienda; tel tap Cuenta; sleep 3; tel tap "Ver todos"; sleep 4; u | cut -c1-300; tel xy 500 400; sleep 5; u; f a0; tel atras; tel atras; tel tap "Notificaciones, "; sleep 3; u | cut -c1-400; f a1; sql "select display_id,status from \"order\" where id='$O'"
hoja h.jpg a0.jpg a1.jpg
