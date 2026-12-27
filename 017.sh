. $T/f.sh
tel tap "Realizar pedido"; sleep 10; tel foto a1; tel ui; tel tap "Ver mis pedidos"; sleep 5; tel foto a2; tel tap "Pedidos #"; sleep 5; tel foto a3; tel ui; tel baja 1; tel foto a4; tel baja 1; tel foto a5;
q "select o.display_id,o.status,o.id from \"order\" o order by 1"
q "select * from agestyles_agent_sale" | cut -c1-300
hoja h.jpg a1.jpg a2.jpg a3.jpg a4.jpg a5.jpg
