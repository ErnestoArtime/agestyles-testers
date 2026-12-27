. $T/f.sh
tel tap "Crear invitación"; sleep 1; tel ui | sed -n 3,6p; tel campo 0 "nuevo@lab.example"; tel foto i0; tel atras; tel tap "Crear invitación"; sleep 4; tel foto i1; tel ui | head -20
tel ui | grep -q "Cerrar \[923" && tel tap Cerrar 1; sleep 1; tel tap "Invitaciones"; sleep 2; tel foto i2; u
sec "Tiendas del marketplace" x >/dev/null; tel tap "Demo · Belleza"; sleep 3; tel tap "Editar información pública"; sleep 4; c 1 "+53 5 000 0004"; sleep 1
for i in 1 2 3 4 5 6 7 8; do adb shell input swipe 30 2000 30 700 400; sleep .7; done; tel ui | tail -6;  tel tap Guardar; sleep 4; tel foto g2; grep "/info" $T/puerta.log | tail -1 | cut -c1-300
tel sube 1; sleep 1; for i in 1 2 3 4; do adb shell input swipe 30 700 30 1900 400; done; sleep 2; tel foto g3; tel ui | sed -n 6,30p
hoja h.jpg i0.jpg i1.jpg i2.jpg g2.jpg g3.jpg
