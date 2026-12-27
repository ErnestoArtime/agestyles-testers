for f in belleza-perfume bodega-miel electrohogar-batadora moda; do :; done
ls $T/fotos | grep moda
adb shell mkdir -p /sdcard/Pictures; n=0; for f in $(ls $T/fotos | grep moda | head -4); do n=$((n+1)); adb push $T/fotos/$f /sdcard/Pictures/z$n.${f##*.} >/dev/null; adb shell am broadcast -a android.intent.action.MEDIA_SCANNER_SCAN_FILE -d file:///sdcard/Pictures/z$n.${f##*.} >/dev/null; done
tel tap "Configurar tienda"; sleep 2; tel foto a1; tel ui | grep '^\*'; tel tap "Configurar mi tienda"; sleep 5; tel ui | sed -n 1,40p; tel foto a2
tel tap "Productos" ; sleep 5; tel ui; tel foto a3
hoja a.jpg a1.jpg a2.jpg a3.jpg
