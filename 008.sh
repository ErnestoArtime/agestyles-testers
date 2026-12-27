. $T/f.sh
cat >> $T/f.sh <<'E'
kb(){ adb shell dumpsys input_method | grep -o "mInputShown=[a-z]*" | head -1; }
cierrakb(){ kb | grep -q true && adb shell input keyevent 4; sleep 1; }
E
. $T/f.sh
ir t account/register; tel ui | grep "F "; kb
tel campo 3 "Laboratorio-2026"; kb; tel foto k1; adb shell input swipe 540 1300 540 700 500; sleep 1; kb; tel foto k2
cierrakb; tel tap "AnaLab" && { adb shell input keyevent 123; tel borra 17; cierrakb; } || { tel campo 0 Ana; cierrakb; tel campo 1 Prueba; cierrakb; tel campo 2 ana@lab.example; cierrakb; }
tel ui | grep "F \|Crear"
red 0 503; tel xy 540 1737; sleep 3; tel foto reg503; red 3000 0
adb shell "input tap 540 1737; input tap 540 1737; input tap 540 1737"; sleep 1; tel foto reglento; sleep 16; red 0 0; tel foto cuenta
tail -12 $T/puerta.log; db "select id,email,has_account,created_at from customer where email like 'ana%'"
tel ui
hoja a.jpg k1.jpg k2.jpg reg503.jpg reglento.jpg cuenta.jpg
