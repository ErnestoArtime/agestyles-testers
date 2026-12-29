n() { tel ui | grep -oE "[0-9]+ de [0-9]+" | head -1; }
entra.sh moda-malecon; tel tap Productos; sleep 6
for t in 100 150 220 350; do echo "== $t ms"; for i in 1 2 3 4; do tel tap "Vestido de lino" >/dev/null; sleep 4; adb shell input swipe 900 1900 150 1900 $t; sleep 2; a=$(n); adb shell input swipe 900 1900 150 1900 $t; sleep 2; echo "1ª: $a · 2ª: $(n)"; tel tap Cerrar 1 >/dev/null; sleep 1; done; done; tel fallos
