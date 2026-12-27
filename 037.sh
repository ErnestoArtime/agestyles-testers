. $T/f.sh
c 3 "31 enero"; tel tap Guardar; sleep 2; tel foto b1; tel ui | head -5; tel ui | grep -i "fecha\|no se\|venc"
tel xy 540 1730; adb shell input keyevent 123; tel borra 12; tel escribe "2020-01-01"; tel atras; tel tap Guardar; sleep 3; tel foto b2; tel ui | head -12
tel ui | grep -q "Límites propios" && { tel xy 540 1730; adb shell input keyevent 123; tel borra 12; tel escribe "2027-01-31"; tel atras; tel tap Guardar; sleep 3; }
u | grep -A4 "Belleza"; tel foto b3
hoja h.jpg b1.jpg b2.jpg b3.jpg
