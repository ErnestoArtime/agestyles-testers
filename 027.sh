sql() { docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
tel tap "Municipio de La Habana, Sin"; sleep 2; tel foto 1; tel tap "Plaza de la" || { tel baja; tel tap "Plaza de la"; }; sleep 1; tel baja 2
tel tap "Número de teléfono"; tel escribe 51234567; adb shell input keyevent 111; sleep 1; tel tap Continuar; sleep 6; tel foto 2; tel ui | grep "^\*"
tel tap "Entrega a domicilio" || tel tap "Recogida"; sleep 1; tel foto 3; tel tap Continuar; sleep 5; tel foto 4; tel ui | grep -v "^  $" | head -50
python3 $T/hoja.py hoja.jpg 1.jpg 2.jpg 3.jpg 4.jpg
