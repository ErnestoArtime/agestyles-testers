tel tap "Análisis"; sleep 5; tel foto a1; tel ui | sed -n 3,12p; tel tap "Abrir menú"; sleep 2; tel tap "Tienda Demo"; sleep 3; tel ui | head -30; tel foto a2; tel tap "Calzado Yanet"; sleep 1; tel foto a3; sleep 5; tel foto a4; tel ui | head -40
grep "analytics" $T/puerta.log | tail -4
hoja a.jpg a1.jpg a2.jpg a3.jpg a4.jpg
