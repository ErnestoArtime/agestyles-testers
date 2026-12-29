. $T/ay.sh
sed -n '1,/^const luis\|^const ana/p' $LAB/agestyles/lab/procesos.mjs | sed '$d' > $T/pre.mjs
cat > $T/ent.mjs <<'J'
const oid=sql("select o.id from \"order\" o where display_id=3"); 
const pid=sql("select id from agestyles_manual_payment where order_id='"+oid+"' limit 1");
console.log("pago",pid); if(pid) console.log((await P(`${A}/admin/manual-payments/${pid}/verify`,{},admin)).s);
const d=(await pide(`${N}/vendor/orders/${oid}?fields=id,items.id,items.quantity`,{h:moda.h})).d.order;
console.log(await avanza(moda,oid,d.items.map(i=>({id:i.id,quantity:i.quantity})),await almacenDe(moda)));
console.log(JSON.stringify((await pide(L+"/store/agestyles/store-info?seller_id="+moda.id)).d).slice(0,900));
J
cat $T/pre.mjs $T/ent.mjs > $T/uno.mjs; T=$T node $T/uno.mjs 2>&1 | tail -12
Q "select table_name from information_schema.tables where table_name like '%manual_pay%'"
tel sube 2; tel atras; sleep 3; tel foto p0; tel tap "Pedido #3"; sleep 5; tel foto p1; tel ui; tel baja 1; tel foto p2; tel ui | tail -30
hoja h1.jpg p0.jpg p1.jpg p2.jpg; tel fallos
