q(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
q "select s.id,s.name,s.handle,s.status from seller s"
q "select p.title, count(distinct v.id), count(distinct i.id), string_agg(distinct v.title, ',') from product p left join product_variant v on v.product_id=p.id left join image i on i.product_id=p.id group by 1"
q "select so.name, so.price_type, so.id, l.seller_id from shipping_option so left join fulfillment_shipping_option_seller_seller l on l.shipping_option_id=so.id where so.deleted_at is null"
q "select p.code,p.status,p.is_automatic,p.\"limit\",p.used from promotion p"
q "select * from agestyles_sales_agent" | cut -c1-300
q "\d agestyles_restock_watch"
q "select p.title,v.title,o.sku,il.stocked_quantity,il.reserved_quantity from inventory_level il join inventory_item ii on ii.id=il.inventory_item_id join offer_inventory_item oi on oi.inventory_item_id=ii.id join offer o on o.id=oi.offer_id join product_variant v on v.id=o.variant_id join product p on p.id=v.product_id order by 1,2"
