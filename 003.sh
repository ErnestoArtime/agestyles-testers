tel tap Cerrar; sleep 1; tel tap Productos; sleep 5; tel foto a; tel tap "Vestido de lino"; sleep 4; tel foto b; tel atras; sleep 1; tel tap Inventario; sleep 5; tel foto c; tel tap "Registrar baja de una unidad"; sleep 5; tel foto d; tel tap Deshacer; sleep 5; tel foto e
hoja h1.jpg a.jpg b.jpg c.jpg d.jpg e.jpg
tel tap "Abrir menú"; sleep 2; tel foto f; tel tap "Página pública"; sleep 1; tel foto g; tel tap Secciones; sleep 5; tel tap "Añadir sección"; sleep 2; tel campo 0 "Ofertas"; adb shell input keyevent 4; sleep 1; tel baja 3; tel tap Aplicar; sleep 2; tel foto i; tel tap "Abrir menú"; sleep 2; tel tap "Pedidos"; sleep 2; tel foto j; tel ui | grep "^\*"
hoja h2.jpg f.jpg g.jpg i.jpg j.jpg; tel fallos
