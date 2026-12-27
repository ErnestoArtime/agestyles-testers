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
tel tap "Consultar a Demo"; sleep 4; adb shell dumpsys activity activities | grep -m1 ResumedActivity; adb shell dumpsys activity activities | grep -m3 -o "dat=[^ ]*"; f w1; tel abre tienda; u | cut -c1-200; tel atras; sleep 2; u | cut -c1-300; f w2
tel tap Carrito; sleep 2; u; tel tap Cuenta; sleep 2; tel tap "Iniciar sesión"; sleep 2; tel campo 0 "ana@lab.example"; tel campo 1 "Mala12345"; tel atras; tel tap "Iniciar sesión" 1; sleep 1; u | tail -c 200; tel campo 1 ""; tel borra 12; tel escribe "Larga-2026"; tel atras; tel tap "Iniciar sesión" 1; sleep 5; u; tel tap Carrito 0; sleep 4; u; f w3
hoja h.jpg w1.jpg w2.jpg w3.jpg
