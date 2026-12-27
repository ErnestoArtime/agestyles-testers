tel campo 1 "pantal"; sleep 1; tel atras; tel ui | sed -n 12,40p; tel foto a1
tel ui | grep -i "pantal\|ropa\|moda"
docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "select id,name,parent_category_id from product_category where deleted_at is null" | head -60
docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "select a.name,count(v.id),min(v.name),max(v.name) from product_attribute a left join product_attribute_value v on v.attribute_id=a.id group by 1"
