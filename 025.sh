. $T/h.sh
tel tap "Ir al pago"; sleep 5; tel foto p1; tel ui | grep -E '^\*'; tel baja 1; tel tap "fectivo"; sleep 1; tel foto p2; tel ui | grep -E '^\*' ; tel tap "Confirmar"; sleep 7; tel foto p3; tel ui | head -30
sq "select id,display_id,status from \"order\""
