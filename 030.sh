sql() { docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
tel tap "Pago manual"; sleep 1; tel ui | tail -14 | head -10; tel tap "Realizar pedido"; sleep 9; tel foto 1; tel ui | head -40; tel baja; tel foto 2
sql "select display_id,status,currency_code from \"order\" order by created_at desc limit 3"
adb shell cmd uimode night no; tel abre negocio; sleep 3; tel tap "Pedidos"; sleep 5; tel foto 3; tel ui | head -40; python3 $T/hoja.py hoja.jpg 1.jpg 2.jpg 3.jpg; tel fallos
