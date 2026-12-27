. $T/f.sh
limpia(){ tel xy $1 $2; adb shell input keyevent 123; tel borra ${3:-25}; tel atras; }; declare -f limpia >> $T/f.sh
tel tap Cerrar 1; tel tap "Nueva familia"; sleep 1; limpia 540 1400; tel tap "Categoría: Elegir"; sleep 1; tel tap "Electrodomésticos"; sleep 1; c 0 "Equipos Lab"; c 1 "Capacidad"
tel tap "Una opción"; sleep 1; tel foto g0; tel tap "Crear y publicar"; sleep 1; u | sed -n 4p;  c 2 "1 L, 2 L"; tel tap "Filtro";  tel tap "Obligatoria"; tel foto g1; tel tap "Crear y publicar"; sleep 5; tel foto g2; u
grep "catalog-fam" $T/puerta.log | tail -4
tel tap "Equipos Lab"; sleep 3; tel foto g3; u; tel tap "Editar caracter"; sleep 1; tel baja; tel tap "Añadir característica"; sleep 1; tel baja; u | grep "F "; tel foto g4
hoja h.jpg g1.jpg g2.jpg g3.jpg g4.jpg
