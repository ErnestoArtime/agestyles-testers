. $T/f.sh
tel tap Aplicar; sleep 1; tel foto p1; tel ui | sed -n 3,6p
python3 -c "from PIL import Image; Image.new('RGB',(1600,700),(200,90,60)).save('b.jpg')"; adb push b.jpg /sdcard/Pictures/b.jpg >/dev/null; adb shell am broadcast -a android.intent.action.MEDIA_SCANNER_SCAN_FILE -d file:///sdcard/Pictures/b.jpg >/dev/null; sleep 2
tel tap "Subir imagen"; sleep 4; tel foto p2; tel ui | head -30
