ir() { adb shell am start -a android.intent.action.VIEW -d "agestyles-business-lab://$1" com.eavlabs.agestyles.businesslab >/dev/null 2>&1; sleep ${2:-4}; }
u() { tel ui | grep -vE "Abrir menú" | cut -c1-140; }
q() { docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
cd "$LAB"; { sed -n 1,73p agestyles/lab/procesos.mjs; echo 'for (const [o,t] of [[vm,moda],[vb,bodega]]) { const r=await compra(ana,[[o,1]],{envio:"pickup"}); console.log("PEDIDO", JSON.stringify(r.grupo?.orders ?? r).slice(0,300)); }'; } > agestyles/lab/mio.mjs; node agestyles/lab/mio.mjs | tee $T/mio.txt; cd - >/dev/null; sleep 8
q "select seller_id,recipient_id,title,body,target from agestyles_notification where event_code like 'seller_order%' order by created_at desc limit 6" || q "\dt *notif*"
PB=$(q "select os.order_id from order_seller os join seller s on s.id=os.seller_id where s.handle='demo-bodega' limit 1" || true); PB=${PB:-$(grep -oE 'order_[A-Z0-9]+' $T/mio.txt | sed -n 2p)}; echo "PB=$PB"
tel atras; tel tap Resumen; sleep 4; tel foto a1; u | head -6
ir "orders?pedido=$PB" 6; tel foto a2; u | head -30
tel tap Más; sleep 2; tel tap "Demo · Bodega"; sleep 6; tel foto a3; u | head -14; tel tap Pedidos; sleep 4; tel foto a4; u | head -24
hoja h1.jpg a1.jpg a2.jpg a3.jpg a4.jpg
