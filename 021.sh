ir() { adb shell am start -a android.intent.action.VIEW -d "agestyles-business-lab://$1" com.eavlabs.agestyles.businesslab >/dev/null 2>&1; sleep ${2:-4}; }
u() { tel ui | grep -vE "Abrir menú" | cut -c1-170; }
docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -c "\d seller" | cut -c1-60
docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "update seller set metadata=jsonb_set(metadata,'{agestyles_info,fulfillment}','{\"pickup\":true,\"delivery\":false,\"delivery_note\":null}') where name like 'Dulces%'"
tel cierra tienda; tel abre tienda; tel tap Carrito; sleep 4; tel tap "Ir a pagar"; sleep 5
tel campo 0 "ana@lab.example"; tel campo 1 Ana; tel campo 2 Perez; tel campo 3 51234567; tel atras; sleep 1; tel tap Continuar; sleep 6; tel foto a1; u | tail -25
tel tap Continuar; sleep 6; tel foto a2; u | tail -30
tel tap "Confirmar" || tel tap "Realizar" || tel tap "Finalizar" 1; sleep 9; tel foto a3; u; tel baja; tel foto a4; u | tail -25
hoja h1.jpg a1.jpg a2.jpg a3.jpg a4.jpg
