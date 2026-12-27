sq() { docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
grep "product-changes" $T/puerta.log | tail -6 | cut -c1-400
sq "select c.id,c.status,p.id,p.title,p.status,p.deleted_at,c.created_by, c.created_at from product_change c join product p on p.id=c.product_id where p.title like 'Rol%'"
sq "select a.action,a.details,a.product_change_id from product_change_action a join product p on p.id=a.product_id where p.title like 'Rol%'" | cut -c1-300
grep -n "expected\|error" $T/api.log | tail -6 | cut -c1-300
