docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "select m.email, sm.role_id, sm.is_owner, (select count(*) from agestyles_notification n where n.recipient_id=m.id) from seller_member sm join member m on m.id=sm.member_id order by 1" 2>&1 | head -12
tel tap Más 0; sleep 2; tel tap Clientes; sleep 4; tel tap "Añadir cliente"; sleep 2
tel xy 540 397; sleep 2; for k in 46 43 47 29; do adb shell input keyevent $k; sleep 0.4; done; sleep 1; tel foto a
tel xy 540 629; sleep 2; tel ui | grep "^\*F"; for k in 12 9 9 9 10 10 10 10; do adb shell input keyevent $k; sleep 0.3; done; sleep 1; tel ui | grep "^\*F"; tel foto b
