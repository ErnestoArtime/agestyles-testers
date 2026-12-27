. $T/f.sh
tel fallos >/dev/null
red 0 503; tel cierra tienda; tel abre tienda; sleep 2; tel foto a1; tel ui | head -20; ir t stores 5; tel foto a2; ir t account 4; tel foto a3; ir t account/orders 4; tel foto a4; tel ui | head; ir t notifications 5; tel foto a5
red 0 0; tel tap Reintentar; sleep 4; tel foto a6
hoja a.jpg a1.jpg a2.jpg a3.jpg a4.jpg a5.jpg a6.jpg
red 4000 0; tel cierra tienda; adb shell monkey -p com.eavlabs.agestyles.buyerlab -c android.intent.category.LAUNCHER 1 >/dev/null 2>&1; sleep 5; tel foto b1; sleep 6; tel foto b2; ir t account/orders 2; tel foto b3; red 0 0; sleep 4
red 0 401; ir t account/orders 5; tel foto b4; ir t account 4; tel foto b5; tel cierra tienda; tel abre tienda; ir t account 4; tel foto b6; red 0 0; tel cierra tienda; tel abre tienda; ir t account 4; tel ui | sed -n 1,8p
hoja b.jpg b1.jpg b2.jpg b3.jpg b4.jpg b5.jpg b6.jpg
tel fallos | tail -5
