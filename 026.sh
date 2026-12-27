. $T/f.sh
adb shell dumpsys notification --noredact | grep -A2 "android.title" | head; tel abre tienda; sleep 2; tel foto a0; tel tap "Pedidos #"; sleep 6; tel foto a1; tel ui | sed -n 3,40p; tel baja 1; tel foto a2
tel tap Catálogo; sleep 2; tel tap Notificaciones; sleep 4; tel foto a3; tel ui
hoja h.jpg a0.jpg a1.jpg a2.jpg a3.jpg
