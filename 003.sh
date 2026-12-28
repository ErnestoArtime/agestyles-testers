tel campo 0 "yanet@lab.example"; tel campo 1 "Yanet"; tel campo 2 "Perez"; tel campo 3 "52345678"; adb shell input keyevent 4; sleep 1; tel tap Continuar; sleep 6; tel foto a; tel ui | grep "^\*"; tel tap "Ir al pago"; sleep 6; tel foto b; tel tap "Realizar pedido"; sleep 9; tel foto c; tel baja 2; tel foto d
hoja h.jpg a.jpg b.jpg c.jpg d.jpg; tel fallos
