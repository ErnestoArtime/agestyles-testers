. $T/f.sh
tel sube 3; tel tap "Aumentar cantidad"; tel tap "Aumentar cantidad"; tel ui | grep -A1 "Aumentar\|Reducir"; tel tap "Quedan 2"; tel xy 860 1343; adb shell input keyevent 123; tel borra 3; nt; tel baja 2; tel foto a; tel ui | tail -5; tel tap "Confirmar pedido cobrado"; sleep 3; tel foto b
tel sube 3; tel xy 860 1343; tel escribe "17,5"; nt; tel baja 2; tel tap "Confirmar pedido cobrado"; sleep 4; tel foto c; tel ui | head -30
hoja h.jpg a.jpg b.jpg c.jpg; grep agent-sales $T/puerta.log | tail -3
