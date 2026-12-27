cd $T; cat > s3.mjs <<'E'
export default async ({ A,N,P,admin,bodega }) => { const r=await P("http://127.0.0.1:19081/admin/agestyles/exchange-rate",{rate:400},admin); console.log(r.s, JSON.stringify(r.d).slice(0,200));
 const b=await P(N+"/vendor/agestyles/currency",{mode:"store",rate:420,rounding:10},bodega.h); console.log(b.s,JSON.stringify(b.d).slice(0,300)); };
E
node lab.mjs ./s3.mjs; cd - >/dev/null
tel atras; tel tap "Borrar búsqueda"; tel campo 0 "pelota"; sleep 5; tel atras; tel tap "Pelota de"; sleep 4;  tel tap "Agregar al carrito"; sleep 2
tel cierra tienda; tel abre tienda; tel tap Carrito; sleep 3; tel foto d1; tel ui
tel campo 0 "min50"; tel atras; tel tap Aplicar; sleep 3; tel foto d2
tel xy 540 1000; tel foto d3
hoja h.jpg d1.jpg d2.jpg d3.jpg
