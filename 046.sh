curl -s "http://127.0.0.1:8787/_lab?ms=4000"; tel cierra tienda; adb shell screenrecord --size 540x1200 --bit-rate 1500000 --time-limit 60 /sdcard/v.mp4 &
sleep 1; tel abre tienda; sleep 14; tel tap "Alimentos"; sleep 7; tel tap "Miel"; sleep 9; tel tap "Agregar al carrito"; sleep 8; wait; adb pull /sdcard/v.mp4 v.mp4
curl -s "http://127.0.0.1:8787/_lab?ms=0&fallo=503"; tel cierra tienda; tel abre tienda; sleep 6; tel foto e1; tel tap Cuenta; sleep 3; tel foto e2; tel cierra negocio; tel abre negocio; sleep 5; tel foto e3; tel tap Pedidos; sleep 3; tel foto e4; tel tap Inventario; sleep 3; tel foto e5
curl -s "http://127.0.0.1:8787/_lab?ms=0&fallo=0"
hoja h1.jpg e1.jpg e2.jpg e3.jpg e4.jpg e5.jpg
