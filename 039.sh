. $T/f.sh
tel abre tienda; tel tap Carrito; sleep 2; tel tap "Código de cupón"; tel escribe "HOLA5"; sleep 1; tel foto k1; tel ui | grep "F "; cierrakb; tel tap Aplicar; sleep 2; tel foto k2
red 3000 0; adb shell "input tap 460 674; input tap 460 674; input tap 460 674"; sleep 1; tel foto k3; sleep 14; tel foto k4; red 0 0; tail -6 $T/puerta.log | cut -c1-150
hoja a.jpg k1.jpg k2.jpg k3.jpg k4.jpg
tel abre negocio; ir n inventory 6; red 3000 0; adb shell "input tap 805 1340; input tap 805 1340; input tap 805 1340"; sleep 1; tel foto i1; sleep 14; red 0 0; tel foto i2; tail -8 $T/puerta.log | cut -c1-120 | grep POST
ir n store-coupons 5; tel campo 0 LAB10; cierrakb; finx; tel foto c1; red 0 503; tel tap "Crear cupón"; sleep 2; tel foto c2; red 3000 0; finx; tel tap "Crear cupón"; adb shell "input tap 540 1900"; sleep 10; red 0 0; tel foto c3; tail -8 $T/puerta.log | cut -c1-120 | grep POST; tel ui | head -20
hoja b.jpg i1.jpg i2.jpg c1.jpg c2.jpg c3.jpg
