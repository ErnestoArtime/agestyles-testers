q(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
bash $T/corre.sh <<'J'
for(const [n,t] of [["gestor",gestor],["lectura",lectura],["almacen",almacen]]){const r=await pide(N+"/vendor/members/me?fields=id,role_id,permissions",{h:t.h});console.log(n,r.s,JSON.stringify(r.d));}
J
q "select id,role_id,metadata,is_owner from seller_member"
q "select table_name,column_name from information_schema.columns where column_name ilike '%permission%' or column_name ilike '%role%'" | head -20
