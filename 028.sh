sql() { docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
tel borra 3; tel escribe 51234567; sleep 1; adb shell input keyevent 4; sleep 1; tel foto 1; tel tap Continuar; sleep 7; tel foto 2; tel ui | grep "^\*"
tel tap "Entrega a domicilio" || tel tap "Recogida"; sleep 1; tel tap Continuar; sleep 5; tel foto 3; tel ui | head -60
python3 $T/hoja.py hoja.jpg 1.jpg 2.jpg 3.jpg; grep -a " 4[0-9][0-9] \| 5[0-9][0-9] " $T/puerta.log | tail -5
