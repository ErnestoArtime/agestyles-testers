tel xy 540 1328; sleep 5; tel tap Catálogo; sleep 3; tel tap "Abrir Camisa"; sleep 4; tel foto a; tel ui; tel baja; tel foto b; tel ui | tail -30
hoja h.jpg a.jpg b.jpg
cat > $T/compras.js <<'J'
const om = await ofertas(moda.id);
const login=async()=>{const {d}=await P(api+"/auth/customer/emailpass",{email:"ana.lab@lab.example",password:"Laboratorio-2026"});return{email:"ana.lab@lab.example",h:{authorization:`Bearer ${d.token}`}}};
const anaL=await login();
J
cat $T/compras.js - <<'J' | bash $T/corre.sh
console.log(om.map(o=>o.sku+" "+o.inventory_quantity+" "+o.calculated_price?.calculated_amount).join("\n"));
const xxl=om.find(o=>o.sku==="AS-5E2QET0V"), vl=om.find(o=>/VESTIDO-LINO-2/.test(o.sku));
const a=await compra(anaL,[[xxl,1],[vl,1]]); console.log(JSON.stringify(a.grupo??a.error??a.fin).slice(0,300), Object.values(a.opciones??{}).flat().map(o=>o.name+" "+o.amount));
const oa=a.grupo.orders[0];const t=(await pide(`${N}/vendor/orders/${oa.id}?fields=id,display_id,total`,{h:moda.h})).d.order;console.log(t);
console.log((await P(`${L}/store/orders/${oa.id}/manual-payments`,{amount:t.total,currency_code:"usd",method:"transfer",reference:"TRANSF-778",seller_id:moda.id},anaL.h)).s);
const b=await compra(anaL,[[vl,1]],{envio:"pickup"});console.log(JSON.stringify(b.grupo??b.error??b.fin).slice(0,300));
J
