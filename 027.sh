tel campo 0 playa; sleep 1; tel tap Playa; sleep 1; tel ui | grep '^.F'; k=$(tel ui | grep '^.F' | grep -n tel | cut -d: -f1); n=$(tel ui | grep -c '^.F'); tel campo $((n-1)) 51234567; tel atras; tel foto a; tel tap Continuar; sleep 5; tel foto b; tel ui
tail -5 $T/puerta.log
hoja h.jpg a.jpg b.jpg
