u() { tel ui | grep -vE "Abrir menú|Notificaciones" | cut -c1-150; }
tel campo 2 5; tel campo 3 3; tel atras; sleep 1; tel tap "Guardar cambios"; sleep 8; tel foto a1; u | head -30; date +%T
adb shell pm clear com.eavlabs.agestyles.businesslab >/dev/null; tel abre negocio; tel campo 0 "admin@lab.example"; tel campo 1 "Laboratorio-2026"; tel tap Continuar; sleep 9; tel foto a2; u | head -40
tel tap Tiendas || true; sleep 5; tel foto a3; u | head -40
tel tap "Dulces de Yanet"; sleep 4; tel foto a4; u
hoja h1.jpg a1.jpg a2.jpg a3.jpg a4.jpg
