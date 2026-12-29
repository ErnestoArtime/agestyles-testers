. $T/h.sh
prods; tel tap "Acciones del cat"; sleep 1; tel foto w1; tel ui | grep '^\*' | tail -8; tel tap "Importar"; sleep 3; tel foto w2; tel ui | grep '^\*\|F '; 
tel baja 1; tel ui | grep 'F '
Y=$(tel ui | grep 'F ' | sed -n 1p | sed -E 's/.*\[([0-9]+),([0-9]+) .*/\2/'); adb shell input tap 400 $((Y+100)); sleep 1
adb shell input text "'sku;titulo;precio;existencias'"; adb shell input keyevent 66
adb shell input text "'DEMO-MODA-MALECON-VESTIDO-LINO-1;Vestido%sde%slino%srebajado;30;8'"; adb shell input keyevent 66
adb shell input text "'NUEVO-01;Short%splaya;10;4'"; teclado; tel foto w3; tel ui | grep -E 'F |Validar'
tel tap "Validar y prev"; sleep 6; tel baja 2; tel foto w4; tel ui | tail -20
