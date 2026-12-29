tel atras; tel atras; tel ui | tail -4; tel tap Más 0; sleep 2; tel tap Clientes; sleep 4; tel tap "Añadir cliente"; sleep 2
tel ui | grep "^\*F"; tel xy 540 397; sleep 2; for k in 46 43 47 29; do adb shell input keyevent $k; sleep 0.4; done; sleep 1; tel foto a
y=$(tel ui | grep "^\*F" | sed -n 2p | grep -oE '\[[0-9]+,[0-9]+' | cut -d, -f2); tel xy 540 $((y+60)); sleep 2; tel ui | grep "^\*F"; for k in 12 9 9 9 10 10 10 10; do adb shell input keyevent $k; sleep 0.3; done; sleep 1; tel ui | grep "^\*F"; tel foto b
tel tap "Guardar cliente"; sleep 4; tel ui | sed -n 3,24p; tel foto c
hoja s.jpg a.jpg b.jpg c.jpg
