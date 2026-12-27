. $T/f.sh
echo 'finx(){ adb shell "for i in 1 2 3 4 5 6; do input swipe 20 1700 20 400 200; done"; sleep 1; }' >> $T/f.sh; . $T/f.sh
entra.sh jugueteria; ir n store-info 6; tel tap "+53 5 123 4567"; tel escribe 52221133; cierrakb; finx; tel foto a1
red 0 503; tel tap "Guardar información"; sleep 1; tel foto a2; tel ui | tail -5; sleep 2
red 3000 0; tel tap "Guardar información"; tel foto a3; tel tap "Guardar información"; sleep 8; tel foto a4; red 0 0
tail -5 $T/puerta.log | cut -c1-120
tel sube 5; tel foto a5; tel ui | grep "F "
tel tap "+53 5 123 4567"; tel escribe 53334444; cierrakb; adb shell input swipe 540 500 540 1700 400; sleep 4; tel foto a6; tel ui | grep "F "
hoja a.jpg a1.jpg a2.jpg a3.jpg a4.jpg a5.jpg a6.jpg
db "select metadata from seller where handle='demo-jugueteria'" | cut -c1-600
