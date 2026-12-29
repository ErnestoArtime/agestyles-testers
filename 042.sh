tel tap Volver 0; sleep 1; tel tap Más 0; sleep 2; tel tap Comisiones; sleep 6; tel foto a; tel ui | sed -n 5,14p; tel tap "Confirmar entrega de"; sleep 2; tel ui | tail -8; tel tap "Confirmar entrega" 1; sleep 5; tel foto b; tel ui | sed -n 5,20p
tel atras; tel tap "Equipo y cuenta"; sleep 1; tel baja; tel tap "Preferencias de avisos"; sleep 4; tel foto c; tel ui; 
