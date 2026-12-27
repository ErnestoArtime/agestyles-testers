v() { echo "== $1"; tel ui | grep -v "^  *[0-9]* \[" | head -${2:-30}; tel foto "$1"; }
tel tap Productos; sleep 2; tel tap "Vestido de lino, Publicado"; sleep 6; v p1 45; tel baja 2; v p2 25; tel atras; sleep 1
tel tap Más; tel tap Comisiones; sleep 5; v com; tel atras; sleep 1
tel tap Análisis; sleep 6; v ana 40; tel atras; sleep 1
tel tap "Configurar tienda, Perfil"; sleep 1; v conf 40
tel tap "Moneda y tasa"; sleep 4; v mon; tel atras; tel tap Cupones; sleep 4; v cup; tel atras
hoja h1.jpg p1.jpg p2.jpg com.jpg ana.jpg; hoja h2.jpg conf.jpg mon.jpg cup.jpg
