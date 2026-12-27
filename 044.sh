adb shell cmd uimode night no; tel cierra negocio; adb shell settings put system font_scale 1.3; adb shell wm size 720x1280; adb shell wm density 320; sleep 3; tel abre negocio; sleep 5; tel foto a1; tel tap Productos 2; sleep 2; tel foto a2; tel tap Inventario 0; sleep 2; tel foto a3; tel tap Pedidos 0; sleep 2; tel foto a4; tel tap Más; sleep 1; tel foto a5
hoja h1.jpg a1.jpg a2.jpg a3.jpg a4.jpg a5.jpg
tel tap "Abrir menú"; sleep 1; tel foto b1; adb shell input swipe 300 700 300 200 300; sleep 1; tel foto b2; tel tap "Pedidos"; sleep 1; tel tap "Nuevo pedido"; sleep 2; tel foto b3; adb shell input swipe 300 900 300 300 300; tel foto b4
hoja h2.jpg b1.jpg b2.jpg b3.jpg b4.jpg
