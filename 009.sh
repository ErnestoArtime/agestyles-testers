. $T/f.sh
tel tap Carrito; tel tap "Ir a pagar"; sleep 5; tel baja; tel ui | grep "F "
tel tap "Número de tel" ; tel escribe 52345678; sleep 1; tel foto c1; adb shell input swipe 540 1300 540 700 500; sleep 1; tel foto c2; cierrakb
tel tap "Calle"; tel escribe "Calle 23 101"; cierrakb
tel tap "Municipio de La Habana, Sin"; sleep 2; tel foto c3; tel ui | head -30; tel tap "Playa"; sleep 1; tel foto c4
hoja a.jpg c1.jpg c2.jpg c3.jpg c4.jpg
tel ui
