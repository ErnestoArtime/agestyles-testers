tel cierra tienda; tel abre tienda
tel tap "Buscar productos"; tel escribe "vestido"; sleep 3; adb shell input keyevent 4; tel tap "Vestido de lino, 32"; sleep 3; tel foto b1; tel ui
tel tap "XL"; sleep 2; tel foto b2; tel ui | tail -14
tel tap "Avísame"; sleep 3; tel foto b3; tel ui | head -30
tel atras; sleep 2; tel foto b4; tel ui | head -20
tel tap "Vestido de lino, 32"; sleep 3; tel tap "Ver ficha completa"; sleep 3; tel foto b5; tel ui
tel tap "Agregar"; tel tap "Elige talla"; sleep 1; tel foto b6
tel tap "M"; sleep 3; tel foto b7; tel ui; tel baja 1; tel foto b8; tel ui; tel baja 2; tel foto b9
hoja h1.jpg b1.jpg b2.jpg b3.jpg b4.jpg b5.jpg; hoja h2.jpg b6.jpg b7.jpg b8.jpg b9.jpg
tel fallos
