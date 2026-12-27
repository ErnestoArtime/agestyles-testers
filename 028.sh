. $T/f.sh
tel tap "Marcar como listo"; sleep 6; tel ui | grep "^\*"; tel foto n1
tel abre tienda; sleep 3; tel foto a0; tel tap "Pedidos #"; sleep 6; tel baja 1; tel foto a1; tel atras; sleep 3; tel foto a2
tel tap "Notificaciones" ; sleep 4; tel foto a3; tel ui | grep "leer\|Leíd" | cut -c1-200
hoja h.jpg n1.jpg a0.jpg a1.jpg a2.jpg a3.jpg
