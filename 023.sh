. $T/f.sh
tel cierra tienda; tel abre tienda; sleep 3; tel foto t0; tel tap "Abrir menú"; tel foto t1; tel atras
tel tap Filtros; sleep 2; tel foto t2; tel atras
tel baja; tel foto t3; tel tap "Lápices"; sleep 3; tel foto t4; tel ui | tail -12; tel tap "Agregar"; sleep 2; tel foto t5
ir t account 4; tel foto t6
for s in stores favorites notifications account/orders; do ir t $s 4; tel foto $(echo $s|tr / _); done
tel tap "Pedido" ; sleep 3; tel foto ped; tel ui | head -30
adb shell am start -W -a android.intent.action.VIEW -d "agestyles-buyer-lab:///cart" com.eavlabs.agestyles.buyerlab >/dev/null; tel tap Carrito; sleep 3; tel foto cart; tel tap "Ir a pagar"; sleep 5; tel foto co1; tel tap Continuar; sleep 6; tel tap "Entrega a dom"; tel foto co2; tel tap "Ir al pago"; sleep 6; tel foto co3
hoja a.jpg t0.jpg t1.jpg t2.jpg t3.jpg t4.jpg; hoja b.jpg t5.jpg t6.jpg stores.jpg favorites.jpg notifications.jpg; hoja c.jpg account_orders.jpg ped.jpg cart.jpg co1.jpg co2.jpg; hoja d.jpg co3.jpg
tel fallos
