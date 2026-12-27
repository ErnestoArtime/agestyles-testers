tel tap "Volver a Negocio"; sleep 3; tel foto a1
tel campo 0 yanet@lab.example; tel campo 1 cortaClave-2026; tel tap Continuar; sleep 6; tel ui; tel foto a2
adb shell pm clear com.eavlabs.agestyles.businesslab >/dev/null; tel abre negocio; tel campo 0 admin@lab.example; tel campo 1 Laboratorio-2026; tel tap Continuar; sleep 9; tel ui; tel foto a3
hoja a.jpg a1.jpg a2.jpg a3.jpg
