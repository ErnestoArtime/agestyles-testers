. $T/h.sh
cat >> $T/h.sh <<'H'
pfoto(){ sleep 4; tel tap "Photo taken" $1; sleep 3; tel tap CROP; sleep 6; }
H
. $T/h.sh; pfoto 2
c 0 "Camiseta roja prueba"; tel tap "Elegir categor"; sleep 2; tel foto c3; tel baja 1; tel foto c4; tel ui
