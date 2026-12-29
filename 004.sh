tel cierra tienda; tel abre tienda
add(){ tel tap "Buscar productos"; tel escribe "$1"; sleep 3; adb shell input keyevent 4; tel tap "$2"; sleep 3; tel ui | grep -iE "vendido|elige|quedan|≈"; [ -n "$3" ] && tel tap "$3" && sleep 2; tel tap "Agregar al carrito"; sleep 4; tel tap "Borrar búsqueda"; sleep 1; }
add miel "Miel de abeja" ""
add mochila "Mochila escolar," "Azul"
tel foto d1; tel ui | head -12
tel tap "Carrito"; sleep 2; tel foto d2; tel ui | grep -vE "^ .*(Catál|Favor|Cuenta)"
tel tap "Quitar Miel"; sleep 3; tel foto d3; tel ui | head -20
tel tap "Ir a pagar"; sleep 5
tel campo 0 "yaneisi@example.com"; adb shell input keyevent 4; tel campo 1 "Yaneisi"; adb shell input keyevent 4; tel campo 2 "Perez"; adb shell input keyevent 4; tel baja 1; tel ui | grep "F"; tel foto d4
tel cierra tienda; tel abre tienda; sleep 2; tel foto d5; tel tap "Carrito"; sleep 2; tel tap "Ir a pagar"; sleep 5; tel foto d6; tel ui | grep "F"
hoja h1.jpg d1.jpg d2.jpg d3.jpg d4.jpg d5.jpg d6.jpg; tel fallos
