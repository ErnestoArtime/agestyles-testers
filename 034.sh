grep fulfillments $T/puerta.log | tail -5; grep -n -iE "error|fail" $T/api.log | tail -20; tail -40 $T/api.log | cut -c1-300
tel tap "Marcar como despachado"; sleep 6; grep fulfillments $T/puerta.log | tail -2; tel ui | tail -8
