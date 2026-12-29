ir() { adb shell am start -a android.intent.action.VIEW -d "agestyles-business-lab://$1" com.eavlabs.agestyles.businesslab >/dev/null 2>&1; sleep ${2:-4}; }
sleep 5; adb shell pm clear com.eavlabs.agestyles.businesslab >/dev/null; tel abre negocio; tel campo 0 "admin@lab.example"; tel campo 1 "Laboratorio-2026"; tel tap Continuar; sleep 9
i=0; for p in resumen tiendas usuarios pedidos codificadores portada entregas moneda mantenimiento revision categorias catalogos opiniones planes subdominios avisos; do i=$((i+1)); ir admin/$p; tel foto $(printf p%02d $i); done
ir settings; tel foto p17; tel tap "Abrir menú"; sleep 2; tel foto p18
for k in 0 1 2; do a=""; for j in 1 2 3 4 5 6; do a="$a $(printf p%02d $((k*6+j))).jpg"; done; hoja h$k.jpg $a; done; tel fallos
