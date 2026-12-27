. $T/f.sh
entra.sh moda-malecon; tel foto s0; tel ui | head -12
tel tap "Abrir menú"; sleep 2; tel foto s1; tel ui | head -60; adb shell input swipe 400 900 400 2100 300;adb shell input swipe 400 900 400 2100 300; adb shell input swipe 400 900 400 2100 300; sleep 1; tel foto s1b
tel tap "Administración"; sleep 1; tel foto s2; tel ui | sed -n 1,40p
tel tap "Pedidos del marketplace"; sleep 4; tel foto s3; tel ui | head -5
hoja h.jpg s0.jpg s1.jpg s1b.jpg s2.jpg
tel tap "Abrir menú"; sleep 2; tel foto s4; tel tap "Mi tienda"; sleep 1; tel foto s5; tel tap "Pedidos" ; sleep 4; tel foto s6; tel ui | head -8; tel atras; sleep 2; tel foto s7; tel ui | head -5
hoja h2.jpg s3.jpg s4.jpg s5.jpg s6.jpg
