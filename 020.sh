. $T/ay.sh
tel cierra tienda; tel abre tienda; tel tap "Abrir men"; sleep 2; tel tap "Ayuda de compra"; sleep 2; tel foto t1; tel ui; tel tap "¿Dónde está mi pedido"; sleep 1; tel foto t2; tel atras; tel atras; sleep 1
tel tap "Cuenta"; sleep 3; tel tap "Pedido #3"; sleep 5; tel baja 1; tel tap "Demo · Moda Malecón"; sleep 2; tel ui | head -3; tel tap "Sombrero de yarey"; sleep 2; tel ui | head -3; tel foto t3
tel tap "Opinar sobre Sombrero"; sleep 2; tel foto t4; tel ui | head -20; tel atras
tel tap "Catálogo"; sleep 2; tel tap "Abrir men"; sleep 2; tel tap "Tiendas"; sleep 4; tel foto t5; tel tap "Demo · Moda Malecón"; sleep 5; tel foto t6; tel ui | head -30; tel tap "Información de la tienda"; sleep 2; tel foto t7; tel ui | head -40
tel cierra tienda; adb shell am start -a android.intent.action.VIEW -d "https://tienda.eav-labs.com/product/$(Q "select id from product where title='Vestido de lino'")" | head; sleep 6; tel foto t8
hoja h1.jpg t1.jpg t2.jpg t3.jpg t4.jpg t5.jpg t6.jpg t7.jpg t8.jpg; tel fallos
