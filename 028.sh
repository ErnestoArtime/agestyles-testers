. $T/f.sh
fin(){ adb shell "for i in 1 2 3 4 5 6; do input swipe 540 1700 540 500 200; done"; sleep 1; }
ir n store-info 6; tel tap "+53 5 123 4567"; tel escribe 52221133; cierrakb; fin; tel foto a1
red 0 503; tel tap "Guardar información"; sleep 1; tel foto a2; sleep 3; tel foto a3; tel ui | head -12; tel sube 6; tel foto a4; tel ui | grep "F " | head -3
red 0 0; fin; red 3000 0; tel tap "Guardar información"; tel foto a5; tel tap "Guardar información"; sleep 8; tel foto a6; red 0 0
tail -8 $T/puerta.log | cut -c1-120
hoja a.jpg a1.jpg a2.jpg a3.jpg a4.jpg a5.jpg a6.jpg
red 0 401; tel cierra negocio; tel abre negocio; sleep 3; tel foto b1; red 0 0; tel cierra negocio; tel abre negocio; sleep 2; tel foto b2
adb shell pm clear com.eavlabs.agestyles.businesslab; ir n orders 9; tel foto b3; ir n store-info 5; tel foto b4; ir n product-new 5; tel foto b5; ir n admin/usuarios 5; tel foto b6
hoja b.jpg b1.jpg b2.jpg b3.jpg b4.jpg b5.jpg b6.jpg
