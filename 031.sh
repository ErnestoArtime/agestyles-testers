tel ui | grep "F "; tel campo 1 "1"; tel atras; tel campo 2 "10"; tel atras; tel tap Guardar; sleep 4; tel baja 2; tel foto g0; $T/u.sh 60 | tail -12; tel tap "Aplicar"; sleep 2; tel foto g1; $T/u.sh 9; tel tap "Aplicar reglas"; sleep 6; tel sube 2; tel foto g2; $T/u.sh 8
hoja h.jpg g0.jpg g1.jpg g2.jpg; cd $T; node en.mjs
