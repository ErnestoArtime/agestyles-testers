. $T/f.sh
sw(){ adb shell input swipe 360 750 360 350 400; sleep 1; }
sw; tel foto j1; sw; tel foto j2; tel tap Favoritos; sleep 3; tel foto j3; tel tap Cuenta; sleep 3; sw; tel tap "Preferencias de avisos"; sleep 4; tel foto j4
hoja h.jpg j1.jpg j2.jpg j3.jpg j4.jpg
adb shell wm size reset; adb shell wm density reset; adb shell settings put system font_scale 1.0; tel cierra tienda; tel abre tienda; sleep 3; tel tap "Abrir menú"; sleep 1; tel tap USD; tel atras; tel campo 0 "champu"; kb; sleep 5; tel ui | grep "Agregar\|Pedir"; tel tap "Agregar"; sleep 1.5; tel foto k1; tel ui | grep -i "carrito\|whats"
tel cierra tienda; tel abre tienda; tel tap Cuenta; sleep 3; tel tap "Preferencias de avisos"; sleep 4; tel foto k2; tel ui | head -40
hoja h2.jpg k1.jpg k2.jpg
