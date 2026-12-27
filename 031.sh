. $T/f.sh
sec "Pedidos del marketplace" o0
tel tap Rechazar 0; sleep 1; tel foto o1; u | head -20; tel tap "Rechazar pago"; sleep 1; u | sed -n 2,3p; c 0 "El importe no llego"; tel foto o2; tel tap "Rechazar pago"; sleep 5; tel foto o3; u | head -14
tel tap Verificar 0; sleep 1; tel foto o4; u; tel tap "Sí, verificar"; sleep 5; tel foto o5; u
hoja h.jpg o0.jpg o1.jpg o3.jpg o4.jpg o5.jpg
