. $T/f.sh
ir t account/orders 4; tel tap "Compra 1"; sleep 4; tel foto ped; tel baja; tel foto ped2
tel atras; ir t favorites 3; tel xy 405 2230; sleep 3; tel foto cart; tel ui | grep "^\*"; tel tap "Ir a pagar"; sleep 5; tel foto co1; tel tap Continuar; sleep 6; tel foto co2; tel tap "Entrega a dom"; tel tap "Ir al pago"; sleep 6; tel foto co3; tel tap "Añadir código"; sleep 1; tel foto co4; tel ui | grep "F "
hoja a.jpg ped.jpg ped2.jpg cart.jpg co1.jpg; hoja b.jpg co2.jpg co3.jpg co4.jpg
tel atras; tel atras; tel atras
adb shell settings put system font_scale 1.3; tel cierra negocio; tel abre negocio; sleep 4; tel foto n1; ir n commissions 5; tel foto n2
tel cierra tienda; tel abre tienda; tel baja; tel foto n3
hoja c.jpg n1.jpg n2.jpg n3.jpg
