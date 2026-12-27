pon 0 "play"; tel tap Playa; sleep 1; n=$(tel ui | grep -c '^.F'); tel campo $((n-1)) 51234567; tel atras; tel foto a; tel tap Continuar; sleep 5; tel foto b; tel ui
tail -5 $T/puerta.log
hoja h.jpg a.jpg b.jpg
