. $T/h.sh
prods; tel tap "Nuevo producto"; sleep 4; tel baja 1; pon "Camiseta deportiva" "Gorra%sdoble"; tel ui | grep 'F '; tel foto z0
read x y <<<$(tel ui | grep '^\* Publicar ficha' | sed -E 's/.*\[([0-9]+),([0-9]+) .*/\1 \2/')
adb shell "input tap 540 2250; sleep 0.25; svc wifi disable; svc data disable"; sleep 12; tel foto z1; tel ui | sed -n 1,12p
adb shell "svc wifi enable; svc data enable"; sleep 10; sq "select id,title,status from product where title like 'Gorra%'"
tel tap "Publicar ficha"; sleep 8; tel foto z2; tel ui | sed -n 1,12p; sq "select id,title,status from product where title like 'Gorra%'"
tel cierra negocio; tel abre negocio; tel tap Pedidos 1; sleep 4; tel foto z3; tel ui | grep '^\*'
