tel atras; sleep 2; tel campo 0 ""; adb shell input keyevent 67 67; tel escribe 2; bash $T/kb.sh; tel campo 1 ""; adb shell input keyevent 67 67; tel escribe 1; bash $T/kb.sh; tel tap Guardar; sleep 4; tel foto a0; node $T/ver.mjs | sed -n 2p
tel atras; sleep 2; tel baja 1; tel tap "Secciones de mi"; sleep 5; tel foto a1; tel ui | sed -n 5,40p
hoja a.jpg a0.jpg a1.jpg
