K=com.eavlabs.agestyles.businesslab
adb shell cmd uimode night yes; adb shell settings put system font_scale 1.3
for i in 1 2 3 4 5; do
  adb shell pm clear $K >/dev/null; s=$(date +%s); adb shell monkey -p $K -c android.intent.category.LAUNCHER 1 >/dev/null 2>&1
  tel espera "Correo del equipo" 60 && echo "arranque $i: $(( $(date +%s) - s )) s"
done
tel campo 0 "admin@lab.example"; tel campo 1 "Laboratorio-2026"; tel foto a0; tel ui | grep -i continuar; tel tap Continuar; sleep 2; tel foto a1; sleep 6; tel foto a2; tel ui | head -5
tel tap Continuar; sleep 8; tel foto a3; tel ui | head -5
adb shell am force-stop $K; s=$(date +%s); adb shell monkey -p $K -c android.intent.category.LAUNCHER 1 >/dev/null 2>&1; tel espera "Resumen" 60 && echo "recordada: $(( $(date +%s) - s )) s"; tel foto a4
tel tap "Abrir menú"; sleep 2; tel tap "Tiendas"; sleep 4; tel tap "Demo · Moda"; sleep 3; tel foto a5; tel tap "Suspender"; sleep 3; tel foto a6; tel atras; tel atras; adb shell settings put system font_scale 1.0; adb shell cmd uimode night no; hoja h0.jpg a0.jpg a1.jpg a2.jpg a3.jpg; hoja h1.jpg a4.jpg a5.jpg a6.jpg; tel fallos
