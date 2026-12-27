tel abre tienda; sleep 4; tel foto 1; tel campo 0 guayabera; adb shell input keyevent 66; sleep 4; tel tap "Guayabera clásica,"; sleep 4; tel foto 2
tel tap "Elige talla"; sleep 1; tel foto 3; tel tap "M"; sleep 3; tel foto 4; tel tap "Agregar al carrito"; sleep 3; tel tap Carrito; sleep 3; tel tap "Ir a pagar"; sleep 5; tel foto 5
hoja a.jpg 1.jpg 2.jpg 3.jpg 4.jpg
esc() { tel tap "$1"; sleep 1; tel escribe "$2"; adb shell input keyevent 111; sleep 1; }
esc "Correo electrónico" compra@lab.example; esc "Nombre" Ana; esc "Apellido" Prueba; tel tap "Calle, número"; sleep 1; tel escribe "Calle 13 vedado"; sleep 4; tel foto 6; tel ui | grep "^\* Usar" | head -4; tel tap "Usar Calle 13 #51" || tel tap "Usar Calle 13"; sleep 4; tel foto 7; tel ui | grep "F "
adb shell input keyevent 111; for i in 1 2 3 4 5 6; do tel ui | grep -q "Número de teléfono" && break; adb shell input swipe 30 1700 30 900 400; sleep 1; done; tel tap "Número de teléfono"; sleep 1; tel escribe 51234567; adb shell input keyevent 4; sleep 1; tel tap Continuar; sleep 7; tel tap "Entrega a domicilio"; sleep 1; tel foto 8
hoja b.jpg 5.jpg 6.jpg 7.jpg 8.jpg
tel tap "Ir al pago"; sleep 6; tel foto 9; tel tap "Realizar pedido"; sleep 10; tel foto 10; hoja c.jpg 9.jpg 10.jpg; tel fallos
