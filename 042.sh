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
sql "select c.id,c.customer_id,c.email,c.completed_at,(select count(*) from cart_line_item i where i.cart_id=c.id and i.deleted_at is null) from cart c order by created_at desc limit 5"
tel tap "Explorar productos"; sleep 3; tel ui | grep "favoritos"; tel tap "Guardar Mochila"; sleep 2; f a0; tel campo 0 "cafe"; sleep 3; adb shell input keyevent 66; sleep 1; tel tap "Guardar Café"; sleep 1; tel tap Agregar; sleep 3; u; f a1; tel tap "1 kg"; sleep 1; tel tap "Aumentar cantidad"; tel tap "Agregar al carrito"; sleep 3; f a2; tel tap Favoritos; sleep 3; u; f a3
hoja h.jpg a0.jpg a1.jpg a2.jpg a3.jpg
