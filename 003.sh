Q(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
tel cierra tienda; tel abre tienda
tel tap "Buscar productos"; tel escribe "vestido"; sleep 3; adb shell input keyevent 4; tel tap "Vestido de lino, 32"; sleep 3; tel tap "M"; sleep 2; tel tap "Agregar al carrito"; sleep 3; tel foto c1
tel tap "Borrar búsqueda"; tel tap "Buscar productos"; tel escribe "mochila"; sleep 3; adb shell input keyevent 4; tel tap "Mochila escolar, 21"; sleep 3; tel ui | grep -iE "tienda|agregar|queda|elige"; tel tap "Agregar al carrito"; sleep 3
tel tap "Borrar búsqueda"; tel tap "Buscar productos"; tel escribe "miel"; sleep 3; adb shell input keyevent 4; tel tap "Miel de abeja"; sleep 3; tel tap "Agregar al carrito"; sleep 3
tel tap "Carrito" ; sleep 3; tel foto c2; tel ui
tel tap "Quitar Miel"; sleep 3; tel foto c3; tel ui | head -30
tel tap "Ir a pagar"; sleep 5; tel foto c4; tel ui; tel baja 1; tel foto c5; tel ui
hoja h1.jpg c1.jpg c2.jpg c3.jpg c4.jpg c5.jpg; tel fallos
