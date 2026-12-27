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
tel tap "Avísame cuando"; sleep 3; u | tail -c 250; f a0; tel tap Cerrar; tel tap "Borrar búsqueda"; tel tap "Abrir menú"; sleep 1; tel xy 400 1020; sleep 2; tel tap "Moda, ver todo"; sleep 4; tel tap "Moda mujer"; sleep 4; tel tap Filtros; sleep 3; tel baja 2; u; f a1; tel tap "Ver "; sleep 2
adb shell cmd uimode night yes; sleep 3; f a2; tel tap Carrito; sleep 2; busca "vestido"; tel tap Agregar; sleep 3; f a3; tel tap "S"; tel tap "Agregar al"; sleep 3; tel tap Carrito; sleep 3; f a4; tel tap "Ir a pagar"; sleep 4; f a5
hoja h.jpg a0.jpg a1.jpg a2.jpg a3.jpg a4.jpg a5.jpg
