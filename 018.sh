. $T/f.sh
tel sube; tel tap Cerrar 1; tel tap "Nueva familia"; sleep 1; u | grep "F \|Elegir"
tel tap "Categoría: Elegir"; sleep 1; tel campo 0 "electrodom"; tel atras; sleep 1; tel tap "Electrodom" 1; sleep 1; u | head -8
tel tap "Una opción"; sleep 1; u | grep "F "
c 0 " x"; c 1 "Capacidad"; tel tap "Crear y publicar"; sleep 1; u | sed -n 4p; c 2 "1 L, 2 L"; tel tap "Filtro"; tel xy 137 2000; tel foto g1; tel tap "Crear y publicar"; sleep 5; tel foto g2; u
grep "catalog-fam" $T/puerta.log | tail -4
