. $T/ir.sh
tel tap "Por distancia"; sleep 2; tel foto f0; $T/u.sh 60 | tail -45
adb shell input swipe 540 500 540 1700 400; sleep 3; tel foto f1; $T/u.sh 9; tel tap "Seguir" >/dev/null || tel tap Cancelar; sleep 1
tel xy 74 206; sleep 1; tel tap Moneda; sleep 4; tel foto f2; $T/u.sh 30
hoja h.jpg f0.jpg f1.jpg f2.jpg
