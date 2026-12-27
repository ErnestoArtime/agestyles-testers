. $T/f.sh
sw(){ for i in $(seq $1); do adb shell input swipe 540 900 540 350 400; sleep .7; done; }
tel tap "Demo · Belleza"; sleep 3; tel tap "Editar información pública"; sleep 4; c 1 "+53 5 000 0004"; tel ui | grep "F "; sw 12; tel foto g1; tel ui | tail -12; tel tap "Guardar" ; sleep 4; tel foto g2; tel ui | head -9; grep "/info" $T/puerta.log | tail -1 | cut -c1-300
tel atras; sleep 2; sec Usuarios x >/dev/null; tel tap Invitar; sleep 2; tel foto us2; tel ui | head -30
hoja h.jpg g1.jpg g2.jpg us2.jpg
