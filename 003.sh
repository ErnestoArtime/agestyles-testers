tel abre tienda; sleep 4; tel tap "Permitir" >/dev/null 2>&1; tel tap Cuenta; sleep 2; tel tap "Crear una cuenta"; sleep 3
tel campo 2 "prueba@lab.example"; adb shell input keyevent 66; sleep 2; tel escribe "Clave-12345"; sleep 1; tel foto a1
adb shell input keyevent 4; sleep 1
tel cierra tienda; entra.sh moda-malecon; tel tap "Permitir" >/dev/null 2>&1; sleep 3; tel foto b1
tel tap "Abrir menú de navegación"; sleep 2; tel foto b2; tel tap "Nuevo" >/dev/null 2>&1; tel atras
adb shell am start -a android.intent.action.VIEW -d "agestyles-negocio://product-new" >/dev/null 2>&1; sleep 4; tel foto b3
hoja a.jpg a1.jpg b1.jpg b2.jpg b3.jpg
adb shell dumpsys package com.eavlabs.agestyles.businesslab | grep -A3 "Scheme:" | head; tel fallos | tail -5
