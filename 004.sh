pwd; ls .. | head
cat >> $T/f.sh <<'E'
sec(){ tel tap "Secciones de Administración"; sleep 1; tel tap "$1" ${3:-0} || { tel baja; tel tap "$1"; }; sleep 4; tel foto $2; echo "== $1"; tel ui | grep -vE "Abrir menú|^  Administración de Age|Notificaciones \[|^\* .*Secciones de"; }
E
. $T/f.sh
sec "Portada de la Tienda" portada
sec "Codificadores" codif
sec "Solicitudes de categoría" solic
sec "Entregas" entregas
sec "Moneda" moneda
sec "Direcciones web" dir
sec "Mantenimiento" mant
hoja s1.jpg portada.jpg codif.jpg solic.jpg entregas.jpg
hoja s2.jpg moneda.jpg dir.jpg mant.jpg
A=../003; hoja h1.jpg $A/menu.jpg $A/secs.jpg $A/avisos.jpg $A/pedidos.jpg; hoja h2.jpg $A/revision.jpg $A/tiendas.jpg $A/usuarios.jpg $A/planes.jpg
tel fallos
