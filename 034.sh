. $T/ir.sh
f=$(ls $T/media/* | grep -E "jpg|webp|png" | head -1); python3 -c "
from PIL import Image; import sys; Image.open('$f').convert('RGB').resize((1200,600)).save('b.png')"; adb push b.png /sdcard/Pictures/b.png | tail -1; adb shell "am broadcast -a android.intent.action.MEDIA_SCANNER_SCAN_FILE -d file:///sdcard/Pictures/b.png" >/dev/null
tel tap "Añadir banner"; sleep 5; tel foto w0; $T/u.sh 20
tel ui | grep "Photo taken\|Foto" | head -3; tel tap "Photo taken" >/dev/null; sleep 6; tel foto w1; $T/u.sh 20
hoja h.jpg w0.jpg w1.jpg
