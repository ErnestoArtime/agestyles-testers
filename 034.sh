D=$(dirname $(which tel)); S=$(cat /tmp/bel)
python3 - $D/envio.mjs <<'E'
import sys,re
p=sys.argv[1];s=open(p).read()
s=re.sub(r'const r=await j\(`/store/shipping-options.*?slice\(0,300\)','const r=await j(`/store/carts/${c.id}/shipping-methods`,{option_id:x.id});q=r.cart?.shipping_total??JSON.stringify(r).slice(0,300);globalThis.sm=r.cart?.shipping_methods?.map(m=>m.data)',s)
s=s.replace('??x.calculated_price??null))','??globalThis.sm??""))')
open(p,'w').write(s)
E
echo "--- 1+1/km"; node $D/envio.mjs $S 23.12 -82.40
q "update seller set metadata=jsonb_set(metadata,'{agestyles_delivery,distance}','{\"base\":0,\"per_km\":0,\"max_km\":null}') where id='$S'" 
echo "--- 0/0"; node $D/envio.mjs $S 23.12 -82.40
q "update seller set metadata=jsonb_set(metadata,'{agestyles_delivery,distance}','{\"base\":1,\"per_km\":1,\"max_km\":6}') where id='$S'" 
ir "Moneda y tasa"; tel foto a; tel ui; bb; tel foto b; tel ui | tail -12
hoja h.jpg a.jpg b.jpg
