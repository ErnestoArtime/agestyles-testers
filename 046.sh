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
tel atras; sleep 2; tel tap "Aumentar cantidad de"; f a0; sleep 1; u | tail -c 200; tel tap "Reducir cantidad"; sleep 3; tel tap "Ir a pagar"; sleep 4; tel tap Continuar; sleep 5; tel tap "Entrega a domicilio"; sleep 1; tel tap "Ir al pago"; sleep 5; u | cut -c 1-400; f a1
sql "select pr.id,pr.amount,pr.currency_code from price pr join offer_offer_pricing_price x on x.price_id=pr.id join offer o on o.id=x.offer_id join product_variant v on v.id=o.variant_id where v.title='1 kg'"
sql "update price set amount=18, raw_amount='{\"value\":\"18\",\"precision\":20}' where id in (select x.price_id from offer_offer_pricing_price x join offer o on o.id=x.offer_id join product_variant v on v.id=o.variant_id where v.title='1 kg')"
tel tap "Realizar pedido"; sleep 5; u; f a2; tail -4 $T/puerta.log | cut -c1-500
sql "select o.display_id, os.totals->>'current_order_total' from \"order\" o join order_summary os on os.order_id=o.id order by o.created_at desc limit 3"
hoja h.jpg a0.jpg a1.jpg a2.jpg
