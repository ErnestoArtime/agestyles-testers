tel tap Confirmar; sleep 4; tel foto t3; $T/u.sh 12
tel tap Suspender; sleep 2; tel foto t4; $T/u.sh 6; tel tap Confirmar; sleep 5; tel foto t5; $T/u.sh 25
tail -6 $T/puerta.log | cut -c1-220
sed -i 's/^adb shell pm clear.*//' $T/e2.sh; true
hoja h.jpg t3.jpg t4.jpg t5.jpg
