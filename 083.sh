ir "Importar catálogo"; tel xy 540 1500
for l in "sku;titulo;descripcion;variante" "ROSA-01;Ramo de rosas;Doce rosas rojas frescas;Unica"; do adb shell "input text '$(echo "$l" | sed 's/ /%s/g; s/;/\;/g')'"; adb shell input keyevent 66; done; tel atras; sleep 1
busc Validar; tel tap Validar; sleep 4; bb; tel tap "Importar filas"; sleep 5; bb; tel ui | tail -3
ir Productos; tel foto a; tel tap "Ramo de"; sleep 4; tel foto b; tel ui; bb; tel foto c; tel ui | tail -20
hoja h.jpg a.jpg b.jpg c.jpg
