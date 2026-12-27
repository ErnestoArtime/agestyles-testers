tel campo 0 "Flores de Rosa"; tel atras; tel campo 1 "Flores naturales y arreglos para bodas"; tel atras; tel campo 2 "rosa@lab.example"; tel atras; tel tap "Guardar borrador"; sleep 4; tel foto a; tel ui | grep '^\*'; tail -2 $T/puerta.log
tel tap "Enviar"; sleep 5; tel foto b; tel ui | sed -n 3,20p; tail -2 $T/puerta.log | cut -c1-200
tel tap "Volver a Negocio"; sleep 2; tel foto c; tel campo 0 rosa@lab.example; tel campo 1 Laboratorio-2026; tel atras; tel tap Continuar; sleep 6; tel foto d; tel ui | sed -n 1,25p
q "select id,name,handle,status from seller order by created_at desc limit 2"
hoja h.jpg a.jpg b.jpg c.jpg d.jpg
