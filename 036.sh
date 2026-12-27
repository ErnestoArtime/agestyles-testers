pon 0 13000; busc Guardar; tel tap Guardar; tel foto a; sleep 2; tail -2 $T/puerta.log
ir "Moneda y tasa"; tel tap "Fijar mi propia tasa" 1; sleep 1; pon 0 1000; tel tap 100;busc Guardar; tel tap Guardar; tel foto b; sleep 2;  tail -1 $T/puerta.log
ti Belleza; bb 2; tel foto c; tel ui | grep -E "USD|CUP"
hoja h.jpg a.jpg b.jpg c.jpg
