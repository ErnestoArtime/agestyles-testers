# u: texto compacto de la pantalla sin repetidos
u(){ tel ui | awk '{l=$0; sub(/ \[[^][]*\]$/,"",l); t=l; sub(/^[*F!+ ]+/,"",t); if(!(t in v)){v[t]=1; m=l; sub(t".*","",m); printf "%s | ", l}} END{print ""}' | sed 's/  */ /g'; }
sql(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
f(){ tel foto $1; }
sql "select so.name, so.metadata, so.price_type, s.name from shipping_option so left join fulfillment_shipping_option_seller_seller x on x.shipping_option_id=so.id left join seller s on s.id=x.seller_id"
sql "select name, metadata from seller"
sql "select id,is_enabled from payment_provider"; sql "select * from region_payment_provider"
tel tap "Ver los productos de Demo · Moda"; sleep 5; u; f t3; tel baja 2; u; f t4; tel sube 3; tel tap "Seguir"; sleep 2; u; f t5; hoja h.jpg t1.jpg ../010/t1.jpg ../010/t2.jpg t3.jpg t4.jpg t5.jpg;hoja h.jpg ../010/t1.jpg ../010/t2.jpg t3.jpg t4.jpg t5.jpg
