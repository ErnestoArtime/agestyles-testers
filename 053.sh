tel tap "Anular venta" 2; sleep 2; tel foto a1; tel ui | tail -8; tel tap "Anular venta" || tel tap "Anular"; sleep 1; tel foto a2; sleep 3; tel ui | sed -n 6,40p
tel tap "Confirmar entrega de 3,00"; sleep 3; tel foto a3; tel ui | tail -8
docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "select total,source,status from agestyles_agent_sale order by created_at desc limit 4" -c "select kind,amount from agestyles_commission_entry" -c "select amount,status from agestyles_commission_withdrawal"
hoja a.jpg a1.jpg a2.jpg a3.jpg
