. $T/h.sh
tel sube 3; tel tap "la foto de portada"; pfoto 2; tel foto d1; tel ui | sed -n 5,9p
tel campo 0 "Camiseta roja prueba"; tel foto d2; tel ui | head -12
adb shell dumpsys input_method | grep -i mInputShown
adb shell input keyevent 4; sleep 2; tel foto d3; tel ui | head -12; tel fallos
