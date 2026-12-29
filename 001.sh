sq(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
cat $T/cuentas.txt | cut -c1-160
sq "select s.name,s.id,count(ps.*) from seller s left join product_seller ps on ps.seller_id=s.id group by 1,2"
sq "select name,id,is_variant_axis,is_active,product_id from product_attribute where product_id is null"
sq "select status,count(*) from product group by 1"
entra.sh moda-malecon; tel foto inicio; tel ui
tel tap Productos; sleep 4; tel foto productos; tel ui
