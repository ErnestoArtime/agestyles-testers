hojas() { for k in 0 1 2 3; do a=""; for j in 1 2 3 4 5; do f=$(printf p%02d $((k*5+j))).jpg; [ -f $f ] && a="$a $f"; done; [ -n "$a" ] && hoja h$k.jpg $a; done; }
tel fallos >/dev/null; tel cierra tienda; tel abre tienda; sleep 2; tel tap "Carrito"; sleep 4; tel tap "Ir a pagar"; sleep 5
tel tap "Lo recojo"; sleep 2; tel foto p01; tel baja 1; tel foto p02; tel ui | grep -E "^\*|F" | tail -12
tel campo 3 "51234567"; adb shell input keyevent 4; tel tap "Continuar"; sleep 6; tel foto p03; tel ui | tail -25
tel tap "Continuar"; sleep 6; tel foto p04; tel ui | tail -20; tel baja 1
tel tap "Realizar pedido"; sleep 12; tel foto p05; tel baja 1; tel foto p06; tel ui | head -50
tel cierra tienda; tel abre tienda; sleep 2; tel tap "Abrir menú"; sleep 1; tel tap "Mis pedidos"; sleep 4; tel foto p07; tel ui | head -30
tel tap "Abrir menú"; sleep 1; tel tap "Contactar con AgeStyles"; sleep 3; tel foto p08; hojas; tel fallos
