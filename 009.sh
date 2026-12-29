tel tap "Añadir una unidad de S / Blanco"; tel foto a; tel ui | grep -E "F |Guardar| de 5"
adb shell input swipe 900 1300 150 1300 350; sleep 3; tel foto b; echo "--- tras deslizar"; tel ui | grep -E "F |Guardar| de 5|guardar|Descartar"; tel ui | head -12
tel tap Cancelar; sleep 1; echo "--- cancelado"; tel ui | grep -E "F | de 5|Guardar"
for i in 1 2 3 4; do adb shell input swipe 900 1300 150 1300 350; sleep 2; tel ui | grep -E " de 5"; done
for i in 1 2 3 4; do adb shell input swipe 150 1300 900 1300 350; sleep 2; tel ui | grep -E " de 5"; done
echo "--- fallos"; tel fallos; hoja h.jpg a.jpg b.jpg
