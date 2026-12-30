ir() { adb shell am start -a android.intent.action.VIEW -d "agestyles-business-lab://$1" com.eavlabs.agestyles.businesslab >/dev/null 2>&1; sleep ${2:-4}; }
hojas() { for k in 0 1 2 3; do a=""; for j in 1 2 3 4 5; do f=$(printf p%02d $((k*5+j))).jpg; [ -f $f ] && a="$a $f"; done; [ -n "$a" ] && hoja h$k.jpg $a; done; }
tel fallos >/dev/null; ir products; tel baja 1; tel tap "Vestido de lino"; sleep 4; tel foto p01; tel baja 1; tel foto p02; tel baja 1; tel foto p03; tel baja 1; tel foto p04; tel ui | grep -E "^\*" | tail -14
tel sube 4; tel tap "Editar producto"; sleep 3; tel foto p05; tel baja 1; tel foto p06; tel baja 1; tel foto p07; tel ui | grep -E "^\*|F" | head -40; tel tap "Cancelar"; sleep 2; tel atras
ir products; tel tap "Cambiar varios a la vez"; sleep 2; tel foto p08; tel tap "Vestido de lino"; tel tap "Blusa de algod"; sleep 1; tel foto p09; tel ui | grep -E "^\*" | tail -12
tel tap "Cambiar precio"; sleep 2; tel foto p10; tel tap "Precio"; sleep 2; tel foto p11; tel atras
ir orders; tel tap "Pedido #4"; sleep 4; tel foto p12; tel baja 1; tel foto p13; tel baja 2; tel foto p14
ir size-guide; tel foto p15; hojas; tel fallos
