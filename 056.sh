tel abre negocio; bb; sleep 1; tel ui | grep Aplicar; tel tap Aplicar; sleep 2; tel foto a; tel ui | sed -n 1,9p; tel ui | grep -c Aplicar
adb shell input swipe 45 900 45 1300 300; sleep 1;  tel ui | sed -n 1,12p; tel tap "Guardar portada"; sleep 2; tel foto b; tail -1 $T/puerta.log
ti Belleza; sleep 2; tel foto c; tel tap "Rebajas"; sleep 4; tel foto d
hoja h.jpg a.jpg b.jpg c.jpg d.jpg
