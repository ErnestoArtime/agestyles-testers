. $T/f.sh
adb shell cmd uimode night yes; sleep 3
tel cierra negocio; tel abre negocio; ir n orders 5; tel tap "Pedido #2"; sleep 4; tel foto d1; tel ui | grep "^\*"; tel atras
ir n products 4; tel tap "Pelota de"; sleep 3; tel foto d2; tel tap "Editar producto"; sleep 4; tel foto d3; adb shell input swipe 540 1700 540 700 400; sleep 1; tel foto d3b; tel atras; tel atras
ir n team 4; tel tap "Luis Demo"; sleep 2; tel ui | grep "^\*"; tel tap "Quitar"; sleep 1; tel foto d4; tel atras
hoja a.jpg d1.jpg d2.jpg d3.jpg d3b.jpg d4.jpg
ir n store-info 5; tel xy 938 538; tel foto sw; tel xy 938 538
ir n notification-preferences 4; tel foto e1
ir t "?y=2" 4; tel tap Filtros; tel foto e2; tel atras; ir t account/orders 4; tel tap "Compra #2"; sleep 3; tel foto e3; ir t notification-preferences 4; tel foto e4; tel tap "Abrir menú" ; ir t account 3; tel tap "Datos personales"; sleep 2; tel foto e5
hoja b.jpg sw.jpg e1.jpg e2.jpg e3.jpg e4.jpg e5.jpg
tel fallos | tail -5
