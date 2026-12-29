adb shell pm clear com.eavlabs.agestyles.businesslab >/dev/null; tel abre negocio; tel campo 0 "admin@lab.example"; tel campo 1 "Laboratorio-2026"; tel tap Continuar; sleep 9
tel tap "Abrir menú"; sleep 1.5; tel foto a1; tel ui | grep -E "^\*" | cut -c1-90
tel tap "Tema del dispositivo"; tel tap "Tema claro"; sleep 1; tel foto a2
tel tap Codificadores; sleep 5; tel tap Tallas; sleep 3; tel foto a3; tel ui | grep -E "^\*" | cut -c1-110
tel ui | grep -iE "opciones|más acciones|acciones" | head
hoja h1.jpg a1.jpg a2.jpg a3.jpg; tel fallos
