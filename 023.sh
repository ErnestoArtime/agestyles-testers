pon 0 bella10; tel tap Aplicar; sleep 3; tel foto a; tel ui | sed -n 10,24p; tail -1 $T/puerta.log
pon 0 MENOS3; tel tap Aplicar; sleep 3; tel foto b; tel ui | sed -n 10,30p; tail -1 $T/puerta.log
q "select created_at from promotion limit 1"; date -u
tel tap "Ir a pagar"; sleep 5; tel foto c; tel ui
hoja h.jpg a.jpg b.jpg c.jpg
