ir() { adb shell am start -a android.intent.action.VIEW -d "agestyles-business-lab://$1" com.eavlabs.agestyles.businesslab >/dev/null 2>&1; sleep ${2:-4}; }
u() { tel ui | grep -vE "Abrir menú" | cut -c1-140; }
adb shell settings put system font_scale 1.0; adb shell cmd uimode night no; sleep 2
tel cierra negocio; entra.sh moda-malecon; tel tap "Demo · Moda"; sleep 6
ir team; tel tap Invitar; sleep 2; tel foto a1; u | head -34
ir store-info; tel campo 0 51112233; tel atras; sleep 1; adb shell svc wifi disable; adb shell svc data disable; sleep 3
tel tap Guardar; sleep 14; tel foto a2; u | head -16
tel atras; sleep 2; tel foto a3; tel tap "Seguir editando"; sleep 1
tel tap Volver; sleep 1; tel tap "Salir sin guardar"; sleep 2
ir orders 12; tel foto a4; u | head -20; ir analytics 14; tel foto a5; u | head; ir store-coupons 14; tel foto a6
hoja h1.jpg a1.jpg a2.jpg a3.jpg a4.jpg a5.jpg a6.jpg
tel cierra negocio; tel abre negocio; sleep 8; tel foto b1; u | head -20
P=$(grep "demo-moda-malecon@" "$T/cuentas.txt" | grep -oE '"password":"[^"]+' | cut -d'"' -f4)
tel campo 0 "agestylesdevelop+demo-moda-malecon@gmail.com"; tel campo 1 "$P"; tel tap Continuar; sleep 25; tel foto b2; u | tail -12
adb shell svc wifi enable; adb shell svc data enable; hoja h2.jpg b1.jpg b2.jpg; tel fallos
