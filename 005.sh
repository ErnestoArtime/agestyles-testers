ir() { adb shell am start -a android.intent.action.VIEW -d "agestyles-business-lab://$1" com.eavlabs.agestyles.businesslab >/dev/null 2>&1; sleep ${2:-4}; }
hojas() { for k in 0 1 2 3; do a=""; for j in 1 2 3 4 5; do f=$(printf p%02d $((k*5+j))).jpg; [ -f $f ] && a="$a $f"; done; [ -n "$a" ] && hoja h$k.jpg $a; done; }
tel cierra negocio; tel abre negocio; sleep 3; tel fallos >/dev/null
adb shell am start -a android.intent.action.VIEW -d "agestyles-business-lab://products?q=vestido" com.eavlabs.agestyles.businesslab >/dev/null 2>&1; sleep 6; tel foto p01
tel tap "Vestido de lino,"; sleep 5; tel foto p02; tel baja 1; tel foto p03; tel baja 1; tel foto p04; tel ui | grep -E "^\*" | tail -14
tel sube 4; tel tap "Editar producto"; sleep 3; tel foto p05; tel baja 1; tel foto p06; tel ui | grep -E "^\*|F" | head -40; tel baja 1; tel foto p07
tel tap "Cambiar talla"; sleep 2; tel foto p08; tel atras; tel tap "Cancelar"; sleep 2; tel tap "Cerrar"; sleep 1
tel tap "Cambiar varios a la vez"; sleep 2; tel tap "Vestido de lino,"; sleep 1; tel foto p09; tel tap "Cambiar" 1; sleep 2; tel foto p10; tel ui | grep -E "^\*" | tail -12
tel tap "Precio"; sleep 2; tel foto p11; tel ui | grep -E "^\*|F" | tail -14
ir store-size-guides; tel foto p12; ir store-coupons; tel foto p13; ir catalog-import; tel foto p14; ir cup-prices; tel foto p15; hojas; tel fallos
