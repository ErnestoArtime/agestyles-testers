adb shell input swipe 45 1900 45 1000 400; sleep 1
tel ui | grep -E 'F |Buscar'
tel tap "Calle 26" ; tel escribe "Calle 23"; sleep 4; tel foto a; tel ui
tel atras; sleep 1; tel tap "Usar "; sleep 2; tel ui; tel foto b
tail -5 $T/puerta.log
bb; tel foto c; tel ui | tail -22
hoja h.jpg a.jpg b.jpg c.jpg
