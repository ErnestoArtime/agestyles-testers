u() { tel ui | cut -c1-170; }
tel atras; tel sube 2; sleep 1; for x in "0 ana@lab.example" "1 Ana" "2 Perez" "3 51234567"; do set -- $x; tel campo $1 $2; adb shell input keyevent 111; sleep 1; done; tel ui | grep "^\*F"
tel tap Continuar; sleep 6; tel foto a1; u | tail -25; tel tap Continuar; sleep 6; tel foto a2; u | tail -30
