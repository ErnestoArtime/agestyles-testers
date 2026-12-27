. $T/f.sh
tel xy 288 2240; sleep 2; red 0 503; adb shell input tap 540 2240; for i in 1 2 3; do sleep 1; tel foto e$i; done
red 0 0; tel tap Continuar; sleep 5; tel tap "Recogida en"; tel foto e4
red 0 503; tel tap "Ir al pago"; sleep 1; tel foto e5; red 0 0; sleep 4; tel tap "Ir al pago"; sleep 5; tel foto e6; tel ui | tail -22
hoja a.jpg e1.jpg e3.jpg e4.jpg e5.jpg e6.jpg
