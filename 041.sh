err(){ tel sube 6; tel ui | sed -n 5,16p | grep -vE "Todos|Sin stock|uds|Más de" ; }
R(){ tel tap Baja; tel campo 0 ""; tel borra 10; tel escribe "$1"; tel atras; tel tap "Registrar movimiento"; sleep 3; tail -1 $T/puerta.log; }
R 50; tel foto a; err; tel foto b
tel campo 0 "blusa"; tel atras; sleep 1; tel ui | grep -n "F\|Registrar mov\|Ajuste"
tel foto c; hoja h.jpg a.jpg b.jpg c.jpg
