hojas() { for k in 0 1 2 3; do a=""; for j in 1 2 3 4 5; do f=$(printf p%02d $((k*5+j))).jpg; [ -f $f ] && a="$a $f"; done; [ -n "$a" ] && hoja h$k.jpg $a; done; }
enlace() { adb shell am start -a android.intent.action.VIEW -d "$1" com.eavlabs.agestyles.businesslab >/dev/null 2>&1; sleep 6; }
adb shell cmd uimode night yes; entra.sh moda-malecon; tel tap "Demo · Moda"; sleep 6
enlace "agestyles-business-lab://products?q=algod"; tel foto p01; tel tap "Cambiar varios a la vez"; sleep 2; tel tap "Blusa de algod"; sleep 1; tel foto p02; tel ui | grep -E "^\*" | tail -8
tel tap "Cambiar"  1; sleep 2; tel foto p03; tel ui | grep -E "^\*" | tail -12
tel tap "Precio"; sleep 2; tel foto p04; tel ui | grep -E "^\*|F" | tail -14
tel campo 0 "10"; adb shell input keyevent 4; sleep 1; tel foto p05; tel ui | tail -24; tel baja 1; tel foto p06
tel tap "Aplicar"; sleep 6; tel foto p07; tel ui | tail -16
tel cierra negocio; tel abre negocio; sleep 3; enlace "agestyles-business-lab://products?q=algod"; tel foto p08; tel tap "Blusa de algod"; sleep 5; tel tap "Editar producto"; sleep 3; tel baja 2; tel tap "Editar variante"; sleep 2; tel foto p09; tel ui | grep -E "^\*|F" | tail -14; tel tap "Cambiar talla"; sleep 2; tel foto p10; hojas; tel fallos
