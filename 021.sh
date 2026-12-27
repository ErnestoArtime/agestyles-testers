. $T/f.sh
tel tap "Dar administración"; sleep 1; tel foto a0; u; tel tap Cancelar; sleep 1; tel tap Cerrar 1; sleep 1
tel tap "Ver permisos de Marta"; sleep 2; tel tap "Dar administración"; sleep 1; tel foto a1; u | grep -v Cerrar; tel tap "Dar administración"; sleep 5; tel foto a2; u
q "select email from \"user\""
hoja h.jpg a0.jpg a1.jpg a2.jpg
