ir() { adb shell am start -a android.intent.action.VIEW -d "agestyles-business-lab://$1" com.eavlabs.agestyles.businesslab >/dev/null 2>&1; sleep ${2:-4}; }
u() { tel ui | grep -vE "Abrir menú" | cut -c1-140; }
tel tap "Panetela"; sleep 4; tel foto t1; tel baja; tel tap "Dulces de Yanet"; sleep 5; tel foto t2; u | head -40; tel baja; tel foto t3
hoja h1.jpg t1.jpg t2.jpg t3.jpg
tel abre negocio
# buscar en el menú
tel tap "Abrir menú"; sleep 2; tel tap "Buscar en Negocio"; tel escribe horario; adb shell input keyevent 66; sleep 4; tel foto b1; u | head -12
ir store-share; tel foto s1; u | head -20
hoja h2.jpg b1.jpg s1.jpg
