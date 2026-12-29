men(){ tel tap "Abrir menú"; sleep 1; tel tap "$1" 2>/dev/null | grep -q "NO ENC" && { tel tap "$2"; sleep 1; tel tap "$1" ; }; sleep 3; }
tel tap Cerrar; tel atras 
men Codificadores "Catálogo y Tienda"; tel foto c1
tel tap "Alimentos y bebidas: opciones"; sleep 1; tel foto c2; tel tap Borrar; sleep 2; tel foto c3; tel ui | tail -5
tel atras; tel tap Entendido; tel tap Tallas; sleep 1; tel foto c4; tel ui | grep '^\*' | tail -8; tel tap "tipos habituales" ; sleep 9; tel foto c5; tel ui | grep '^\*' | tail -12
tel tap "ver sus tallas"; sleep 2; tel foto c6; tel ui | cut -c1-90 | tail -30
tel atras; tel tap Marcas; sleep 1; tel foto c7; tel tap Familias; sleep 1; tel foto c8
