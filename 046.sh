cat > $T/st.sh <<'Y'
docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "select i.sku,l.stocked_quantity,l.reserved_quantity from inventory_item i join inventory_level l on l.inventory_item_id=i.id where i.sku in ('DEMO-MODA-MALECON-BLUSA-ALGODON-2','DEMO-MODA-MALECON-SOMBRERO-YAREY-1')"
docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "select display_id,status from \"order\" order by 1" | tr '\n' ' '
docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "select to_jsonb(e)-'metadata' from agestyles_commission_entry e order by created_at desc limit 4"
Y
bash $T/st.sh
tel tap Pedidos; sleep 4; tel tap "Ver Pedido #2"; sleep 4; tel foto a1; tel baja 4; tel tap "Cancelar pedido" 1; sleep 2; tel foto a2; tel ui | tail -8; tel tap "Cancelar pedido" ; sleep 6; tel foto a3; tel ui | head -40; bash $T/st.sh
hoja a.jpg a1.jpg a2.jpg a3.jpg
