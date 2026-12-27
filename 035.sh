. $T/f.sh
ir(){ adb shell am start -a android.intent.action.VIEW -d "'agestyles-buyer-lab://$1'" >/dev/null 2>&1; sleep 7; }
q "select title,body,target from agestyles_notification order by created_at desc limit 1" 2>&1 | head -3
tel tap "Ir al inicio"; sleep 4; tel tap "Agregar Lápices"; sleep 3; tel tap Notificaciones; sleep 3; tel foto d0; tel atras; sleep 1
tel tap Cuenta; sleep 3; tel sube 1; tel ui | head -4; tel tap "Cerrar sesión"; sleep 6; tel foto d1; tel ui | sed -n 1,12p
tel tap Favoritos; sleep 4; tel foto d2; tel tap Carrito; sleep 2; tel foto d3
ir "account/orders/og_01MAVMCP9KNG84V8MH7127KSFQ"; tel foto d4; tel campo 0 "luis@lab.example"; tel campo 1 "Laboratorio-2026"; kb; tel tap "Iniciar sesión" 1; sleep 7; tel foto d5
hoja h.jpg d0.jpg d1.jpg d2.jpg d3.jpg d4.jpg d5.jpg
