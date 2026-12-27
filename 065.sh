tel tap "Crear invitaci"; sleep 1; tel foto a; tel ui | sed -n 5,9p
tel campo 0 "nueva@lab.example"; tel atras; tel tap "Solo lectura"; tel tap "Crear invitaci"; tel foto b; sleep 3; tel ui | sed -n 5,20p; tail -3 $T/puerta.log
tel tap Invitar; tel campo 0 "nueva@lab.example"; tel atras; tel tap "Crear invitaci"; sleep 3; tel foto c; tail -2 $T/puerta.log
q "select * from member_invite"; q "select template,status,left(data::text,300) from notification order by created_at desc limit 3"
hoja h.jpg a.jpg b.jpg c.jpg
