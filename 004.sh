hojas() { for k in 0 1 2 3; do a=""; for j in 1 2 3 4 5; do f=$(printf p%02d $((k*5+j))).jpg; [ -f $f ] && a="$a $f"; done; [ -n "$a" ] && hoja h$k.jpg $a; done; }
adb shell cmd uimode night no; adb shell pm clear com.eavlabs.agestyles.buyerlab >/dev/null; tel abre tienda; sleep 4
buscar() { tel tap "Catálogo"; sleep 1; tel tap "Buscar productos"; tel escribe "$1"; sleep 4; adb shell input keyevent 4; sleep 1; }
buscar "mochila"; tel tap "Mochila escolar,"; sleep 5; tel tap "Azul"; sleep 1; tel tap "Agregar al carrito"; sleep 5
tel tap "Borrar búsqueda"; buscar "miel"; tel tap "Miel de abeja natural,"; sleep 5; tel tap "Agregar al carrito"; sleep 5; tel tap "Carrito"; sleep 4; tel foto p01
tel tap "Ir a pagar"; sleep 5; tel tap "Lo recojo"; sleep 1; tel campo 0 "yaneisi@example.com"; adb shell input keyevent 4; tel campo 1 "Yaneisi"; adb shell input keyevent 4; tel campo 2 "Perez"; adb shell input keyevent 4; tel campo 3 "51234567"; adb shell input keyevent 4; tel foto p02
tel tap "Continuar"; sleep 7; tel foto p03; tel tap "Ir al pago"; sleep 6; tel foto p04; tel ui | tail -22
tel tap "Realizar pedido"; sleep 14; tel foto p05; tel baja 1; tel foto p06; tel baja 2; tel foto p07; tel ui | grep -E "^\*" | tail -16
tel cierra tienda; tel abre tienda; sleep 2; tel tap "Abrir menú"; sleep 1; tel tap "Mis pedidos"; sleep 4; tel foto p08; tel ui | head -40; hojas; tel fallos
