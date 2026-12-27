cd $T; cat > s2.mjs <<'E'
export default async ({ N,P,sql,moda }) => {
  for (const t of ["Vestido de lino","Pantalón chino","Blusa de algodón bordada"]) { const id = sql(`select id from product where title='${t}'`); const r=(await P(N+"/vendor/agestyles/restock-alerts",{product_id:id,enabled:true},moda.h)); console.log(t,r.s, r.s>200?r.d:""); }
  for (const code of ["MIN50"]) { const r = await P(N+"/vendor/agestyles/coupons",{code,kind:"percent",value:10,min_subtotal:50},moda.h); console.log(code,r.s,JSON.stringify(r.d).slice(0,300)); }
};
E
node lab.mjs ./s2.mjs; cd - >/dev/null
tel tap Catálogo; sleep 2; tel campo 0 "vestido"; sleep 4; tel ui | sed -n 1,40p; tel foto b1
tel tap "Vestido de lino" ; sleep 5; tel foto b2; tel ui
