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
vend moda-malecon POST /vendor/agestyles/coupons '{"code":"MODA10","kind":"percent","value":10,"per_buyer":2}' | cut -c1-600
vend moda-malecon POST /vendor/agestyles/coupons '{"code":"GRANDE","kind":"fixed","value":5,"min_subtotal":100}' | cut -c1-600
tel campo 0 "NADA"; f b0; tel atras; tel tap "Aplicar"; sleep 1; u | tail -c 200;  f b1; tel campo 0 ""; tel borra 6; tel escribe "GRANDE"; tel atras; tel tap "Aplicar"; sleep 1; u| tail -c 200; f b2;  tel campo 0 ""; tel borra 8; tel escribe "moda10"; tel atras; tel tap "Aplicar"; sleep 4; u; f b3
hoja h.jpg b0.jpg b1.jpg b2.jpg b3.jpg
