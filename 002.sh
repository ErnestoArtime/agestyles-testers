cd $LAB; { sed -n '1,/^const om = /p' agestyles/lab/procesos.mjs; cat <<'J'
const c=(q)=>pide(`${L}/store/agestyles/catalog?region_id=${region}&${q}`).then(r=>({s:r.s,n:r.d.products?.length,count:r.d.count,f:JSON.stringify(r.d.facets??{}).slice(0,900),m:r.d.message}));
const n=sql("select title from product p join product_option o on o.product_id is null or true limit 0")||sql("select title from product where title ilike '%color%' or title ilike '%lab%' order by created_at desc limit 5");
console.log(n);
console.log(sql("select p.title,p.status,string_agg(po.title||'='||ov.value,',') from product p join product_variant v on v.product_id=p.id join product_variant_option vo on vo.variant_id=v.id join product_option_value ov on ov.id=vo.option_value_id join product_option po on po.id=ov.option_id where p.created_at>now()-interval '2 hours' and ov.value='Rojo' group by 1,2"));
console.log("colorRojo",await c("color=Rojo")); console.log("todo",await c("limit=2"));
J
} > agestyles/lab/s.mjs; node agestyles/lab/s.mjs 2>&1 | tail -40
