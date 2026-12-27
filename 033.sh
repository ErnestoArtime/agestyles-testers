bash $T/corre.sh <<'J'
const l=await pide(A+"/admin/manual-payments?limit=10",{h:admin});console.log(JSON.stringify(l.d).slice(0,300));
const m=(l.d.manual_payments??[])[0]; if(m) console.log((await P(`${A}/admin/manual-payments/${m.id}/verify`,{},admin)).s);
J
tel tap "Iniciar preparación"; sleep 6; tel foto a; tel ui | tail -22
tel tap "Marcar como listo"; sleep 5; tel foto b; tel tap "Marcar como despachado"; sleep 5; tel foto c; tel tap "Confirmar entrega"; sleep 5; tel foto d; tel ui
hoja h.jpg a.jpg b.jpg c.jpg d.jpg
