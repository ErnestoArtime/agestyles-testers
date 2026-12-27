docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "select id,name,type,is_active,is_variant_axis,is_filterable,metadata,product_id from product_attribute" ; docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "select * from product_category_attribute limit 20"
docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "select value from (select name as value from product_attribute_value) x limit 60" | tr '\n' ','
grep product-attributes $T/puerta.log | tail -5
