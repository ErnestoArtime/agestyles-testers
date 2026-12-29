. $T/h.sh
tel tap "Cancelar pedido"; sleep 2; tel foto a0; tel ui | grep '^\*' | tail -6; tel tap "Cancelar pedido" 1; sleep 5; tel foto a1; sq "select status from \"order\""
prods; tel tap "Nuevo producto"; sleep 4; tel baja 1; pon "Camiseta deportiva" "Gorra%scuarta"
docker pause pg >/dev/null; adb shell input tap 540 2250; sleep 2; adb shell "svc wifi disable; svc data disable"; sleep 1; docker unpause pg >/dev/null; sleep 12
adb shell "svc wifi enable; svc data enable"; sleep 15; tel foto z1; adb shell input tap 540 2250; sleep 8; tel foto z2; tel ui | sed -n 5,9p; sq "select id,title,status from product where title like 'Gorra c%'"
