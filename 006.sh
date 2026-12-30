hojas() { for k in 0 1 2 3; do a=""; for j in 1 2 3 4 5; do f=$(printf p%02d $((k*5+j))).jpg; [ -f $f ] && a="$a $f"; done; [ -n "$a" ] && hoja h$k.jpg $a; done; }
tel cierra tienda; tel abre tienda; sleep 2; tel tap "Carrito"; sleep 4; tel tap "Ir a pagar"; sleep 5
tel xy 446 1664; sleep 2; tel foto p01; tel ui | grep -E "^\*|F" | tail -12
tel tap "Número de teléfono"; tel escribe "51234567"; adb shell input keyevent 4; sleep 1; tel tap "Continuar"; sleep 7; tel foto p02
tel tap "Ir al pago"; sleep 6; tel foto p03; tel ui | grep -E "^\*" | tail -6
tel tap "Realizar pedido"; sleep 2; tel foto p04; tel tap "Confirmar"; sleep 14; tel foto p05; tel baja 1; tel foto p06; tel baja 2; tel foto p07; tel ui | grep -E "^\*" | tail -16
tel cierra tienda; tel abre tienda; sleep 2; tel tap "Abrir menú"; sleep 1; tel tap "Mis pedidos"; sleep 4; tel foto p08; hojas; tel fallos
