. $T/f.sh
tel tap "••••"; sleep 1; adb shell input swipe 540 1200 540 500 400; sleep 1; tel foto kb_scroll
tel atras; tel tap "AnaLab"; adb shell input keyevent 123; tel borra 17; tel atras
red 0 503; tel tap "Crear cuenta" 1; sleep 4; tel foto reg503; red 3000 0
adb shell "input tap 540 1737; input tap 540 1737; input tap 540 1737"; sleep 1; tel foto reglento; sleep 14; tel foto cuenta; red 0 0
tail -12 $T/puerta.log; db "select id,email,has_account,created_at from customer where email like 'ana%'"
tel ui
hoja a.jpg kb_scroll.jpg reg503.jpg reglento.jpg cuenta.jpg
