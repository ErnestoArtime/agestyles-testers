ir() { adb shell am start -a android.intent.action.VIEW -d "agestyles-business-lab://$1" com.eavlabs.agestyles.businesslab >/dev/null 2>&1; sleep ${2:-4}; }
u() { tel ui | cut -c1-190; }
tel tap "Ir al pago"; sleep 5; tel foto a1; u | tail -14; tel tap "Hacer el pedido" || tel tap "Realizar pedido" || tel xy 790 2240; sleep 10; tel foto a2; u; tel baja 2; tel foto a3; u | tail -22
hoja h1.jpg a1.jpg a2.jpg a3.jpg
adb shell pm clear com.eavlabs.agestyles.businesslab >/dev/null; tel abre negocio; tel campo 0 "yanet@lab.example"; tel campo 1 "Yanet-2026x"; tel tap Continuar; sleep 9
ir agent-sale 5; tel tap "Añadir Panetela"; sleep 2; tel ui | grep "En este"; tel atras; sleep 2; tel foto b1; ir agent-sale 5; tel foto b2; tel ui | grep -E "En este|Productos"
ir product-new 5; tel campo 0 "Pan de gloria"; tel atras; sleep 2; tel atras; sleep 2; tel foto b3; ir product-new 5; tel foto b4; tel ui | grep -i borrador
ir store-coupons; tel campo 0 HOLA5; tel atras; tel baja 2; tel foto b5; tel tap "Crear cup"; sleep 5; tel sube 4; tel foto b6; tel ui | sed -n 5,24p
hoja h2.jpg b1.jpg b2.jpg b3.jpg b4.jpg b5.jpg b6.jpg; tel fallos
