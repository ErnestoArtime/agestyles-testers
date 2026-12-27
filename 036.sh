tel foto a0; docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "select type,data,read_at from agestyles_notification where scope_id like '%' order by created_at desc limit 3" 2>&1 | head; docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "\d agestyles_notification" | head -30
tel tap "Ver Pedido #1"; sleep 4; tel ui; tel foto a1; tel baja 3; tel ui; tel foto a2
hoja a.jpg a0.jpg a1.jpg a2.jpg
