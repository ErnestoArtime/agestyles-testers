. $T/f.sh
grep "order-groups/og" $T/puerta.log | grep fields | tail -1
cd $T; cat > s6.mjs <<'E'
export default async ({ L,N,pide,entraComprador }) => { const m=await entraComprador("marta"); const g=(await pide(L+"/store/order-groups",{h:m.h})).d; const id=g.order_groups[0].id; 
 for (const f of ["id,orders.id,orders.shipping_address.address_1,orders.shipping_address.city,orders.shipping_methods.name","id,orders.id,orders.*,orders.shipping_address.*"]) { const d=(await pide(L+"/store/order-groups/"+id+"?fields="+encodeURIComponent(f),{h:m.h})); console.log(d.s, JSON.stringify(d.d).slice(0,700)); } };
E
node lab.mjs ./s6.mjs; cd - >/dev/null
tel tap "Adjuntar comprobante"; sleep 1; tel baja 1; tel foto a1; tel ui | grep "F \|\*"; tel tap "Elegir imagen"; sleep 5; tel foto a2; tel ui | head -40
hoja h.jpg a1.jpg a2.jpg
