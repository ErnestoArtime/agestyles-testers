cat "$T/base.mjs" - > "$T/p40.mjs" <<'J'
const w=await P(N+"/vendor/agestyles/commission-withdrawals",{amount:1},gestor.h);console.log(w.s,JSON.stringify(w.d).slice(0,200));
J
node "$T/p40.mjs"
tel tap Volver 0; sleep 1; tel tap Más 0; sleep 2; tel tap Comisiones; sleep 5; tel foto a; tel ui | sed -n 5,14p; tel tap "Confirmar entrega de"; sleep 2; tel ui | tail -8; tel tap "Confirmar entrega" 1 || tel tap "Confirmar entrega"; sleep 4; tel foto b; tel ui | sed -n 5,20p
