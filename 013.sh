. $T/h.sh
tel campo 2 "12,5"; teclado; tel ui | grep F; tel campo 3 "5"; teclado; tel foto g1; tel tap "Guardar cambios"; sleep 7; tel foto g2; tel ui
tel baja 1; tel foto g3; tel ui
sq "select id,title,status from product order by created_at desc limit 2"
