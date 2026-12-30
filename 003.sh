adb shell cmd uimode night no; tel fallos >/dev/null; adb shell pm clear com.eavlabs.agestyles.buyerlab >/dev/null
tel abre tienda; sleep 4; tel foto p01
tel tap "Buscar productos"; tel escribe "ropa lino"; sleep 3; adb shell input keyevent 4; tel foto p02
tel tap "Vestido de lino"; sleep 4; tel foto p03; tel ui | head -40; tel baja 1; tel foto p04
tel sube 2; tel tap "Ampliar"; sleep 2; tel foto p05; tel atras
tel tap "M"; sleep 1; tel tap "Agregar al carrito"; sleep 4; tel foto p06
tel tap "Borrar búsqueda"; tel tap "Buscar productos"; tel escribe "miel"; sleep 3; adb shell input keyevent 4; tel tap "Miel de abeja"; sleep 3; tel tap "Agregar al carrito"; sleep 4
tel tap "Carrito"; sleep 4; tel foto p07; tel ui | head -40
tel tap "Ir a pagar"; sleep 5; tel foto p08
tel campo 0 "yaneisi@example.com"; adb shell input keyevent 4; tel campo 1 "Yaneisi"; adb shell input keyevent 4; tel campo 2 "Perez"; adb shell input keyevent 4; tel foto p09
tel baja 1; tel foto p10; tel ui | grep -E "^\*" | head -30
adb shell svc wifi disable; adb shell svc data disable; tel cierra tienda; tel abre tienda; sleep 4; tel foto p11; tel tap "Carrito"; sleep 3; tel foto p12
adb shell svc wifi enable; adb shell svc data enable; sleep 14; tel foto p13
tel tap "Cuenta"; sleep 2; tel foto p14; tel tap "Abrir menú"; sleep 2; tel foto p15
for k in 0 1 2; do a=""; for j in 1 2 3 4 5; do a="$a $(printf p%02d $((k*5+j))).jpg"; done; hoja h$k.jpg $a; done; tel fallos
