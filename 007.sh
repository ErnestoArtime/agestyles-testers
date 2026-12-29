tel campo 0 "vestido"; adb shell input keyevent 66; sleep 4; tel tap "Vestido de lino"; sleep 5; tel foto a; tel ui | grep -iE "USD|rebaj|hasta|termina|enero|ene"; tel baja 1; tel foto b; tel ui | grep -iE "USD|rebaj|hasta|termina|ene"
echo "--- fallos tienda"; tel fallos
tel cierra tienda; tel abre negocio; tel tap Productos; sleep 4; tel tap "Blusa de algodón"; sleep 3; tel tap "Añadir una unidad de S / Blanco"
adb shell input swipe 900 1300 150 1300 350; sleep 3; tel foto c; echo "--- deslizar con cambio sin guardar"; tel ui | head -40
echo "--- fallos"; tel fallos; hoja h.jpg a.jpg b.jpg c.jpg
