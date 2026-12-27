. $T/f.sh
pon 2 "sombrero"; sleep 1; tel tap "Sombrero de yarey"; I=$(tel ui | grep '^\*F' | grep -n "Importe en USD" | cut -d: -f1); pon $((I-1)) "1,5"; tel baja 2; tel tap "Guardar comisión del producto"; sleep 5; grep commission-rules $T/puerta.log | grep POST | tail -1; tel foto a
bash $T/corre.sh <<'J'
const g=gestor;const W=N+"/vendor/agestyles/commission-withdrawals";
console.log((await pide(N+"/vendor/agestyles/commission-balance",{h:g.h})).d);
for(const amount of [99,-1,0,1.5,1]){const r=await P(W,{amount},g.h);console.log(amount,r.s,JSON.stringify(r.d).slice(0,160));}
J
tel cierra negocio; tel abre negocio; sleep 3; tel tap Más; sleep 2; tel tap Comisiones; sleep 5; tel foto b; tel ui | sed -n 5,20p; tel tap Rechazar; sleep 4; tel foto c; tel tap Entregado; sleep 4; tel foto d; tel ui | sed -n 5,14p
hoja h.jpg a.jpg b.jpg c.jpg d.jpg
