ls $T/fotos | head -50; f=$(ls $T/fotos/*| head -3); i=1; for x in $f; do python3 -c "
from PIL import Image;import sys
im=Image.open(sys.argv[1]).convert('RGB');print(im.size);im.save('/tmp/foto$i.jpg')" $x; adb push /tmp/foto$i.jpg /sdcard/Pictures/foto$i.jpg; adb shell am broadcast -a android.intent.action.MEDIA_SCANNER_SCAN_FILE -d file:///sdcard/Pictures/foto$i.jpg >/dev/null; i=$((i+1)); done
ir "Perfil de la tienda"; tel foto a; tel ui; tel baja; tel foto b
tel tap "Subir logo"; sleep 4; tel foto c; tel ui
hoja h.jpg a.jpg b.jpg c.jpg
