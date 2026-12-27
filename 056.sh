. $T/f.sh
sec Planes p >/dev/null; tel tap "Pagos por revisar"; sleep 1; tel foto a1; u | tail -9
tel tap "Demo · Juguet"; sleep 2; tel foto a2; tel ui; tel tap Rechazar; sleep 2; tel foto a3; tel ui | sed -n 3,6p; c 0 "No llego"; tel tap Rechazar; sleep 1; tel foto a4; tel ui | head -8; tel tap "Rechazar pago"; sleep 4; u | sed -n 2,3p
tel tap "Demo · Bodega"; sleep 2; tel tap Aprobar; sleep 1; tel ui | head -8; tel tap "Sí, aprobar pago"; sleep 5; tel foto a5; u | sed -n 2,3p; tel tap "Tiendas (5)"; sleep 1; u | grep -A5 "Bodega\|Juguet" ; tel foto a6
sec "Pedidos del marketplace" zz >/dev/null
hoja h.jpg a1.jpg a2.jpg a3.jpg a4.jpg a6.jpg
