cd $LAB; { sed -n '1,/^const vm = /p' agestyles/lab/procesos.mjs; cat <<'J'
const R=A+"/admin/agestyles/products"; const r=await pide(`${R}?q=${encodeURIComponent(vm.sku)}`,{h:admin}); console.log("vm",vm.sku,vm.product_id,"→",r.s,JSON.stringify(r.d).slice(0,400));
console.log(sql(`select v.sku,o.sku,p.title,p.status from offer o join product_variant v on v.id=o.variant_id join product p on p.id=v.product_id where o.sku='${vm.sku}'`));
console.log(sql("select id,name,product_id,metadata from product_attribute where deleted_at is null limit 20"));
const ps=await pide(A+"/admin/agestyles/plans",{h:admin}); console.log(ps.s,JSON.stringify(ps.d).slice(0,900));
J
} > agestyles/lab/s.mjs; node agestyles/lab/s.mjs 2>&1 | tail -40
