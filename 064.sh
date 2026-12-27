tel tap "Fijar mi propia tasa" 1; sleep 1; tel ui | grep F; tel campo 0 ""; adb shell input keyevent 67 67 67 67 67 67; tel escribe 1000; bash $T/kb.sh; tel baja 3; tel tap "Guardar"; sleep 3; tel foto a1; tel tap "Fijar precios en CUP" 1; sleep 5; tel foto a2; tel ui
hoja a.jpg a1.jpg a2.jpg
