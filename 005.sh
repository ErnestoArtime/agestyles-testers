u() { tel ui | grep -vE "Abrir menú|Notificaciones" | cut -c1-150; }
tel tap "Categoría: Elegir"; sleep 1
tel tap "Añadir la foto de portada"; sleep 4; tel tap "Photo taken"; sleep 2; u | head -12; tel tap "Listo" || tel tap "Done" || tel tap "Add"; sleep 8; tel foto a1; u | head -12
tel campo 0 "Panetela de chocolate"; tel atras; sleep 1; tel baja 1; tel tap "Categoría: Elegir"; sleep 2; tel foto a2; u | tail -25
