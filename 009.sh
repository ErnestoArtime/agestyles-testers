sql() { docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
tel tap "Cancelar" 0; sleep 1; tel tap "Guardar cambios"; sleep 5; tel foto 1; tel ui | head -24
sql "select c.status,a.action,a.details from product_change c join product_change_action a on a.product_change_id=c.id where c.status='pending' order by a.ordering"
grep -a changes $T/puerta.log | tail -6
A=$(curl -s -XPOST -H 'content-type: application/json' -d '{"email":"admin@lab.example","password":"Laboratorio-2026"}' http://127.0.0.1:8787/admin-app/auth/user/emailpass | python3 -c "import json,sys;print(json.load(sys.stdin).get('token',''))")
id=$(sql "select id from product_change where status='pending' limit 1"); curl -s -XPOST -H "authorization: Bearer $A" -H 'content-type: application/json' -d '{}' http://127.0.0.1:8787/admin-app/admin/product-changes/$id/confirm | head -c 300; echo
sql "select p.title,v.title,v.sku from product p join product_variant v on v.product_id=p.id where p.title like 'Vestido%' and v.deleted_at is null"
