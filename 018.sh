tel tap "Activar mantenimiento" 1 || tel tap "Activar mantenimiento"; sleep 4; tel foto m3; $T/u.sh 8
tel abre tienda; sleep 4; tel foto m4; $T/u.sh 20; tel cierra tienda; tel abre tienda; sleep 3; tel foto m5; $T/u.sh 12
curl -s -o /dev/null -w "carrito %{http_code}\n" -XPOST -H "x-publishable-api-key: pk_1ab0000000000000000000000000000000000000000000000000000000000001" -H 'content-type: application/json' -d '{}' http://127.0.0.1:8787/store/carts
tel abre negocio; sleep 2; tel ui | grep -i "abrir\|cerrada" ; tel tap "Abrir la Tienda" || tel tap "Volver a abrir" || tel tap "Desactivar"; sleep 3; tel foto m6; $T/u.sh 10
hoja h.jpg m3.jpg m4.jpg m5.jpg m6.jpg
