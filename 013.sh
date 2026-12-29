ir() { adb shell am start -a android.intent.action.VIEW -d "agestyles-business-lab://$1" com.eavlabs.agestyles.businesslab >/dev/null 2>&1; sleep ${2:-4}; }
u() { tel ui | grep -vE "Abrir menú" | cut -c1-140; }
q() { docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
ir store-info; tel tap "Envío a domicilio" 1 ; tel tap "Recogida en tienda" 1; sleep 1; tel foto a1; tel tap Guardar; sleep 5; tel foto a2
q "select metadata->'agestyles_info'->'fulfillment' from seller where name like 'Dulces%'"
ir store-delivery; tel foto a3; ir store-setup; tel foto a4; u | grep -A3 "Entrega y"
tel abre tienda; tel cierra tienda; tel abre tienda; sleep 3; tel tap Panetela; sleep 3; tel tap "Dulces de Yanet"; sleep 5; tel foto a5; u | grep -A2 "Información de la"
tel atras; sleep 1; tel atras; sleep 1; tel tap Panetela; sleep 3; tel tap "Agregar al carrito"; sleep 4; tel foto a6; tel tap Carrito; sleep 3; tel foto a7; u | tail -20
hoja h1.jpg a1.jpg a2.jpg a3.jpg a4.jpg; hoja h2.jpg a5.jpg a6.jpg a7.jpg
q "\d seller_member"; q "select * from seller_member limit 3"; q "select id,email from member"
