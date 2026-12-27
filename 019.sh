. $T/f.sh
q "select metadata from store" | cut -c1-900; q "select id,seller_id,rate,currency_code,* from agestyles_order_quote" | cut -c1-400
cd $T; cat > s5.mjs <<'E'
export default async ({ L,N,pide,entraComprador }) => { const m=await entraComprador("marta"); const g=(await pide(L+"/store/order-groups",{h:m.h})).d; const id=g.order_groups[0].id; const d=(await pide(L+"/store/order-groups/"+id,{h:m.h})).d; 
 for (const o of d.order_group.orders) console.log(o.display_id,o.total,JSON.stringify(Object.keys(o)),JSON.stringify(o.shipping_address),JSON.stringify(o.shipping_methods)); };
E
sed -i 's/password = "Laboratorio-2026";/password = nombre==="marta"?"abcdefgh123":"Laboratorio-2026";/' lab.mjs
node lab.mjs ./s5.mjs; cd - >/dev/null; grep "order-groups/" $T/puerta.log | tail -2; ls $T/media 2>/dev/null | head
