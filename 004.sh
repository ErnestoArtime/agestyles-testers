hojas() { for k in 0 1 2 3; do a=""; for j in 1 2 3 4 5; do f=$(printf p%02d $((k*5+j))).jpg; [ -f $f ] && a="$a $f"; done; [ -n "$a" ] && hoja h$k.jpg $a; done; }
tel fallos >/dev/null; adb shell pm clear com.eavlabs.agestyles.buyerlab >/dev/null; tel abre tienda; sleep 4
buscar() { tel tap "Catálogo"; sleep 1; tel tap "Buscar productos"; tel escribe "$1"; sleep 4; adb shell input keyevent 4; sleep 1; }
buscar "moda"; tel foto p01; tel ui | grep "^\*" | sed -n 6,16p
tel tap "Borrar búsqueda"; buscar "mochila"; tel foto p02; tel tap "Mochila escolar,"; sleep 5; tel foto p03; tel ui | head -45; tel baja 1; tel foto p04; tel sube 2
tel xy 540 700; sleep 2; tel foto p05; tel atras; sleep 1
tel tap "Azul"; sleep 1; tel tap "Agregar al carrito"; sleep 5; tel foto p06
tel tap "Carrito"; sleep 4; tel foto p07; tel ui | head -30
tel tap "Ir a pagar"; sleep 5; tel campo 0 "yaneisi@example.com"; adb shell input keyevent 4; tel campo 1 "Yaneisi"; adb shell input keyevent 4; tel campo 2 "Perez"; adb shell input keyevent 4; tel foto p08; tel baja 1; tel foto p09; tel ui | grep -E "^\*" | tail -14
tel cierra tienda; tel abre tienda; sleep 2; tel tap "Carrito"; sleep 4; tel tap "Ir a pagar"; sleep 5; tel foto p10; tel ui | grep F
hojas; tel fallos
