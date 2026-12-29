tel tap Cerrar; tel tap "Ver Pedido #21"; sleep 4; tel tap "Iniciar preparación"; sleep 2; tel tap "Iniciar preparación" 0; sleep 4; for i in 1 2 3; do tel xy 760 2237; sleep 4; done; tel foto a; tel ui | head -14; tel ui | tail -8
tel tap Cerrar; sleep 1; tel sube 5;  tel baja 1; tel foto b; tel ui | sed -n 5,40p
tel tap Llamar || true
