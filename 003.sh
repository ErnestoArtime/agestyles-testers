ir() { adb shell am start -a android.intent.action.VIEW -d "agestyles-business-lab://$1" com.eavlabs.agestyles.businesslab >/dev/null 2>&1; sleep ${2:-4}; }
adb shell cmd uimode night no; tel fallos >/dev/null
adb shell pm clear com.eavlabs.agestyles.businesslab >/dev/null; tel abre negocio; tel campo 0 "admin@lab.example"; tel campo 1 "Laboratorio-2026"; tel tap Continuar; sleep 8
i=0; for p in admin/resumen admin/tiendas admin/usuarios admin/pedidos admin/productos admin/codificadores admin/planes admin/registro admin/aviso-tiendas admin/entregas; do i=$((i+1)); ir "$p"; tel foto $(printf p%02d $i); done
ir admin/pedidos; tel tap "#"; sleep 4; tel foto p11; tel baja 2; tel foto p12
ir admin/tiendas; tel tap "Demo · Bodega"; sleep 4; tel foto p13; tel baja 1; tel foto p14; tel ui | grep -E "^\*" | head -40
tel tap "Gestionar esta tienda"; sleep 3; tel foto p15; tel ui | grep -E "^\*" | head -12
tel tap "Gestionar" ; sleep 8; tel foto p16; tel ui | head -20
ir products; tel foto p17; ir admin/productos; tel tap "Café"; sleep 4; tel foto p18; tel baja 2; tel foto p19; ir admin/resumen; tel baja 1; tel foto p20
for k in 0 1 2 3; do a=""; for j in 1 2 3 4 5; do a="$a $(printf p%02d $((k*5+j))).jpg"; done; hoja h$k.jpg $a; done; tel fallos
