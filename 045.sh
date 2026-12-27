. $T/f.sh
tel tap "Photo taken"; sleep 7; tel foto p3; tel ui | sed -n 3,8p
c 0 "Rebajas Lab"; tel tap "Aplicar"; sleep 2; tel tap "Destacar Aceite"; tel foto p4; u | head -24; tel tap "Guardar portada"; sleep 4; tel foto p5; u | head -12
grep "agestyles/home\|upload" $T/puerta.log | tail -4
hoja h.jpg ../044/p1.jpg p3.jpg p4.jpg p5.jpg
sec "Tiendas del marketplace" ti >/dev/null; tel tap "Demo · Belleza"; sleep 4; tel foto t1; tel ui; tel baja 2; tel foto t2; tel ui | tail -25
