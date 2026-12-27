ir "Información de la tienda"
tel xy 938 537; tel xy 938 664; sleep 1; tel campo 1 "abc123"; tel atras
tel ui | grep -E '\+|abc'
busc "Guardar informaci" 12; tel tap "Guardar informaci"; sleep 3; tel foto b; tel ui | tail -12; tail -2 $T/puerta.log; adb shell input swipe 45 700 45 2000 300;adb shell input swipe 45 700 45 2000 300;adb shell input swipe 45 700 45 1900 300; sleep 2; tel foto c; tel ui | head -12
hoja h.jpg b.jpg c.jpg
