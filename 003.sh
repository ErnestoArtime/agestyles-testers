n() { tel ui | grep -oE "[0-9]+ de [0-9]+" | head -1; }
adb shell getconf _NPROCESSORS_ONLN; adb shell uptime
for t in 100 150 220; do echo "== abrir y deslizar, $t ms"; for i in 1 2 3 4; do tel cierra negocio; :; break; done
 for i in 1 2 3 4; do tel ui | grep -q " de 5" && tel atras; [ $i = 1 ] && [ $t = 100 ] && { tel abre negocio; tel tap Productos; sleep 5; }; tel ui | grep -q "Vestido de lino" || { tel abre negocio; tel tap Productos; sleep 4; }
 tel tap "Vestido de lino"; sleep 4; adb shell input swipe 900 1900 150 1900 $t; sleep 2; a=$(n); adb shell input swipe 900 1900 150 1900 $t; sleep 2; echo "1ª: $a · 2ª: $(n)"; done; done
