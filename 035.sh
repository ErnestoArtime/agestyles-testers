S=$(cat /tmp/bel)
tel tap "Fijar mi propia tasa" 1; sleep 1; pon 0 2000; tel tap Guardar; sleep 2; tail -1 $T/puerta.log; tel foto a
tel ui | grep '^.F'; pon 0 1000; tel tap 100; tel tap Guardar; tel foto b; sleep 2;  tail -1 $T/puerta.log
ir Resumen 2;  ir "Moneda y tasa"; tel ui | sed -n 5,20p; busc "Fijar precios en CUP"; tel tap "Fijar precios en CUP" 1; sleep 4; tel foto c; tel ui
hoja h.jpg a.jpg b.jpg c.jpg
