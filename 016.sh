sql() { docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
grep -a "product-changes" $T/puerta.log | tail -3
echo "--- avisos"; sql "\dt *restock*"; sql "select * from agestyles_restock_request order by created_at desc limit 4"; sql "select p.title,p.status,v.title from agestyles_restock_watch w join product p on p.id=w.product_id left join product_variant v on v.product_id=p.id limit 8" 2>&1 | head; grep -a -iE "restock|stock-alert" $T/api.log | tail -5 | cut -c1-400
echo "--- catalogo"; K="x-publishable-api-key: pk_1ab0000000000000000000000000000000000000000000000000000000000001"; r=$(curl -s -H "$K" http://127.0.0.1:8787/store/regions | grep -oE 'reg_[A-Z0-9]+' | head -1)
curl -s -H "$K" "http://127.0.0.1:8787/store/agestyles/catalog?region_id=$r&q=laboratorio&limit=20" | python3 -c "
import json,sys
d=json.load(sys.stdin); print(d.get('count'),[(p.get('id'),p.get('title')) for p in d.get('products',d.get('cards',[]))])"
sql "select p.id,p.title,p.status,p.created_at from product p where p.title like 'Pul%' order by created_at"
