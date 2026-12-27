. $T/f.sh
tel xy 177 1580; sleep 3; tel tap "Add" ; tel tap Done; sleep 3; tel foto a1; tel tap "Enviar comprobante"; sleep 2; tel foto a2; tel ui | grep -i "escribe\|adjunta"; tel campo 0 "TRF-0001"; kb; tel tap "Enviar comprobante"; sleep 5; tel foto a3; 
cd $T; cat > s7.mjs <<'E'
export default async ({ L,N,A,pide,P,moda,sql }) => { const id=sql(`select id from "order" where display_id=3`); const p=(await pide(N+"/vendor/agestyles/order-payments?order_id="+id,{h:moda.h})); console.log(p.s,JSON.stringify(p.d).slice(0,700)); };
E
node lab.mjs ./s7.mjs; cd - >/dev/null
hoja h.jpg a1.jpg a2.jpg a3.jpg
