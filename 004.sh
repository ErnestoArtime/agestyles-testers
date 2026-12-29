u() { tel ui | grep -vE "Abrir menú|Notificaciones" | cut -c1-150; }
tel sube 3; tel tap "Añadir la foto de portada"; sleep 4; tel foto a1; u | head -30
tel xy 180 1000; sleep 3; tel foto a2; u | head -20
tel tap "Listo" || tel tap "Añadir" || tel tap "Done"; tel tap "Add"; sleep 5; tel foto a3; u | head -14
tel campo 0 "Panetela de chocolate"; tel atras; sleep 1; tel tap "Categoría: Elegir"; sleep 3; tel foto a4; u | head -40
hoja h1.jpg a1.jpg a2.jpg a3.jpg a4.jpg
