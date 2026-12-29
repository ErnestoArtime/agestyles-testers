u() { tel ui | grep -vE "Abrir menú" | cut -c1-140; }
tel tap "Nuevo pedido manual"; sleep 5; tel foto a1; u | head -40
tel campo 0 "caf"; tel atras; sleep 2; u | sed -n 5,30p; tel tap "Café"; sleep 2; tel foto a2; u | head -30
tel tap "Abrir menú"; sleep 2; tel tap "Demo · Bodega"; sleep 3; tel foto a3; u | head -12
tel tap "Demo · Moda"; sleep 6; tel foto a4; u | head -8; tel atras; sleep 3; tel foto a5; u | head -30
hoja h1.jpg a1.jpg a2.jpg a3.jpg a4.jpg a5.jpg; tel fallos
