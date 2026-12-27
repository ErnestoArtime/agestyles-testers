tel tap "Consultar a Calzado"; sleep 4; adb shell dumpsys activity activities | grep -oE "(wa.me|whatsapp)[^ ]{0,60}" | sort -u | head -5; adb logcat -d | grep -oE "wa\.me/[0-9]+|whatsapp[^ ]*phone=[0-9]+" | sort -u; tel foto a0
tel abre negocio; tel ui | sed -n 1,12p; tel tap Pedidos; sleep 5; tel ui; tel foto a1; tel tap "#1"; sleep 4; tel ui; tel foto a2
hoja a.jpg a0.jpg a1.jpg a2.jpg
