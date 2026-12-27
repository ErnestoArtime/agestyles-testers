tel tap "Crema hidra"; sleep 1; tel foto a; tel ui | tail -8; busc Aplicar 2; tel tap Aplicar; sleep 1; tel foto b; tel ui | sed -n 5,30p
tel tap "Guardar portada" || { adb shell input swipe 45 900 45 1300 300; tel tap "Guardar portada"; }; sleep 2; tail -1 $T/puerta.log
ti Belleza; tel foto c; tel tap Rebajas; sleep 4; tel foto d
hoja h.jpg a.jpg b.jpg c.jpg d.jpg
