. $T/f.sh
adb shell settings put system font_scale 1.3; adb shell wm size 720x1280; adb shell wm density 320; sleep 3
tel cierra tienda; tel cierra negocio; tel abre tienda; tel foto t0; tel tap "Abrir menú"; tel foto t1; tel atras
adb shell input swipe 360 900 360 400 400; tel tap "Mochila escolar, "; sleep 3; tel foto t2; tel atras
tel tap Carrito; sleep 3; tel foto t3; tel ui | grep "^\*"; tel tap "Ir a pagar"; sleep 5; tel foto t4; tel tap Continuar; sleep 6; tel foto t5; tel tap "Recogida en"; tel tap "Ir al pago"; sleep 5; tel foto t6
ir t account 4; tel foto t7
hoja a.jpg t0.jpg t1.jpg t2.jpg t3.jpg; hoja b.jpg t4.jpg t5.jpg t6.jpg t7.jpg
tel abre negocio; for s in products inventory product-new agent-sale more store-coupons commissions; do ir n $s 4; tel foto $s; done; tel tap "Abrir menú"; tel foto menu; tel atras
hoja c.jpg products.jpg inventory.jpg product-new.jpg agent-sale.jpg; hoja d.jpg more.jpg store-coupons.jpg commissions.jpg menu.jpg
