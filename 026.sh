tel tap "Continuar"; sleep 2; tel foto 1; echo "--- vacio:"; tel ui | grep -iE "indica|falta|escribe|obligat|válid|elige" 
tel sube 2; tel ui | grep -n "F " 
esc() { tel ui | grep -F "$1" >/dev/null || tel baja; tel tap "$1"; sleep 1; tel escribe "$2"; adb shell input keyevent 111; sleep 1; }
esc "Correo electrónico" "compra@lab.example"; esc "Nombre" "Ana"; esc "Apellido" "Prueba"; esc "Calle, número" "Calle 13 vedado"; sleep 3; tel foto 2; tel ui | grep "^\*" | head -20
