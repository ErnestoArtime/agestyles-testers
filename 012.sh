. $T/f.sh
db "select count(*) from \"order\""; db "\dt *order_group*" 
red 0 503; tel tap "Realizar pedido"; sleep 1; tel foto p1; red 3000 0; sleep 5
adb shell "input tap 790 2240; input tap 790 2240; input tap 790 2240"; sleep 2; tel foto p2; adb shell input keyevent 4; sleep 1; tel foto p3; sleep 25; tel foto p4; tel ui|head -40; red 0 0
db "select id,display_id,status,created_at from \"order\" order by created_at desc limit 4"
tail -14 $T/puerta.log | cut -c1-130
tel fallos | tail -5
hoja a.jpg p1.jpg p2.jpg p3.jpg p4.jpg
