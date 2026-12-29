tel tap Volver; sleep 3; tel tap "Añadir cliente"; sleep 2; tel ui; tel campo 1 "Rosa Marti"; tel campo 2 "52223333"; tel campo 3 "Talla S"; adb shell input keyevent 111; sleep 1; tel foto a; tel tap "Guardar cliente"; sleep 5; tel foto b; tel ui
cat "$T/base.mjs" - > "$T/p32.mjs" <<'J'
const a=async(from,to)=>{const {d}=await pide(`${N}/vendor/agestyles/analytics?from=${from.toISOString()}&to=${to.toISOString()}`,{h:moda.h});return d;};
const to=new Date(); 
// un pedido hoy hace 6 días y 1 h (dentro de «7 días» para la persona)
for (const [n,h] of [[1,6*24+1]]) sql(`update "order" set created_at=now()-interval '${h} hours' where display_id=${n}`);
const d=await a(new Date(to-6*864e5),to); console.log("7 dias",d.from,d.to,d.sales.count,d.sales.amount,"previo",d.sales.previous,"diario",JSON.stringify(d.sales.daily));
const q=async(p)=>{const r=await pide(`${N}/vendor/orders?${p}&fields=id,display_id&limit=5`,{h:moda.h});console.log(p,r.s,r.d.count,JSON.stringify(r.d.orders?.map(o=>o.display_id)));};
await q("q=23");await q("q=yane");await q("q=Yanelis");await q("status=canceled");await q("created_at[$gte]=2026-12-28");await q("q=53334444");
J
node "$T/p32.mjs"
