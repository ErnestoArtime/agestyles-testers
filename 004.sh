. $T/f.sh
ir t account/register; tel campo 0 "Ana"; tel campo 1 "Prueba"; adb shell input keyevent 111; tel campo 2 "ana@lab.example"; tel foto reg1; tel campo 3 "Laboratorio-2026"; tel foto reg2; adb shell input keyevent 4; sleep 1; tel tap "Crear cuenta" 1; sleep 6; tel ui; tel foto cuenta
tel baja; tel foto cuenta2; tel ui
tel tap Carrito; sleep 3; tel foto carrito; tel ui
hoja a.jpg reg1.jpg reg2.jpg cuenta.jpg cuenta2.jpg
