adb shell pm clear com.eavlabs.agestyles.businesslab; tel abre negocio; tel campo 0 admin@lab.example; tel campo 1 Laboratorio-2026; tel tap Continuar; sleep 7; tel foto 1; tel ui | head -30
tel tap "Abrir menú"; sleep 2; tel ui | grep "^\*" | head -30; tel tap "Tiendas"; sleep 5; tel foto 2
