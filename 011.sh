u() { tel ui | grep -vE "Abrir menú" | cut -c1-150; }
adb shell cmd package query-activities --brief -a android.intent.action.VIEW -c android.intent.category.BROWSABLE -d "agestyles-business://x" | tail -2
adb shell dumpsys package com.eavlabs.agestyles.businesslab | grep -A3 "Schemes" | head -20
tel tap "Abrir menú"; sleep 2; tel tap "Página pública"; sleep 1; tel foto b0; tel tap "Compartir mi tienda"; sleep 5; tel foto b1; u; tel baja; tel foto b2; u | tail -14
tel atras; sleep 1; tel tap "Abrir menú"; sleep 2; tel tap "Configurar tienda"; sleep 1; tel tap "Primeros pasos"; sleep 5; tel tap "Ver mi tienda en"; sleep 10; tel foto b3; tel ui | head -12
adb shell am force-stop com.android.chrome
tel abre tienda; sleep 4; tel foto c1; u | head -50
hoja h1.jpg b0.jpg b1.jpg b2.jpg b3.jpg c1.jpg
