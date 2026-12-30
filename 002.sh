cd $LAB; { sed -n '1,/^const vm = /p' agestyles/lab/procesos.mjs; cat <<'J'
const b=(q)=>pide(`${L}/store/agestyles/catalog?region_id=${region}&q=${encodeURIComponent(q)}`).then(r=>[q,r.s,r.d.count,r.d.search,(r.d.products??[]).slice(0,4).map(p=>p.title)]);
const p=vb.product_id; const t=sql(`select title from product where id='${p}'`); sql(`update product set title='Zapatillas ${X}' where id='${p}'`); await espera(65);
for (const q of ["zapatillas","tenis",`tenis ${X}`,`zapatillas ${X}`,`sapatillas ${X}`,"sapatillas",X]) console.log(JSON.stringify(await b(q)));
console.log(t, sql(`select title,status from product where id='${p}'`)); sql(`update product set title='${t}' where id='${p}'`);
const o=sql("select id from \"order\" order by created_at desc limit 1"); console.log("sin sesión",JSON.stringify(await pide(`${L}/store/orders/${o}/payment-details`)));
J
} > agestyles/lab/s.mjs; node agestyles/lab/s.mjs 2>&1 | tail -40
