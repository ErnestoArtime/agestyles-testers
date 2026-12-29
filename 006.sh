u() { tel ui | grep -vE "Abrir menú|Notificaciones" | cut -c1-150; }
tel tap "Alimentos y bebidas"; sleep 2; tel sube 2
tel tap "Añadir la foto de portada"; sleep 4; tel tap "Photo taken"; sleep 2; tel tap CROP; sleep 9; tel foto a1; tel sube 2
tel baja 1; u | head -14
tel campo 0 "Panetela de chocolate"; tel atras; sleep 1; tel foto a2; u
tel baja 1; tel foto a3; u | tail -22
