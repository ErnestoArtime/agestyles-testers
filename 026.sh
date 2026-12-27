tel campo 6 "22.5"; sleep 1; tel foto a; tel atras; tel ui | grep F
tel campo 7 "2.5"; tel atras; tel tap "Guardar cambios"; sleep 2; tel foto b
tel campo 7 ""; tel borra 4;  tel escribe 4; tel atras; tel campo 2 "20"; tel atras; tel campo 3 "-3"; tel atras; tel tap "Guardar cambios"; sleep 2; tel foto c;tel ui | grep -A1 -B3 Cancelar
hoja h.jpg a.jpg b.jpg c.jpg
