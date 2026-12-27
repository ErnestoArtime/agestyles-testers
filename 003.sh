for f in moda-malecon-guayabera moda-malecon-vestido-lino bodega-miel; do adb push $T/fotos/$f.jpg /sdcard/Pictures/$f.jpg >/dev/null; adb shell am broadcast -a android.intent.action.MEDIA_SCANNER_SCAN_FILE -d file:///sdcard/Pictures/$f.jpg >/dev/null; done
tel xy 324 2250; sleep 5; tel ui; tel foto prod
tel campo 0 vestido; sleep 3; tel foto busca; tel ui | head -30
