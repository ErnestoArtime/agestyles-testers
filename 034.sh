. $T/f.sh
ir(){ adb shell am start -a android.intent.action.VIEW -d "'agestyles-buyer-lab://$1'" >/dev/null 2>&1; sleep 7; }
tel tap "Guardar Mochila"; sleep 1
S=$(q "select id from seller where handle='demo-jugueteria'"); ir "?filtro=tienda&tienda=$S&nombre=Jugueteria"; tel foto c1; tel ui | sed -n 1,20p; tel tap "Seguir"; sleep 3; tel foto c2; tel atras; sleep 2; tel foto c3
ir "product/prod_NOEXISTE"; tel foto c4; ir "account/orders/og_NOEXISTE"; tel foto c5; ir "cosa/rara"; tel foto c6
hoja h.jpg c1.jpg c2.jpg c3.jpg c4.jpg c5.jpg c6.jpg
