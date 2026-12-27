tel tap "Confirmar entrega"; sleep 2; tel foto a1; sleep 3; tel ui | sed -n 6,14p
docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "select amount,status from agestyles_commission_withdrawal"  -c "select kind,amount from agestyles_commission_entry"
tel atras; sleep 2; tel tap Pedidos; sleep 3; tel sube 3; adb shell input swipe 540 600 540 1700 400; sleep 5; tel baja 1; tel tap "Ver Pedido #5"; sleep 4; tel baja 4; tel tap "Cancelar pedido" 1; sleep 2; tel tap "Cancelar pedido"; sleep 6; tel foto a2
docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "select total,source,status from agestyles_agent_sale order by created_at desc limit 4"
tel ui | grep -i "pedido\|cancel" | head; hoja a.jpg a1.jpg a2.jpg
