S=$(cat /tmp/bel)
tel xy 912 868; sleep 2; tail -1 $T/puerta.log; ir Cupones 2; ir "Avisos"; tel ui | grep -A0 "en el móvil"
ir "Notificaciones"; tel tap "Sin leer. Pedido nuevo"; sleep 4; tel foto a; tel ui | sed -n 1,8p; ir "Notificaciones"; tel tap "Marcar todo"; sleep 2; tel foto b; tel ui | sed -n 1,8p
adm POST /admin/agestyles/plans '{"action":"save_plan","plan":{"id":"gratis","name":"Gratis","description":"Para empezar","price_usd":0,"modules":[],"limits":{"products":3,"images_per_product":3,"members":1},"active":true}}' | head -c 300
adm POST /admin/agestyles/plans '{"action":"save_plan","plan":{"id":"negocio","name":"Negocio","description":"Todo lo necesario","price_usd":10,"modules":["delivery","coupons","store_design","analytics"],"limits":{"products":50,"images_per_product":8,"members":3},"active":true}}' | head -c 300
adm POST /admin/agestyles/plans "{\"action\":\"assign\",\"seller_id\":\"$S\",\"plan_id\":\"gratis\"}" | head -c 200
adm POST /admin/agestyles/plans '{"action":"save_billing","usd_instructions":"Zelle: pagos@lab.example","cup_instructions":"Transfiere a la tarjeta 0000 y envia la referencia"}' | tail -c 200
hoja h.jpg a.jpg b.jpg
