grep -a " 403 " $T/puerta.log | tail -12 | cut -c1-260
bash $T/corre.sh <<'J'
for(const u of ["/vendor/sellers?limit=50","/vendor/agestyles/permissions","/vendor/orders?limit=2&fields=id","/vendor/agestyles/commission-rules","/vendor/agestyles/agent-sales?limit=5","/vendor/agestyles/commission-withdrawals","/vendor/products?limit=1&fields=id,title","/vendor/agestyles/agent-sales?view=catalog"]){const r=await pide(N+u,{h:gestor.h});console.log(u,r.s,JSON.stringify(r.d).slice(0,u.includes("sellers")?1200:200));}
J
