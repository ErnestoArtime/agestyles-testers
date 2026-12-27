pega() { tel xy 540 1500; for l in "$@"; do adb shell "input text '$(echo "$l" | sed 's/ /%s/g; s/;/\;/g')'"; adb shell input keyevent 66; done; tel atras; sleep 1; }
pega "sku;titulo;descripcion;variante" "BRU-01;Brocha de maquillaje;Brocha suave;Unica" "BRU-02;;;"
tel foto a; tel ui | grep '^.F'; busc Validar; tel tap Validar; sleep 5; bb; tel foto b; tel ui | sed -n 5,40p
tel tap "Contenido del cat" || tel campo 0 ""; tel borra 12; tel atras; sleep 1;  tel ui | grep '^.F'; busc Validar; tel tap Validar; sleep 5; bb; tel foto c; tel ui | tail -15
hoja h.jpg a.jpg b.jpg c.jpg
