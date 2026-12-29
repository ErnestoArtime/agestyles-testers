u() { tel ui | grep -vE "Abrir menú" | cut -c1-150; }
tel tap "Pendientes: 1"; sleep 2; tel foto a0
tel tap Notificaciones; sleep 5; tel foto a1; u | head -14; tel tap "Dulces de Yanet"; sleep 5; tel foto a2; u | head -40
tel tap "Dulces de Yanet"; sleep 4; tel foto a3; u | head -40; tel tap Aprobar; sleep 3; tel foto a4; u; tel tap Confirmar; sleep 5; tel foto a5; date +%T
hoja h1.jpg a0.jpg a1.jpg a2.jpg a3.jpg a4.jpg a5.jpg
adb shell pm clear com.eavlabs.agestyles.businesslab >/dev/null; tel abre negocio; tel campo 0 "yanet@lab.example"; tel campo 1 "Yanet-2026x"; tel tap Continuar; sleep 9; tel foto b1; u | head -30
tel tap Notificaciones; sleep 4; tel foto b2; u; tel atras
tel tap Más; sleep 2; tel tap "Configurar tienda"; sleep 1; tel tap "Primeros pasos"; sleep 5; tel foto b3; u | head -14; tel tap "Ver mi tienda en"; sleep 9; tel foto b4; tel ui | head -30
hoja h2.jpg b1.jpg b2.jpg b3.jpg b4.jpg
