. $T/ay.sh
tel tap "Ir al pago"; sleep 6; tel foto i1; tel ui; tel baja 1; tel foto i2; tel ui | grep -iE "gestor|código|total"
adb shell svc wifi disable; adb shell svc data disable; sleep 3
tel tap "Realizar pedido"; sleep 6; tel foto i3; tel ui | tail -12
adb shell svc wifi enable; adb shell svc data enable; sleep 12
tel tap "Realizar pedido"; sleep 10; tel foto i4; tel ui; tel baja 2; tel foto i5; tel ui
tel cierra tienda; tel abre tienda; sleep 3; tel foto i6; tel ui | head -12; tel tap "Cuenta"; sleep 2; tel ui; tel tap "Abrir men"; sleep 2; tel tap "Mis pedidos"; sleep 3; tel foto i7; tel ui
Q "select display_id,email,status,customer_id from \"order\""
Q "select has_account,email from customer"
Q "select table_name from information_schema.tables where table_name like '%notification%'"
hoja h1.jpg i1.jpg i2.jpg i3.jpg i4.jpg i5.jpg i6.jpg i7.jpg; tel fallos
