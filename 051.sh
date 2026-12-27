tel tap "Sí, registrar"; sleep 5; tel foto a1; tel ui | grep -i "venta\|comisi"; tel sube 4; tel tap "A mi nombre"; tel tap "Añadir Vestido de lino · S"; sleep 1; tel baja 4; tel tap "Confirmar pedido cobrado"; sleep 2; tel tap "Sí, registrar"; sleep 5; tel foto a2; tel ui | grep -i "venta\|comisi"
docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "select total,source,status,agent_id,payment_method from agestyles_agent_sale order by created_at desc limit 4" -c "select to_jsonb(e) from agestyles_commission_entry e"
tel atras; sleep 3; tel foto a3; tel ui | sed -n 4,40p
hoja a.jpg a1.jpg a2.jpg a3.jpg
