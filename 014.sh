u() { tel ui | grep -vE "Abrir menú" | cut -c1-140; }
q() { docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
K="x-publishable-api-key: pk_1ab0000000000000000000000000000000000000000000000000000000000001"; L=http://127.0.0.1:8787
c=$(q "select id from cart order by created_at desc limit 1"); echo $c
curl -s -H "$K" "$L/store/agestyles/shipping-options?cart_id=$c" | head -c 1500; echo
tel tap "Ir a pagar"; sleep 6; tel foto a1; u | head -40
q "insert into seller_member(id,seller_id,member_id,role_id,is_owner) select 'selmem_lab1', s.id, m.id, 'role_seller_administration', false from seller s, member m where s.handle='demo-bodega' and m.email like '%demo-moda-malecon@%'"
entra.sh moda-malecon; tel foto b1; u | head -20
tel tap "Demo · Moda"; sleep 6; tel foto b2; tel tap Más; sleep 2; tel foto b3; u | head -24
tel tap "Abrir menú"; sleep 2; tel foto b4
hoja h1.jpg a1.jpg b1.jpg b2.jpg b3.jpg b4.jpg
