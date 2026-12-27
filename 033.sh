D=$(dirname $(which tel)); S=$(cat /tmp/bel)
sed -i 's/metadata:lat?.*:{}}});/metadata:lat?{location:{lat:Number(lat),lng:Number(lng)}}:{}}});/; s/const e=await/globalThis.cid=c.id;const e=await/' $D/envio.mjs
sed -i 's/console.log(x.name.*$/{let q=x.amount;if(x.price_type==="calculated"){const r=await j(`\/store\/shipping-options\/${x.id}\/calculate`,{cart_id:c.id,data:x.data??{}});q=r.shipping_option?.amount??JSON.stringify(r).slice(0,300)}console.log(x.name,"|",q,"|",JSON.stringify(x.delivery_unavailable??x.calculated_price??null))}/' $D/envio.mjs; tail -3 $D/envio.mjs
echo "--- propio sin precio de distancia (0/0)"; node $D/envio.mjs $S 23.10 -82.42
echo "--- sin punto"; node $D/envio.mjs $S
pon 1 1; pon 2 6; tel tap Guardar; sleep 2; tail -1 $T/puerta.log; tel foto a
echo "--- 1+1/km max 6"; node $D/envio.mjs $S 23.10 -82.42; echo "--- lejos"; node $D/envio.mjs $S 22.95 -82.45
ir Resumen 2; ir "Entrega a domicilio"; tel ui | grep '^.F'
q "select metadata->'agestyles_delivery' from seller where id='$S'"
