. $T/f.sh
tel tap Cuenta; sleep 3; tel baja 1; tel tap "Cerrar sesión"; sleep 6; tel foto e0; tel ui | grep "^\*" | head -5; tel tap "Iniciar sesión" 1; sleep 2; tel ui | grep "F "
tel campo 0 "marta@lab.example"; tel campo 1 "abcdefgh123"; kb; tel tap "Iniciar sesión" 1; sleep 7; tel foto e1; tel tap Carrito; sleep 3; tel foto e2
tel cierra tienda; tel abre tienda; sleep 3; tel tap Notificaciones; sleep 4; tel tap "¡Ya está"; sleep 6; tel foto e3; tel ui | head -2; tel tap Catálogo; sleep 3; tel foto e4; tel ui | head -2; tel tap Catálogo; sleep 3; tel foto e5
hoja h.jpg e0.jpg e1.jpg e2.jpg e3.jpg e4.jpg e5.jpg
