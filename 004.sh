# u: texto compacto de la pantalla sin repetidos
u(){ tel ui | awk '{l=$0; sub(/ \[[^][]*\]$/,"",l); t=l; sub(/^[*F!+ ]+/,"",t); if(!(t in v)){v[t]=1; m=l; sub(t".*","",m); printf "%s | ", l}} END{print ""}' | sed 's/  */ /g'; }
sql(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
f(){ tel foto $1; }
hoja h.jpg ../001/a.jpg ../002/menu.jpg ../002/filtros.jpg ../002/orden.jpg
sql "select p.handle,p.status,s.name,o.id is not null, (select sum(stocked_quantity-reserved_quantity) from offer_inventory_item oi join inventory_level l on l.inventory_item_id=oi.inventory_item_id where oi.offer_id=o.id), v.title,(select string_agg(pr.amount||pr.currency_code,',') from offer_offer_pricing_price x join price pr on pr.price_set_id=x.price_set_id where x.offer_id=o.id) from product p join product_variant v on v.product_id=p.id left join offer o on o.variant_id=v.id left join seller s on s.id=o.seller_id where p.deleted_at is null order by 1"
tel tap "Quitar la búsqueda"; sleep 3
tel tap Filtros; sleep 2; tel ui | grep -n "F "; tel campo 1 ""; tel borra 4; tel escribe 10; adb shell input keyevent 66; sleep 1; u; f f1; tel tap "Ver "; sleep 3; u; f f2
tel tap Filtros; sleep 1;tel tap Restablecer; sleep 1; tel tap "M" ; u; tel tap "Azul"; u; f f3; tel baja; tel baja; tel baja; u; f f4; hoja h2.jpg f1.jpg f2.jpg f3.jpg f4.jpg
