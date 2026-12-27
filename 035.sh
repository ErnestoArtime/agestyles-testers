adb shell input swipe 540 700 540 1700 500; sleep 4; tel ui | sed -n 5,8p; tel tap "Sin leer. Ficha publicada"; sleep 5; tel foto a1; tel ui | head -12; tel atras; sleep 2; tel ui | sed -n 1,10p; tel foto a2; tel tap Notificaciones 1 || tel tap Notificaciones; sleep 3; tel foto a3; tel tap "Sin leer. " ; sleep 5; tel foto a4; tel ui
hoja a.jpg a1.jpg a2.jpg a3.jpg a4.jpg
