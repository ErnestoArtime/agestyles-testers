cat "$T/base.mjs" - > "$T/p16.mjs" <<'J'
console.log(JSON.stringify((await pide(N+"/vendor/agestyles/currency",{h:moda.h})).d));
for (const b of [{mode:"manual",rate:400},{mode:"fixed",rate:400},{rate:400}]) { const r=await P(N+"/vendor/agestyles/currency",b,moda.h); console.log(r.s,JSON.stringify(r.d).slice(0,400)); if(r.s<300)break; }
J
node "$T/p16.mjs"
tel tap "Ver mis pedidos"; sleep 4; tel foto a; tel ui | head -30; tel tap "23"; sleep 4; tel foto b; tel ui; tel baja; tel foto c; tel ui|tail -30
hoja s.jpg a.jpg b.jpg c.jpg
