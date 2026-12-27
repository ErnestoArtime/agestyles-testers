adb shell dumpsys package com.eavlabs.agestyles.buyerlab | grep -i version | head -3
tel tap "Abrir menú"; sleep 2; tel ui; tel foto menu; tel atras
tel tap "Mochila escolar, 21"; sleep 4; tel ui; tel foto ficha; tel baja; tel foto ficha2
tel tap "Agregar al carrito" || tel tap "Añadir"; sleep 2; tel foto agregado; tel ui | head -40
hoja h.jpg menu.jpg ficha.jpg ficha2.jpg agregado.jpg
