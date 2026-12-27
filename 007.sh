cd $T; cat > s3.mjs <<'E'
export default async ({ A,N,P,admin,bodega }) => { const r=await P(A+"/admin/agestyles/exchange-rate",{rate:400},admin); console.log(r.s, JSON.stringify(r.d).slice(0,200)); };
E
node lab.mjs ./s3.mjs; cd - >/dev/null
tel tap "Vestido de lino"; sleep 4; tel tap L; sleep 2; tel baja 1; tel tap "Ver ficha completa"; sleep 6; tel ui | sed -n 1,50p; tel foto c2
tel tap "Agregar al carrito"; sleep 2; tel foto c3
tel baja 2; tel foto c4; tel atras; sleep 2; tel foto c5
tel tap "Borrar búsqueda"; tel campo 0 "cafe"; sleep 5; tel atras; tel tap "Café molido"; sleep 4; tel tap "500 g"; sleep 2; tel tap "Agregar al carrito"; sleep 2; tel foto c6
hoja h.jpg c2.jpg c3.jpg c4.jpg c5.jpg c6.jpg
