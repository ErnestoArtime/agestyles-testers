hojas() { for k in 0 1 2 3; do a=""; for j in 1 2 3 4 5; do f=$(printf p%02d $((k*5+j))).jpg; [ -f $f ] && a="$a $f"; done; [ -n "$a" ] && hoja h$k.jpg $a; done; }
tel cierra negocio; adb shell pm clear com.eavlabs.agestyles.businesslab >/dev/null; tel abre negocio; tel foto p01; tel baja 1; tel foto p02; tel ui | grep -E "^\*"
tel tap "Crea"; sleep 3; tel foto p03; tel baja 1; tel foto p04; tel ui | grep -E "^\*|F"
adb shell cmd uimode night yes; adb shell settings put system font_scale 1.3; sleep 3
tel cierra negocio; tel abre negocio; tel campo 0 "admin@lab.example"; tel campo 1 "Laboratorio-2026"; tel tap Continuar; sleep 8; tel foto p05; tel baja 2; tel foto p06
tel tap "Abrir menú"; sleep 2; tel tap "Tiendas"; sleep 4; tel tap "Demo · Moda"; sleep 3; tel foto p07; tel tap "Suspender"; sleep 3; tel foto p08; tel atras; tel atras
adb shell settings put system font_scale 1.0; adb shell cmd uimode night no; hojas; tel fallos
