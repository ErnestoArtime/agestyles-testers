adb shell cmd uimode night no; tel cierra negocio; adb logcat -c
tel abre tienda; sleep 4; tel foto 1; tel ui | head -40
tel baja; tel foto 2; tel baja 2; tel foto 3
tel tap "Tiendas"; sleep 4; tel foto 4; python3 $T/hoja.py hoja.jpg 1.jpg 2.jpg 3.jpg 4.jpg; tel fallos; tail -60 $T/puerta.log | grep -v " 20[0-9] "
