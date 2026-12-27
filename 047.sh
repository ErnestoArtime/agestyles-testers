tel cierra tienda; tel abre tienda; sleep 3; tel tap "Abrir menú"; tel xy 380 1022; sleep 1; tel foto a1; tel ui | head -40; tel atras; tel tap "Abrir menú"; tel tap Tiendas; sleep 2; tel tap "Demo · Bodega"; sleep 3; tel tap "Información de la tienda"; sleep 1; tel foto a2; tel tap Favoritos; tel tap "Tiendas" 1; sleep 1; tel foto a3
adb shell settings put system font_scale 1.3; adb shell wm size 720x1280; adb shell wm density 320; tel cierra tienda; sleep 2; tel abre tienda; sleep 3; tel tap "Abrir menú"; sleep 1; tel foto b1; adb shell input swipe 200 900 200 500 400; sleep 1; tel foto b2
hoja h1.jpg a1.jpg a2.jpg a3.jpg b1.jpg b2.jpg
tel atras; tel tap Catálogo; tel sube 4; adb shell input swipe 360 900 360 200 400; adb shell input swipe 360 700 360 400 400;sleep 1; tel foto c1; entra.sh jugueteria; sleep 4; tel foto c2; tel tap Pedidos 0; sleep 2; tel tap "#1"; sleep 2; tel foto c3; tel atras; tel tap "Abrir menú"; tel foto c4
hoja h2.jpg c1.jpg c2.jpg c3.jpg c4.jpg
