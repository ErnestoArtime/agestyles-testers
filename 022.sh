adb shell cmd uimode night no; tel cierra tienda; adb shell settings put system font_scale 1.3; adb shell wm size 720x1280; adb shell wm density 320; sleep 3; tel abre tienda; sleep 4; tel foto a1; adb shell input swipe 360 900 360 300 400; sleep 1; tel foto a2; tel ui | grep Agregar
tel tap "Lápices"; sleep 2; tel foto a3; tel tap "Agregar al carrito"; sleep 3; tel foto a4; tel tap Carrito; sleep 2; tel foto a5; tel ui
hoja h1.jpg a1.jpg a2.jpg a3.jpg a4.jpg a5.jpg
tel tap "Ir a pagar"; sleep 4; tel foto b1;  tel atras; tel tap Favoritos; sleep 1; tel foto b2; tel tap Cuenta; sleep 1; tel foto b3; tel tap "Abrir menú"; tel foto b4; tel atras
hoja h2.jpg b1.jpg b2.jpg b3.jpg b4.jpg
