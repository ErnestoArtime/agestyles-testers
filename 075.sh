docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "select event_code,target->>'screen',count(*) from agestyles_notification where recipient_type='member' group by 1,2"
tel tap "Notificaciones, "; sleep 4; tel foto a1; tel ui | grep "^\*" | cut -c1-150
tel abre tienda; tel atras; sleep 1; tel ui | grep "^\*" | head -5; adb shell am start -a android.intent.action.VIEW -d "agestyles-buyer-lab://tiendas/demo-moda-malecon" | tail -1; sleep 6; tel baja 1; tel foto a2; tel ui | head -30 | cut -c1-90
hoja a.jpg a1.jpg a2.jpg
