tel tap "Abrir menú"; sleep 1; tel ui; tel foto menu; tel atras; tel ui | head -4
sec(){ tel tap "Secciones de Administración"; sleep 1; tel tap "$1" ${3:-0}; sleep 4; tel foto $2; echo "== $1"; tel ui; }
tel tap "Secciones de Administración"; sleep 1; tel foto secs; tel ui; tel atras; tel ui | sed -n 1,4p
sec "Avisos de Administración" avisos
sec "Pedidos del marketplace" pedidos
sec "Productos en revisión" revision
sec "Tiendas del marketplace" tiendas
sec "Usuarios" usuarios
sec "Planes" planes
tel fallos
