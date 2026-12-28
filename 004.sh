tel tap "Seguir editando"; sleep 1; tel tap Guardar; sleep 5; tel foto a; tel tap Volver; sleep 3; tel ui | sed -n 1,6p
tel tap "Abrir menú"; sleep 2; tel tap "Página pública"; sleep 1; tel tap Diseño; sleep 5; tel baja 1; tel foto b; tel tap Granate; sleep 1; tel foto c; adb shell input keyevent 4; sleep 2; tel foto d; tel tap "Salir sin guardar"; sleep 3
printf 'sku;titulo;descripcion;variante\nGORRA-1;Gorra azul;De algodón;Única\n' > /tmp/cat.csv; adb push /tmp/cat.csv /sdcard/Download/catalogo.csv >/dev/null
tel tap "Abrir menú"; sleep 2; tel tap Catálogo; sleep 1; tel tap "Importar catálogo"; sleep 4; tel ui | grep "^\*"; tel tap "Elegir archivo"; sleep 5; tel foto e; tel ui | head -30
hoja h.jpg a.jpg b.jpg c.jpg d.jpg e.jpg; tel fallos
