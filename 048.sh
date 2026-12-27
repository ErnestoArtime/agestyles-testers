. $T/f.sh
cd $T; cat > s14.mjs <<'E'
import { readFileSync } from "node:fs";
export default async ({ L,N,A,P,pide,sql,entraComprador,moda,compra,of,ob }) => { const m=await entraComprador("marta"); const id=sql(`select id from "order" where display_id=5`); const total=(await pide(`${N}/vendor/orders/${id}?fields=id,total`,{h:moda.h})).d.order.total;
 const img=readFileSync(process.env.IMG).toString("base64");
 const p=await P(`${L}/store/orders/${id}/manual-payments`,{amount:total.toFixed(2),currency_code:"usd",method:"transfer",reference:"TRF-9",receipt_image_base64:img},m.h); console.log("comprobante",p.s,p.s>=300?p.d:"");
 const c=await P(`${N}/vendor/agestyles/orders/${id}/cancel`,{},moda.h); console.log("cancela",c.s,JSON.stringify(c.d).slice(0,300)); console.log(sql(`select status from agestyles_manual_payment where order_id='${id}'`)); };
E
cd - >/dev/null; tel foto foto; export IMG=$PWD/foto.jpg; (cd $T; node lab.mjs ./s14.mjs)
cat > $T/s15.mjs <<'E'
export default async ({ entraComprador,compra,of,ob }) => { const l=await entraComprador("luis"); let n=0; for (let i=0;i<20;i++){ const c=await compra(l,[[of(ob,"GALLETAS-1"),1]],{envio:"pickup"}); if(c.grupo) n++; } console.log("compras",n); };
E
cd $T; nohup node lab.mjs ./s15.mjs > $T/s15.log 2>&1 &
sleep 1; tel cierra tienda; tel abre tienda; tel tap Cuenta; sleep 5; tel foto l0; tel tap "Pedido #5"; sleep 6; tel foto l1; tel ui | sed -n 3,40p; tel atras; tel tap Notificaciones; sleep 4; tel foto l2
hoja h.jpg l0.jpg l1.jpg l2.jpg
