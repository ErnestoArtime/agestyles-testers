. $T/ay.sh
Q "select event_code,recipient_type,recipient_id,status from agestyles_notification order by created_at desc limit 8" 
Q "select * from agestyles_notification order by created_at desc limit 3" | cut -c1-500
Q "select * from agestyles_notification_delivery order by created_at desc limit 6" | cut -c1-400
tel tap "Cuenta"; sleep 2; tel tap "Crear una cuenta"; sleep 3
pon "Nombre" "Yaneisi"; pon "Apellido" "Perez"; tel ui | grep -E "\*F"; tel foto j1
tel tap "nombre@ejemplo"; tel escribe "yaneisi@example.com"; k; tel tap "Al menos 8"; tel escribe "Prueba2026x"; k; tel foto j2; tel tap "Crear cuenta"; sleep 7; tel foto j3; tel ui
tel tap "Abrir men"; sleep 2; tel foto j4; tel ui | tail -25; tel tap "Mis pedidos"; sleep 4; tel foto j5; tel ui | head -14
Q "select has_account,email,id from customer where email like 'yane%'"
hoja h1.jpg j1.jpg j2.jpg j3.jpg j4.jpg j5.jpg; tel fallos
