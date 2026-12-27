tel tap "Guardar secciones"; sleep 4; tel atras; sleep 2; tel tap "Portada de mi"; sleep 5; tel foto a1; tel ui | sed -n 5,40p
tel atras; sleep 1; tel sube 3; tel tap "Operación"; sleep 1; tel tap "Análisis"; sleep 5; tel foto a2; tel ui | sed -n 10,50p
docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "select o.display_id,o.status,s.totals->>'current_order_total' from \"order\" o join order_order_seller_seller x on x.order_id=o.id join seller se on se.id=x.seller_id left join order_summary s on s.order_id=o.id where se.handle='demo-moda-malecon' order by 1" -c "select total,source,status from agestyles_agent_sale where status='paid'"
hoja a.jpg a1.jpg a2.jpg
