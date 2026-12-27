. $T/f.sh
cd $T; cat > pago.mjs <<'E'
export default async ({ L,N,A,pide,P,admin,sql }) => { const id=sql(`select id from "order" where display_id=${process.env.PED}`); const m=sql(`select id from agestyles_manual_payment where order_id='${id}' order by created_at desc limit 1`); const r=await P(`${A}/admin/manual-payments/${m}/${process.env.ACC}`, process.env.ACC==="reject"?{reason:"La transferencia no aparece en la cuenta. Revisa el numero y envia otra foto donde se lea la fecha, el importe completo y la referencia."}:{},admin); console.log(r.s,JSON.stringify(r.d).slice(0,300)); };
E
PED=3 ACC=reject node lab.mjs ./pago.mjs; cd - >/dev/null
tel sube 4; sleep 1; adb shell input swipe 540 500 540 1700 400; sleep 5; tel ui | sed -n 1,8p; tel baja 2; tel foto a1; tel ui | grep -i "comprobante\|pago"
sleep 2; tel atras; sleep 2; tel tap "Pedidos #"; sleep 5; tel baja 2; tel foto a2;  tel ui | grep -i "comprobante\|pago"
hoja h.jpg a1.jpg a2.jpg
