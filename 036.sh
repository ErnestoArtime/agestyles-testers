q(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
q "select tablename from pg_tables where tablename ilike '%line_item%'"
q "select line_item_id,inventory_item_id,quantity,deleted_at,description from reservation_item"
for t in $(q "select tablename from pg_tables where tablename ilike '%line_item%offer%' or tablename ilike '%offer%line%'"); do echo $t; q "select * from $t"; done
q "select id,sku,variant_id from offer where sku in ('AS-5E2QET0V','DEMO-MODA-MALECON-VESTIDO-LINO-2')"
q "select * from order_item"
