cd $T; cat > s4.mjs <<'E'
export default async ({ A,N,P,admin,moda,compra,entraComprador,om,of }) => { 
 for (const [code,x] of [["MIN60",{min_subtotal:60}],["TOPE1",{max_uses:1,per_buyer:1}]]) { const r=await P(N+"/vendor/agestyles/coupons",{code,kind:"percent",value:10,...x},moda.h); console.log(code,r.s); }
 const luis=await entraComprador("luis"); const c=await compra(luis,[[of(om,"SOMBRERO-YAREY-1"),1]],{cupon:"TOPE1"}); console.log("cupon luis",c.cup?.s,c.fin?.s,c.cart?.discount_total);
};
E
node lab.mjs ./s4.mjs; cd - >/dev/null
tel tap Quitar 2; sleep 3; tel foto e0
ap(){ tel campo 0 "$1"; tel atras; tel tap Aplicar; sleep 1.5; tel foto $2; sleep 3; }
ap tope1 e1; tel borra 12
tel ui | grep "F "
ap min60 e2; tel tap "Quitar Vestido" 1; sleep 4; tel foto e3; tel ui | grep -iA1 "cup\|descuento\|total"
hoja h.jpg e0.jpg e1.jpg e2.jpg e3.jpg
