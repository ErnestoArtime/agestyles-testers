u() { tel ui | grep -vE "Abrir menú|Notificaciones|Administración de" | cut -c1-120; }
tel xy 768 600; sleep 1; tel tap "Añadir los tipos habituales"; sleep 4; u | grep "cambiar el nombre" 
tel tap "Talla de shorts: cambiar"; sleep 3; tel foto b1; u | tail -14
tel atras; sleep 1; tel tap "Talla de shorts: ver"; sleep 3; tel foto b2; u | tail -30 | head -24
