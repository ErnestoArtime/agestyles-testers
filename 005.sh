. $T/f.sh
sec Codificadores c0 >/dev/null
sleep 40   # cruzar tiempo no hace falta, solo carga
u(){ tel ui | grep -vE "Abrir menú|^  Administración de Age|Notificaciones \[|^\* .*Secciones de"; }
echo "-- vacio"; tel tap "Nueva categoría"; sleep 1; u; tel tap "Crear categoría"; sleep 1; tel foto vacio; u | grep -i "escribe"
echo "-- crear"; tel campo 0 "Zapatos Lab"; tel foto teclado; u; tel atras; tel tap "Crear categoría"; sleep 4; tel foto creada; u
tel fallos
hoja h.jpg vacio.jpg teclado.jpg creada.jpg
