. $T/h.sh
prods; tel tap "Nuevo producto"; sleep 4; tel baja 1; pon "Camiseta deportiva" "Gorra%striple"
docker pause pg >/dev/null; adb shell input tap 540 2250; sleep 2; adb shell "svc wifi disable; svc data disable"; sleep 1; docker unpause pg >/dev/null; sleep 12; tel foto z1; tel ui | sed -n 5,9p
sq "select id,title,status from product where title like 'Gorra t%'"
adb shell "svc wifi enable; svc data enable"; sleep 12; tel tap "Publicar ficha"; sleep 8; tel foto z2; tel ui | sed -n 5,9p; sq "select id,title,status from product where title like 'Gorra t%'"
tel cierra negocio; tel abre negocio; tel tap Pedidos 1; sleep 4; tel tap "Ver Pedido #1"; sleep 4; tel foto z3; tel baja 2; tel foto z4; tel ui | grep '^\*'
