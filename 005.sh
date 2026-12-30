hojas() { for k in 0 1 2 3; do a=""; for j in 1 2 3 4 5; do f=$(printf p%02d $((k*5+j))).jpg; [ -f $f ] && a="$a $f"; done; [ -n "$a" ] && hoja h$k.jpg $a; done; }
tel cierra tienda; tel abre tienda; sleep 2; tel tap "Carrito"; sleep 4; tel tap "Ir a pagar"; sleep 5; tel foto p01; tel ui | sed -n 1,45p
tel tap "Lo recojo" 1; sleep 1; tel foto p02; tel ui | grep -E "^\*|F"
tel tap "Lo recojo"; sleep 1; tel foto p03; tel baja 1; sleep 1; tel foto p04; tel ui | grep -E "^\*|F"
tel tap "Número de teléfono"; tel escribe "51234567"; adb shell input keyevent 4; sleep 1
tel tap "Continuar"; sleep 7; tel foto p05; tel ui | grep -E "^\*" | tail -8; tel tap "Ir al pago"; sleep 6; tel foto p06; tel ui | grep -E "^\*" | tail -6
tel tap "Realizar pedido"; sleep 2; tel tap "Confirmar pedido"; sleep 14; tel foto p07; tel baja 1; tel foto p08; tel baja 2; tel foto p09; tel ui | grep -E "^\*" | tail -16
tel cierra tienda; tel abre tienda; sleep 2; tel tap "Abrir menú"; sleep 1; tel tap "Mis pedidos"; sleep 4; tel foto p10; hojas; tel fallos
