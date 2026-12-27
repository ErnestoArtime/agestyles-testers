# u: texto compacto de la pantalla sin repetidos
u(){ tel ui | awk '{l=$0; sub(/ \[[^][]*\]$/,"",l); t=l; sub(/^[*F!+ ]+/,"",t); if(!(t in v)){v[t]=1; m=l; sub(t".*","",m); printf "%s | ", l}} END{print ""}' | sed 's/  */ /g'; }
sql(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
f(){ tel foto $1; }
sql "\d offer_offer_pricing_price" | head -20
sql "select p.title,p.status,s.name,o.id is not null,o.deleted_at is null, (select sum(stocked_quantity-reserved_quantity) from offer_inventory_item oi join inventory_level l on l.inventory_item_id=oi.inventory_item_id where oi.offer_id=o.id), v.title from product p join product_variant v on v.product_id=p.id left join offer o on o.variant_id=v.id left join seller s on s.id=o.seller_id where p.deleted_at is null order by 1"
tel tap "Ver 1"; sleep 2; u
tel ui | grep "USD"; tel xy 280 1100; sleep 4; u; f p1; tel baja; u; f p2; tel baja 2; u; f p3; hoja h.jpg p1.jpg p2.jpg p3.jpg
