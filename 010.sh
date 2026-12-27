app() { adb shell dumpsys activity activities | grep -m1 topResumedActivity | grep -oE 'agestyles\.[a-z]+|launcher'; }
adb logcat -c; entra.sh moda-malecon; tel ui | sed -n 2p; tel tap Pedidos; sleep 4; tel foto 1; tel tap "Nuevo pedido manual"; sleep 4; tel atras; echo "ATRAS: $(app) · $(tel ui | sed -n 2p)"
tel tap "Nuevo pedido manual"; sleep 4; tel foto 2; tel tap "Añadir Blusa"; sleep 1; tel foto 3; for i in 1 2 3 4 5; do tel ui | grep -q "Confirmar pedido cobrado" && break; tel baja; done; tel tap "Confirmar pedido cobrado"; sleep 1; tel foto 4; tel tap "Sí, registrar"; sleep 5; tel foto 5; tel ui | grep -i "venta registrada"
hoja a.jpg 1.jpg 2.jpg 3.jpg 4.jpg
tel atras; tel tap Inventario; sleep 5; tel foto 6; tel tap Productos; sleep 5; tel tap "Prenda importada" || { tel baja 2; tel tap "Prenda importada"; }; sleep 4; tel foto 7; tel tap "Editar producto"; sleep 4; for i in 1 2; do tel baja; done; tel foto 8; hoja b.jpg 6.jpg 7.jpg 8.jpg; tel fallos
