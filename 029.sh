sql() { docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
tel tap "Ir al pago"; sleep 5; tel foto 1; tel ui | tail -30
tel tap "Realizar" || tel tap "Confirmar" || tel tap "Hacer pedido"; sleep 9; tel foto 2; tel ui | head -40; tel baja; tel foto 3
sql "select display_id,status,currency_code,created_at from \"order\" order by created_at desc limit 3"
python3 $T/hoja.py hoja.jpg 1.jpg 2.jpg 3.jpg; tel fallos
