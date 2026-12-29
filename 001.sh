u() { tel ui | cut -c1-150; }
adb shell pm clear com.eavlabs.agestyles.businesslab >/dev/null; tel abre negocio; tel foto a1; date +%T
tel tap "Crear mi tienda"; sleep 3; tel foto a2; u
tel tap "Crear cuenta"; sleep 1
tel campo 0 Yanet; tel campo 1 Lopez; tel campo 2 "yanet@lab.example"; tel campo 3 "Yanet-2026x"; tel atras; tel foto a3
tel tap "Crear cuenta y continuar"; sleep 6; date +%T; tel foto a4; u
tel campo 0 "Dulces de Yanet"; tel campo 1 "Dulces y panes hechos en casa"; tel atras; sleep 1; tel foto a5; u
tel campo 2 "yanet@lab.example"; tel atras; tel tap "Guardar borrador"; sleep 4; tel foto a6
tel tap "Enviar a revisi"; sleep 6; tel foto a7; u; date +%T
tel tap "Volver a Negocio"; sleep 2; tel foto a8
tel campo 0 "yanet@lab.example"; tel campo 1 "Yanet-2026x"; tel tap Continuar; sleep 9; tel foto a9; u; date +%T
docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "select id,name,handle,status from seller"
hoja h1.jpg a1.jpg a2.jpg a3.jpg a4.jpg a5.jpg; hoja h2.jpg a6.jpg a7.jpg a8.jpg a9.jpg; tel fallos
