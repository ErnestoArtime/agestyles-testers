. $T/f.sh
ir t account/register; tel ui | grep F
# limpiar correo
tel tap "ana@lab"; adb shell input keyevent 123; tel borra 16; 
tel ui | grep "F "
adb shell input keyevent 66; sleep 1; tel escribe "Laboratorio-2026"; sleep 1; tel foto reg3; tel ui | grep "F \|Crear"
tel atras; tel tap "Crear cuenta" 1; tel xy 540 1737; sleep 5; tel foto cuenta; tel ui | head -30
tel tap Carrito; tel tap "Ir a pagar"; sleep 5; tel ui; tel foto pago1; tel baja; tel foto pago2; tel ui
hoja a.jpg reg3.jpg cuenta.jpg pago1.jpg pago2.jpg
