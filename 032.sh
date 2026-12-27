D=$(dirname $(which tel))
cat > $D/envio.mjs <<'E'
// envio.mjs handle lat lng [municipio] : tarifas que ve un comprador
const L="http://127.0.0.1:8787",K={"x-publishable-api-key":"pk_1ab0000000000000000000000000000000000000000000000000000000000001","content-type":"application/json"};
const j=async(p,b)=>{const r=await fetch(L+p,{method:b?"POST":"GET",headers:K,body:b?JSON.stringify(b):undefined});return r.json()};
const [,,sid,lat,lng,mun="Playa"]=process.argv;
const region=(await j("/store/regions")).regions[0].id;
const o=(await j(`/store/offers?region_id=${region}&seller_id=${sid}&limit=10&fields=%2Binventory_quantity`)).offers.find(x=>x.inventory_quantity>0);
const c=(await j("/store/carts",{region_id:region})).cart; await j(`/store/carts/${c.id}/line-items`,{offer_id:o.id,quantity:1});
const u=await j(`/store/carts/${c.id}`,{email:"x@lab.example",shipping_address:{first_name:"A",last_name:"B",address_1:"Calle 1",city:mun,province:"La Habana",country_code:"cu",phone:"51234567",metadata:lat?{lat:Number(lat),lng:Number(lng),agestyles_location:{lat:Number(lat),lng:Number(lng)}}:{}}}); if(u.message)console.log(u);
const e=await j(`/store/agestyles/shipping-options?cart_id=${c.id}`); for(const l of Object.values(e.shipping_options??{}))for(const x of l)console.log(x.name,"|",x.amount??x.calculated_price?.calculated_amount,"|",JSON.stringify(x.data??""),x.price_type,Object.keys(x).join(",").slice(0,300)); console.log(JSON.stringify({...e,shipping_options:undefined}).slice(0,600));
E
S=$(q "select id from seller where handle='demo-belleza'"); echo $S >/tmp/bel
echo "--- 0/0 propio"; node $D/envio.mjs $S 23.10 -82.42
tel tap Guardar; sleep 2; tel foto a; tail -1 $T/puerta.log; tel ui | sed -n 5,9p
pon 0 1; tel ui | grep '^.F'; 
