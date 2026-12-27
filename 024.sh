tel sube 6; tel campo 0 guayabera; adb shell input keyevent 66; sleep 4; tel foto 1; tel tap "Guayabera clásica,"; sleep 4; tel foto 2; tel ui | grep "^\*" | head -24
tel tap "Agregar"; sleep 2; tel foto 3; tel ui | grep -iE "talla|elige|agreg" | head
tel tap "M" ; sleep 1; tel tap "Agregar"; sleep 3; tel foto 4; python3 $T/hoja.py hoja.jpg 1.jpg 2.jpg 3.jpg 4.jpg
tel atras; tel tap "Carrito"; sleep 3; tel foto 5; tel ui | head -40; tail -20 $T/puerta.log | grep -v " 20[0-9] "; tel fallos
