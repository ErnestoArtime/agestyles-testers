P=/home/runner/work/agestyles-testers/agestyles-testers/agestyles/lab/procesos.mjs
n=$(grep -n 'const om = await' $P | cut -d: -f1); head -$((n-2)) $P > $T/lib.mjs
cat > $T/corre.sh <<'E'
cat $T/lib.mjs - > $T/_c.mjs; node $T/_c.mjs
E
bash $T/corre.sh <<'J'
const c=(x)=>console.log(x.s,JSON.stringify(x.d).slice(0,250));
c(await P(A+"/admin/product-attributes",{name:"Marca",handle:"marca",type:"single_select",is_variant_axis:false,is_filterable:true,metadata:{agestyles_codifier:"brand"},values:[{name:"Nike",rank:0},{name:"Zara",rank:1},{name:"Hanes",rank:2}]},admin));
c(await P(A+"/admin/product-attributes",{name:"Talla de camiseta",handle:"talla-camiseta",type:"multi_select",is_variant_axis:true,is_filterable:true,metadata:{agestyles_codifier:"size",size_type:"camiseta"},values:["XS","S","M","L","XL","XXL"].map((name,rank)=>({name,rank}))},admin));
c(await pide(A+"/admin/catalog-families",{h:admin}));
J
tel atras; sleep 1; tel ui | head -4
