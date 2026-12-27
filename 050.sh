. $T/f.sh
cat > $T/s16.mjs <<'E'
export default async ({ L,N,P,pide,sql,entraComprador,moda,compra,of,om }) => { const l=await entraComprador("luis"); const c=await compra(l,[[of(om,"SOMBRERO-YAREY-1"),1],[of(om,"BLUSA-ALGODON-2"),2]]); const o=c.grupo.orders[0]; console.log("pedido",o.display_id, c.cart.total); const s=await P(`${L}/store/orders/${o.id}/settlement`,{currency:"cup",currency_code:"cup"},l.h); console.log(s.s,JSON.stringify(s.d)); 
 const f=await P(L+"/store/agestyles/store-follows",{seller_id:moda.id,notify_new_products:true},l.h); console.log("seguir",f.s); };
E
(cd $T; node lab.mjs ./s16.mjs)
tel cierra tienda; tel abre tienda; tel campo 0 "blusa"; kb; sleep 5; tel tap "Blusa de"; sleep 5; tel baja 2; tel tap Blanco; tel tap S; sleep 3; tel tap "Agregar al carrito"; sleep 3; tel tap Carrito; sleep 3; tel foto n0; tel tap "Ir a pagar"; sleep 4; tel foto n1; tel atras; tel tap Cuenta; sleep 4; tel tap "Pedido #26"; sleep 6; tel baja 1; tel foto n2; tel atras; tel tap "Abrir menú"; sleep 1; tel tap Tiendas; sleep 4; tel foto n3
hoja h.jpg n0.jpg n1.jpg n2.jpg n3.jpg
tel fallos | tail -15
