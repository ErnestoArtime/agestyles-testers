. $T/f.sh
red 0 503; tel cierra tienda; tel abre tienda; sleep 2; red 0 0; tel tap Reintentar; sleep 6; tel foto a1; ir t account 5; tel foto a2; adb shell input keyevent 3; sleep 2; adb shell monkey -p com.eavlabs.agestyles.buyerlab -c android.intent.category.LAUNCHER 1 >/dev/null 2>&1; sleep 5; tel foto a3
red 0 503; tel cierra negocio; tel abre negocio; sleep 3; tel foto b1; red 0 0; sleep 5; tel foto b2
tel cierra negocio; adb shell "svc wifi disable; svc data disable"; tel abre negocio; sleep 6; tel foto b3; adb shell "svc wifi enable; svc data enable"; sleep 12; tel foto b4
hoja a.jpg a1.jpg a2.jpg a3.jpg b1.jpg b2.jpg b3.jpg b4.jpg
