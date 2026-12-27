. $T/f.sh
tel cierra tienda; tel abre tienda; tel tap Carrito; sleep 2; tel tap "Ir a pagar"; sleep 5; tel tap Continuar; sleep 5; tel tap "Recogida en"; tel tap "Ir al pago"; sleep 5; tel foto p0
db "select count(*) from \"order\""
red 3000 0; adb shell "input tap 790 2240; sleep 10; svc wifi disable; svc data disable"; sleep 10; tel foto p1; tail -4 $T/puerta.log | cut -c1-110;  db "select count(*) from \"order\""
red 0 0; adb shell "svc wifi enable; svc data enable"; sleep 10; tel foto p2; tel cierra tienda; tel abre tienda; sleep 3; tel foto p3; tel ui | head -14; tel tap Carrito; sleep 3; tel foto p4; db "select count(*) from \"order\""
hoja a.jpg p0.jpg p1.jpg p2.jpg p3.jpg p4.jpg
