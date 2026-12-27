. $T/f.sh
adb shell wm size reset; adb shell wm density reset; sleep 3
tel cierra negocio; entra.sh jugueteria; sleep 4; tel ui | head -5
ir n product-new 5; tel campo 0 "Producto a medias"; cierrakb; adb shell input keyevent 3; sleep 4; tel foto v0; adb shell monkey -p com.eavlabs.agestyles.businesslab -c android.intent.category.LAUNCHER 1 >/dev/null; sleep 4; tel foto v1; tel ui | grep "F "
tel cierra negocio; tel abre negocio; sleep 3; tel foto v2; ir n product-new 5; tel foto v3; tel ui | grep "F \|orrador"
hoja a.jpg v1.jpg v2.jpg v3.jpg
ir n store-info 6; tel tap "+53 5 123 4567"; tel escribe 52221133; cierrakb; adb shell "for i in 1 2 3 4 5; do input swipe 540 1700 540 500 200; done"; sleep 1; tel ui | tail -12
red 0 401; tel tap Guardar; sleep 3; tel foto w1; tel ui; ir n orders 5; tel foto w2; red 0 0
tel cierra negocio; tel abre negocio; sleep 3; tel foto w3
hoja b.jpg w1.jpg w2.jpg w3.jpg
