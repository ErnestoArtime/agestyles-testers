tel xy 540 1128; tel escribe 20; sleep 1; tel ui | grep -E "F |termina|Rebajar"; tel atras; tel ui | grep -E "F |termina|Rebajar|Vestido"
adb shell input tap 977 1652; sleep 1; tel foto a; tel ui | grep -E "termina|hasta qué|Rebajar|F "
tel tap Rebajar; sleep 5; tel foto b; tel ui | grep -iE "rebaja|USD|termina|hasta"
hoja h.jpg a.jpg b.jpg
pid=$(docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "select id from product where title='Vestido de lino' and deleted_at is null limit 1")
curl -s -H "x-publishable-api-key: pk_1ab0000000000000000000000000000000000000000000000000000000000001" "http://127.0.0.1:8787/store/agestyles/offer-discounts?product_id=$pid"; echo
tel ui | tail -40
