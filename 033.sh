. $T/f.sh
tel ui | head -3; tel atras; sleep 2; tel ui | grep "F "; tel tap "Blusa de"; sleep 5; tel foto b0; adb shell input swipe 800 700 200 700 500; sleep 2; tel foto b1; adb shell input swipe 700 800 300 800 900; sleep 2; tel foto b2; tel atras
q "select title,body from agestyles_notification order by created_at desc limit 3"
adb shell am start -a android.intent.action.VIEW -d "agestyles-buyer-lab://account/orders/og_01MAVMCP9KNG84V8MH7127KSFQ" >/dev/null; sleep 6; tel foto b3; tel atras; sleep 2; tel foto b4
P=$(q "select id from product where title='Mochila escolar'"); adb shell am start -a android.intent.action.VIEW -d "agestyles-buyer-lab://product/$P" >/dev/null; sleep 7; tel foto b5
hoja h.jpg b0.jpg b1.jpg b2.jpg b3.jpg b4.jpg b5.jpg
