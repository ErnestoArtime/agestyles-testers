u() { tel ui | grep -vE "Abrir menú|Notificaciones" | cut -c1-150; }
docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "select metadata from seller where name like 'Dulces%'"
f=$(ls $T/fotos | head -1); adb push "$T/fotos/$f" /sdcard/Pictures/dulce.jpg >/dev/null; adb shell am broadcast -a android.intent.action.MEDIA_SCANNER_SCAN_FILE -d file:///sdcard/Pictures/dulce.jpg >/dev/null
date +%T
tel tap "Nuevo producto"; sleep 5; tel foto a1; u; tel baja; tel foto a2; u; tel baja; tel foto a3; u; tel baja; tel foto a4; u
hoja h1.jpg a1.jpg a2.jpg a3.jpg a4.jpg
