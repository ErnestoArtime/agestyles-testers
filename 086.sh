tel tap Cancelar; sleep 1; tel cierra negocio; tel abre negocio; tel foto z; tel tap "Abrir menú"; tel foto a; tel ui | grep '^\*' | sed -n 1,8p; tel atras; sleep 1; tel tap "Abrir menú"; tel foto b; tel ui | grep '^\*' | sed -n 4,6p
tel campo 0 ramo; adb shell input keyevent 66; sleep 4; tel foto c; tel atras; sleep 1; tel foto c2
ir "Importar catálogo"; tel xy 540 1500; for l in "sku;titulo" "TUL-01;Tulipanes"; do adb shell "input text '$(echo "$l" | sed 's/;/\;/g')'"; adb shell input keyevent 66; done; tel atras; sleep 1; busc Validar; tel tap Validar; sleep 4; bb; tel tap "Importar filas"; sleep 5; tel tap "Importar filas"; sleep 5; bb; tel foto d; tel ui | tail -3; q "select title,status,created_at from product where title='Tulipanes'"
tel tap "Abrir menú"; tel tap "Comprar en"; sleep 6; tel foto e; tel tap "Mi negocio" || tel tap "Abrir menú"; sleep 3; tel foto f
hoja h.jpg a.jpg b.jpg c.jpg d.jpg e.jpg f.jpg
