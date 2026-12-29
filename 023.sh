u() { tel ui | cut -c1-170; }
for i in 1; do tel campo 0 ""; adb shell input keyevent 123; tel borra 40; tel escribe "ana@lab.example"; adb shell input keyevent 111; sleep 1; done
tel tap Continuar; sleep 6; tel foto a1; u | tail -28; tel tap Continuar; sleep 6; tel foto a2; u | tail -30
tel tap "Hacer pedido" || tel tap "Confirmar pedido" || tel tap "Enviar pedido" || tel tap Confirmar; sleep 10; tel foto a3; u; tel baja; tel foto a4; u | tail -25
hoja h1.jpg a1.jpg a2.jpg a3.jpg a4.jpg
