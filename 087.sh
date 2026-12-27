S=$(cat /tmp/bel)
entra.sh belleza; ir Cupones; tel tap Pausar 0; sleep 2; tel foto a; tel ui | sed -n 5,16p; pon 0 "OTRO5"; busc "Crear cup"; tel tap "Crear cupón"; sleep 2; tail -1 $T/puerta.log
cat > /tmp/cup.mjs <<'E'
const L="http://127.0.0.1:8787",K={"x-publishable-api-key":"pk_1ab0000000000000000000000000000000000000000000000000000000000001","content-type":"application/json"};
const j=async(p,b)=>(await fetch(L+p,{method:b?"POST":"GET",headers:K,body:b?JSON.stringify(b):undefined})).json();
const r=(await j("/store/regions")).regions[0].id; const o=(await j(`/store/offers?region_id=${r}&seller_id=${process.argv[2]}&limit=10&fields=%2Binventory_quantity`)).offers.find(x=>x.inventory_quantity>0);
const c=(await j("/store/carts",{region_id:r})).cart; await j(`/store/carts/${c.id}/line-items`,{offer_id:o.id,quantity:1});
for(const code of ["BELLA10","MENOS3","OTRO5","NOEXISTE"]) console.log(code,JSON.stringify(await j("/store/agestyles/cart-coupon",{cart_id:c.id,code})).slice(0,200));
E
node /tmp/cup.mjs $S
