q(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
q "select id,name,is_active,parent_category_id from product_category order by 2"
q "select table_name from information_schema.tables where table_name ilike '%attribute%' or table_name ilike '%restock%' or table_name ilike '%famil%'"
q "select id,name,type,is_active,is_variant_axis,product_id from product_attribute limit 30"
