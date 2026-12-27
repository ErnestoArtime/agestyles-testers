bash $T/corre.sh <<'J'
const id=sql("select id from \"order\" where display_id=3");const d=(await pide(`${N}/vendor/orders/${id}?fields=id,items.id,items.quantity`,{h:moda.h})).d.order;
const loc=await almacenDe(moda);
console.log("pasos",await avanza(moda,id,d.items.map(i=>({id:i.id,quantity:i.quantity})),loc));
console.log("sombrero",stock("DEMO-MODA-MALECON-SOMBRERO-YAREY-1"),"guayabera",stock("DEMO-MODA-MALECON-GUAYABERA-2"));
J
tel tap Cerrar; sleep 2; tel ui | sed -n 5,40p; tel foto l
tel tap "Ver Pedido #2"; sleep 5; tel baja 1; tel foto a; tel tap "Iniciar preparación"; sleep 5; tel tap "Marcar como listo"; sleep 5; tel foto b; tel tap "Marcar como despachado"; sleep 5; tel foto c; tel tap "Confirmar entrega"; sleep 5; tel foto d; tel ui | tail -20
hoja h.jpg a.jpg b.jpg c.jpg d.jpg
