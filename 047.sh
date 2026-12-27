. $T/f.sh
cd $T; cat > s13.mjs <<'E'
export default async ({ L,pide,region,belleza,entraComprador }) => { const api="http://127.0.0.1:19081";
 for (const f of ["+in_stock,+calculated_price,*seller","+in_stock,seller.id,seller.name,seller.metadata","*seller,+seller.metadata"]) { const r=await pide(api+`/store/offers?region_id=${region}&seller_id=${belleza.id}&limit=1&fields=${encodeURIComponent(f)}`); console.log(f,"=>",r.s,JSON.stringify(r.d.offers?.[0]?.seller??r.d).slice(0,400)); }
 const c=await pide(L+"/store/agestyles/catalog?region_id="+region+"&q=champu"); const p=c.d.products[0]; console.log("tarjeta:",p.catalog_only,p.direct_offer_id);
 const m=await entraComprador("marta"); const id="og_01MAVMCP9KNG84V8MH7127KSFQ";
 for (const f of ["orders.shipping_address.address_1","id,orders.id,orders.shipping_address.address_1,orders.shipping_address.city","id,orders.id,*orders.shipping_address"]) { const d=await pide(api+"/store/order-groups/"+id+"?fields="+encodeURIComponent(f),{h:m.h}); console.log(f,d.s,JSON.stringify(d.d.order_group?.orders?.[0]?.shipping_address)); } };
E
node lab.mjs ./s13.mjs
