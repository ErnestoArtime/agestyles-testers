. $T/f.sh
adb shell settings put system font_scale 1.0; tel cierra tienda; tel cierra negocio; tel abre tienda; tel tap Carrito; sleep 3; tel foto c1
adb shell pm clear com.eavlabs.agestyles.businesslab >/dev/null; tel abre negocio; tel foto l0; tel campo 0 "agestylesdevelop+demo-jugueteria@gmail.com"; tel foto l1; cierrakb; tel campo 1 "mal"; tel foto l2; cierrakb; tel tap Continuar; sleep 4; tel foto l3; tel ui
hoja a.jpg c1.jpg l0.jpg l1.jpg l2.jpg l3.jpg
entra.sh jugueteria; ir n store-info 5; tel foto i0; adb shell input swipe 360 900 360 300 400; tel ui | grep "F "; tel foto i1
N=$(tel ui | grep -c "F "); tel campo $((N-1)) "Prueba x"; tel foto i2; adb shell input swipe 360 600 360 300 400; tel foto i3; cierrakb
hoja b.jpg i0.jpg i1.jpg i2.jpg i3.jpg
