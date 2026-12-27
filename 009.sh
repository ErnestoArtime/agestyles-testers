tel tap "Usar de portada"; sleep 1; tel tap "Ver foto 3"; tel tap "Quitar foto"; sleep 2; tel ui | sed -n 5,24p; tel foto a
tel campo 0 ""; for i in 1 2 3; do tel borra 6;done; tel atras; tel tap "Guardar cambios"; sleep 1; tel foto b
tel campo 0 "Vestido de lino midi"; tel atras; tel baja; tel ui | grep F
tel campo 2 ""; tel borra 3; tel escribe "-5"; tel atras; tel tap "Guardar cambios"; sleep 3; tel foto c; tel ui | tail -12
hoja h.jpg a.jpg b.jpg c.jpg
