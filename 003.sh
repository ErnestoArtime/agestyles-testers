sql() { docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
echo "producto creado y su oferta:"; sql "select p.title,p.status,v.title,v.sku,(select count(*) from offer o where o.variant_id=v.id and o.deleted_at is null) ofertas,(select count(*) from product_variant_inventory_item i where i.variant_id=v.id) inv from product p join product_variant v on v.product_id=p.id where p.title='Camisa editada'"
sql "\d offer" | head -40
