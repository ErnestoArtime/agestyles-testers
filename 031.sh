. $T/f.sh
tel sube 3; tel foto a0; tel tap "Elige color y talla"; sleep 2; tel foto a1; adb shell input swipe 900 800 200 800 300; sleep 2; tel foto a2
tel baja 2; tel ui | sed -n 3,40p; tel tap Azul; tel tap "M · Agotada"; sleep 3; tel foto a3; tel tap "Avísame"; sleep 3; tel foto a4;  tel ui | tail -12
hoja h.jpg a0.jpg a1.jpg a2.jpg a3.jpg a4.jpg
