. $T/ay.sh
tel campo 0 ""; adb shell input keyevent 123; tel borra 5; tel campo 1 "Perez"; k; tel ui | grep -E "\*F"; tel tap "Crear cuenta" 1; tel ui | grep -c "Crea tu cuenta"; tel tap "Crear cuenta" 2; sleep 8; tel foto j3; tel ui
tel tap "Ver todos"; sleep 4; tel foto j5; tel ui | head -14
Q "select has_account,email,id from customer where email like 'yane%'"
tel atras; sleep 2; tel baja 1; tel tap "Datos personales"; sleep 2; tel foto j6; tel ui; tel atras; sleep 2; tel baja 1; tel tap "Preferencias"; sleep 3; tel foto j7; tel ui; tel baja 1; tel foto j8
hoja h1.jpg j3.jpg j5.jpg j6.jpg j7.jpg j8.jpg; tel fallos
