adb shell input swipe 1040 700 1040 2200 300;adb shell input swipe 1040 700 1040 2200 300; adb shell input swipe 1040 700 1040 2200 300; sleep 1
tel tap "Recogida en tienda" 1; tel tap "Envío a domicilio" 1; sleep 1; tel ui | grep -n '^\*'
tel campo 0 "Dentro de La Habana"; tel foto a1; tel atras; tel ui | grep F
tel campo 2 "53551234"; tel atras; tel foto a2; tel tap "Guardar información"; sleep 5; tel foto a3; tel ui | head -30
hoja a.jpg a1.jpg a2.jpg a3.jpg
