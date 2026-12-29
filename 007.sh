irA(){ tel tap "Abrir menú" ; sleep 1; tel tap "$1" ${2:-0} || { tel baja; tel tap "$1"; }; sleep 3; }
irA Usuarios; tel foto u1; tel tap "Ver permisos de ana"; sleep 2; tel foto u2; tel ui | cut -c1-120
tel atras; sleep 1; tel tap Filtrar; tel foto u3; tel tap "Ver permisos de Pedro" ; sleep 2; tel foto u4; tel ui | tail -25
tel atras
tel tap "Abrir menú"; tel baja; tel tap "Planes y avisos"; sleep 1; tel foto m2; tel tap Planes 1 || tel tap Planes; sleep 4; tel foto l1; tel ui | cut -c1-120
tel tap "Planes (" ; sleep 1; tel foto l2; tel ui | tail -30; tel tap "Nuevo plan"; sleep 1; tel foto l3; tel ui | head -40
