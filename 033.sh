app() { adb shell dumpsys activity activities | grep -m1 topResumedActivity | grep -oE 'agestyles\.[a-z]+|launcher'; }
tel cierra tienda; tel abre negocio; sleep 3; tel ui | sed -n 2p; tel tap Pedidos; sleep 3; tel tap "Nuevo pedido manual"; sleep 3; tel ui | sed -n 2p; tel atras; app; tel ui | sed -n 2p
tel abre negocio; sleep 2; tel ui | sed -n 2p; tel tap Más; sleep 1; tel tap "Configurar tienda"; tel tap "Perfil de la tienda"; sleep 3; tel ui | sed -n 2p; tel atras; echo "tras atras: $(app)"; tel ui | sed -n 2p
tel tap Inventario; sleep 4; tel foto 1; tel ui | grep "^\*" | sed -n 3,14p
tel tap "Registrar alta de una unidad"; sleep 3; tel foto 2; python3 $T/hoja.py hoja.jpg 1.jpg 2.jpg
curl -s http://127.0.0.1:8787/_lab?ms=4000; tel tap Productos; sleep 2; tel foto 3; curl -s http://127.0.0.1:8787/_lab
