tel tap "Configurar tienda"; sleep 1; tel ui | grep "^\*" | sed -n 4,16p; tel tap "Información de la tienda"; sleep 5
for i in 1 2 3 4; do tel ui | grep -q "Usar mi ubicación actual" && break; tel baja; done
tel foto 1; adb shell input swipe 540 1700 540 1100 500; sleep 4; tel foto 2; tel ui | tail -30
