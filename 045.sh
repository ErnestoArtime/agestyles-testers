tel cierra negocio; adb shell settings put system font_scale 1.0; sleep 2; tel abre negocio; sleep 4; tel foto a1; tel cierra negocio
adb shell wm size reset; adb shell wm density reset; sleep 3
tel cierra tienda; sleep 1
adb shell screenrecord --size 540x1200 --bit-rate 2000000 --time-limit 40 /sdcard/v.mp4 &
sleep 1; tel abre tienda; tel tap "Todos los productos" ; tel tap "Lápices"; sleep 1; tel atras; tel tap "Alimentos"; sleep 2; tel tap "Abrir menú"; tel tap Tiendas; sleep 2; tel tap "Demo · Bodega"; sleep 2; wait; adb pull /sdcard/v.mp4 v.mp4; ls -la
