tel tap "Registrar cobro"; sleep 2; tel foto a; tel ui | tail -20
adb shell pm clear com.eavlabs.agestyles.businesslab >/dev/null; tel abre negocio; tel campo 0 admin@lab.example; tel campo 1 Laboratorio-2026; tel tap Continuar; sleep 8; tel foto b; tel ui | head -40
