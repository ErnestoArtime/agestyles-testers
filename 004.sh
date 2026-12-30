ir() { adb shell am start -a android.intent.action.VIEW -d "agestyles-business-lab://$1" com.eavlabs.agestyles.businesslab >/dev/null 2>&1; sleep ${2:-4}; }
hojas() { for k in 0 1 2 3; do a=""; for j in 1 2 3 4 5; do f=$(printf p%02d $((k*5+j))).jpg; [ -f $f ] && a="$a $f"; done; [ -n "$a" ] && hoja h$k.jpg $a; done; }
tel fallos >/dev/null; ir admin/tiendas; tel baja 1; tel tap "Demo · Bodega"; sleep 4; tel foto p01; tel ui | grep -E "^\*"; tel baja 1; tel foto p02
tel tap "Gestionar esta tienda"; sleep 3; tel foto p03; tel ui | grep -E "^\*" | tail -6
tel tap "Gestionar"; sleep 9; tel foto p04; tel ui | head -14
ir products; tel foto p05; tel tap "Abrir menú"; sleep 2; tel foto p06; tel atras
ir admin/productos; tel tap "Mochila escolar"; sleep 4; tel foto p07; tel baja 1; tel foto p08; tel ui | grep -E "^\*" | tail -8
ir admin/usuarios; tel tap "Ana Demo Belleza"; sleep 4; tel foto p09; tel baja 1; tel foto p10
ir admin/pedidos; tel tap "Pedido #1"; sleep 4; tel foto p11; tel baja 2; tel foto p12; tel baja 2; tel foto p13
ir admin/codificadores; tel tap "Colores"; sleep 2; tel foto p14; tel tap "Abrir menú"; sleep 2; tel foto p15; hojas; tel fallos
