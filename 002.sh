tel tap "Equipo y cuenta"; sleep 2; tel ui | grep -i prefer; tel tap "Preferencias de avisos" ; sleep 5; tel baja 4; tel foto a1; tel ui | tail -30
tel tap "Queda 1"; sleep 3; tel foto a2; tel ui | grep -iE "avisamos|queda"; tel tap "Solo al agotarse"; sleep 2
docker ps; ps aux | grep -i medusa | head -4 | cut -c1-200; ls $T | head -40
